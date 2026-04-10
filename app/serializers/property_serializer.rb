class PropertySerializer
  def initialize(property, is_admin:) 
    @property = property
    @is_admin = is_admin
  end

  def render
    attributes = @property.as_json(except: [:updated_at])
    attributes[:agent] = @property.agent.name
    
    unless @is_admin
      attributes.delete('internal_notes')
    end
    
    attributes
  end
end
