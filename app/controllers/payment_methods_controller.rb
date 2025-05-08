class PaymentMethodsController < ApplicationController
  def new
    @payment_method = PaymentMethod.new
  end
 
  def create
    @payment_method = PaymentMethod.new(payment_method_params)
    if @payment_method.save
      redirect_to root_path, notice: "Payment method saved."
    else
      render :new, status: :unprocessable_entity
    end
  end
  
 
  private
 
  def payment_method_params
    params.require(:payment_method).permit(:cardNumber, :cvv, :expirationDate, :method_type, :user_id, :order_id)
  end
end