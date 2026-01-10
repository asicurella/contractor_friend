class Client < ApplicationRecord
  has_many :invoices
  validates :total_amount, presence: true

  def total_owing
    invoices.sum(:total)
  end
end
