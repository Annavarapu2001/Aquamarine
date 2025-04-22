class ShippingAddressesController < ApplicationController
  def new
    @shipping_address = ShippingAddress.new
  end
 
  def create
    @shipping_address = ShippingAddress.new(shipping_address_params)
    if @shipping_address.save
      redirect_to account_settings_path, notice: "Shipping address added!"
    else
      render :new
    end
  end
 
  private
 
  def shipping_address_params
    params.require(:shipping_address).permit(:address_line, :city, :postal_code)
  end
end
 