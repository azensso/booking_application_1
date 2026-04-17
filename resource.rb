
# this is class resource
class Resource
  attr_reader :id, :name
  attr_accessor :available

  def initialize(id, name)
    @id = id
    @name = name
    @available = true
  end

  def available?
    @Available
  end
end