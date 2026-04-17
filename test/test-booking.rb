# we can deploy some tests here
require "minitest/autorun"
require_relative "../user"
require_relative "../resource"
require_relative "../bookings"

class BookingTest < Minitest::Test
  def setup
    @user = User.new("Test User")
    @resource = Resource.new(1, "Test Resource")
  end

  def test_booking_an_available_resource
    booking = Booking.new(@user, @resource)
    assert_equal "active", booking.status
    assert_equal false, @resource.available?
  end

  def test_booking_a_blocked_resource
    # Manually make resource unavailable
    @resource.available = false
    booking = Booking.new(@user, @resource)
    
    assert_equal "blocked", booking.status
  end

  def test_cancellation_frees_resource
    booking = Booking.new(@user, @resource)
    booking.cancel
    assert_equal "cancelled", booking.status
    assert_equal true, @resource.available?
  end
end