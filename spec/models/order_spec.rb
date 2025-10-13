require 'rails_helper'

RSpec.describe Order, type: :model do
  it "can create an order with the default factory" do
    order = create(:order)
    # order = Order.create!(cancelled: false)

    expect(order).to be_valid
    # expect(order.item_name).to eq("Sample Item")
  end

  describe "scopes" do
    describe ".cancelled" do
      it "returns only cancelled orders" do
        cancelled_order = create(:order, cancelled: true)
        active_order = create(:order, cancelled: false)

        result = Order.cancelled
        expect(result).to include(cancelled_order)
        expect(result).not_to include(active_order)
      end
    end
    
    describe ".active" do
      it "returns only active orders" do
        active_order = create(:order, cancelled: false)
        cancelled_order = create(:order, cancelled: true)
    
        result = Order.active
        expect(result).to include(active_order)
        expect(result).not_to include(cancelled_order)
      end
    end
  end
end
