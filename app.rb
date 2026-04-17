# this is the main function
require_relative 'user'
require_relative 'resource'
require_relative 'bookings'

class App
  def initialize
    @users = [User.new("Segni"), User.new("Abe")]
    @resources = [Resource.new(1, "Lab Station A"), Resource.new(2, "Lab Station B")]
    @bookings = []
  end

  def run
    puts "--- Welcome to the BITS Booking System ---"
    loop do
      puts "\n1. View Resources\n2. Create Booking\n3. Exit"
      print "Selection: "
      choice = gets.chomp.to_i

      case choice
      when 1
        @resources.each { |r| puts "ID: #{r.id} | #{r.name} | Available: #{r.available?}" }
      when 2
        make_booking
      when 3
        break
      else
        puts "Invalid option."
      end
    end
  end

  def make_booking
    puts "Select Resource ID (1 or 2):"
    # we use chomp to get rid of the new line character and to_i, is to convert to an integer
    id = gets.chomp.to_i
    resource = @resources.find { |r| r.id == id }
    
    if resource
      booking = Booking.new(@users.first, resource)
      @bookings << booking
      puts "Booking Status: #{booking.status}"
    else
      puts "Resource not found."
    end
  end
end

# to do : To run the app:
# we use: App.new.run