# this is the users class that actually registers the student by their name but doesnt filter
class User
  attr_reader :name

  def initialize(name)
    @name = name
  end
end