class Order < ApplicationRecord
  validates :item_name, presence: true

  scope :cancelled, -> { where(cancelled: true) }
  scope :active, -> { where(cancelled: false) }
end
