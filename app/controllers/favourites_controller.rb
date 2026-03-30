class FavouritesController < ApplicationController
  def create
    property = Property.find(params[:property_id])
    favourite = current_user.favourites.build(property: property)

    if favourite.save
      flash[:notice] = "#{property.title} added to your favourites."
    else
      flash[:alert] = favourite.errors.full_messages.to_sentence
    end

    redirect_back fallback_location: properties_path
  end

  def destroy
    favourite = current_user.favourites.find(params[:id])
    property_title = favourite.property.title
    favourite.destroy

    flash[:notice] = "#{property_title} removed from your favourites."
    redirect_back fallback_location: dashboard_path
  end
end
