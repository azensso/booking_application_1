# a place to handle exceptions
# these are some custom errors we made to handle some exceptions
class BookingError < StandardError; end
class ResourceUnavailableError < BookingError; end