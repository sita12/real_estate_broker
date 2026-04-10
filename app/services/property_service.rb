class PropertyService
  def initialize(params = {})
    @params = params
  end

  def search
    PropertyQuery.new(@params).call
  end

  def find(id)
    Property.includes(:agent).find(id)
  end
end
