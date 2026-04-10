class PropertiesController < ApplicationController
  def index
    @service = PropertyService.new(params)
    @properties = @service.search.page(params[:page]).per(PublicConstant::PAGE_LIMIT)

    respond_to do |format|
      format.html
      format.json { render json: { 
        data: @properties, 
        meta: { total_pages: @properties.total_pages, current_page: @properties.current_page } 
      }}
    end
  end

  def show
    @service = PropertyService.new
    @property = @service.find(params[:id])
    @is_admin = ActiveModel::Type::Boolean.new.cast(params[:admin])

    respond_to do |format|
      format.html
      format.json { render json: PropertySerializer.new(@property, is_admin: @is_admin).render }
    end
  end
end
