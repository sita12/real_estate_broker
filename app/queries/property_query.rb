class PropertyQuery
  def initialize(params, relation = Property.active)
    @params = params
    @relation = relation
  end

  def call
    query = @relation.includes(:agent)
    query = filter_by_price(query)
    query = filter_by_location(query)
    query = filter_by_features(query)
    query = filter_by_keyword(query)
    query.order(created_at: :desc)
  end

  private

  def filter_by_price(scoped)
    min = @params[:price_min].to_s.to_d
    max = @params[:price_max].to_s.to_d
    scoped = scoped.where("price >= ?", min) if min > 0
    scoped = scoped.where("price <= ?", max) if max > 0
    scoped
  end

  def filter_by_location(scoped)
    return scoped if @params[:suburb].blank?
    scoped.where("suburb ILIKE ?", "#{@params[:suburb]}%")
  end

  def filter_by_features(scoped)
    scoped = scoped.where(property_type: @params[:property_type]) if @params[:property_type].present?
    scoped = scoped.where("beds >= ?", @params[:beds].to_i) if @params[:beds].present?
    scoped = scoped.where("baths >= ?", @params[:baths].to_i) if @params[:baths].present?
    scoped
  end

  def filter_by_keyword(scoped)
    return scoped if @params[:keyword].blank?
    term = "%#{@params[:keyword]}%"
    scoped.where("title ILIKE :t OR description ILIKE :t", t: term)
  end
end
