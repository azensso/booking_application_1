# this class marks up for booking  
class Booking
  attr_reader :user, :resource, :status

  def initialize(user, resource)
    @user = user
    @resource = resource
    @status = "pending"
    process_booking
  end

  def process_booking
    if @resource.available?
      @resource.available = false
      @status = "active"
    else
      @status = "blocked/not allowed"
    end
  end

  def cancel
    @resource.available = true
    @status = "cancelled"
  end
end