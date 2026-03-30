class DashboardController < ApplicationController
  def index
    @favourites = current_user.favourites.includes(:property)
    @favourite_properties = @favourites.map(&:property)
  end
end
