class PaymentsController < ApplicationController
  def new
    @payment = Payment.new
  end
 
  def create
    @payment = Payment.new(payment_params)
    if @payment.save
      redirect_to account_settings_path, notice: "Payment details saved!"
    else
      render :new
    end
  end
 
  private
 
  def payment_params
    params.require(:payment).permit(:payment_method, :payment_status, :payment_date)
  end
end