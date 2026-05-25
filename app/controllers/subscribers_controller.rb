class SubscribersController < ApplicationController
  allow_unauthenticated_access
  before_action :set_product

    def create
        @product = Product.find(params[:product_id])
        @subscriber = Subscriber.where(email: subscriber_params[:email], product: @product).first_or_create
        
        if @product.subscribers << @subscriber
            redirect_to @product, notice: "You are now subscribed." 
        else
            redirect_to @product, notice: "Something went wrong. Please try again."
        end

    end 

    private
    def set_product
        @product = Product.find(params[:product_id])
    end

    def subscriber_params
        params.require(:subscriber).permit(:email)
    end


end
