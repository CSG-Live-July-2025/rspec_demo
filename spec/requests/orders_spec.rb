require 'rails_helper'

RSpec.describe "Orders", type: :request do
  describe "GET /orders - index" do
    it "returns all orders" do
      # create(:order)
      create_list(:order, 3)
      get "/orders"

      expect(response).to have_http_status(:ok)
      data = JSON.parse(response.body)
      expect(data.size).to eq(3)
    end
  end
  
  describe "GET /order/:id - show" do
    it "returns the specified order" do
      order = create(:order, item_name: "iPhone")
      get "/orders/#{order.id}"
      
      expect(response).to have_http_status(:ok)
      data = JSON.parse(response.body)
      expect(data["item_name"]).to eq("iPhone")
    end
  end

  describe "POST /orders - create" do
    it "creates a new order with valid data" do
      order_params = { item_name: "Laptop", cancelled: false }
      post "/orders", params: order_params

      expect(response).to have_http_status(:created)
      data = JSON.parse(response.body)
      expect(data["item_name"]).to eq("Laptop")
    end

    it "returns an error with invalid data" do
      post "/orders", params: { item_name: "" }
      expect(response).to have_http_status(:unprocessable_entity)
    end
  end
end
