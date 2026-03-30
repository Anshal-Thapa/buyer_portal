class PropertiesController < ApplicationController
  def index
    @properties = Property.all.order(:title)
    @favourited_ids = current_user.favourite_properties.pluck(:id).to_set
  end
end
