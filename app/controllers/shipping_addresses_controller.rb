class ShippingAddressesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_shipping_address, only: [:edit, :update, :destroy]

  def index
    @shipping_addresses = current_user.shipping_addresses
  end

  def new
    @shipping_address = current_user.shipping_addresses.build
  end

  def create
    @shipping_address = current_user.shipping_addresses.build(shipping_address_params)
    if @shipping_address.save
      redirect_to shipping_addresses_path, notice: "Shipping address added!"
    else
      render :new
    end
  end

  def edit; end

  def update
    if @shipping_address.update(shipping_address_params)
      redirect_to shipping_addresses_path, notice: "Address updated successfully."
    else
      render :edit
    end
  end

  def destroy
    @shipping_address.destroy
    redirect_to shipping_addresses_path, alert: "Address removed."
  end

  private

  def set_shipping_address
    @shipping_address = current_user.shipping_addresses.find(params[:id])
  end

  def shipping_address_params
    params.require(:shipping_address).permit(:street, :city, :zip_code, :country)
  end
end
