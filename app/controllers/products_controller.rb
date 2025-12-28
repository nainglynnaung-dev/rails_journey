# This MUST be in app/controllers/api/v1/products_controller.rb
module Api
  module V1
    class ProductsController < ApplicationController
      protect_from_forgery with: :null_session

      def index
        @products = Product.all
        render json: @products # Added render json for API consistency
      end

      def show
        @product = Product.find(params[:id])
        render json: @product
      end

      def create
        @product = Product.new(product_params)
        if @product.save
          render json: @product, status: :created
        else
          render json: @product.errors, status: :unprocessable_entity
        end
      end

      def update
        @product = Product.find(params[:id])
        if @product.update(product_params)
          render json: @product
        else
          render json: @product.errors, status: :unprocessable_entity
        end
      end

      def destroy
        @product = Product.find(params[:id])
        @product.destroy
        render json: { message: "Product deleted" }
      end

      private

      def product_params
        params.require(:product).permit(:name, :price, :description)
      end
    end
  end
end
