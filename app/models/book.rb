class Book < ApplicationRecord
  has_many :loans, dependent: :destroy

  validates :title, :author, presence: true

  def available?
    active_loan.nil?
  end

  def active_loan
    loans.where(returned_at: nil).last
  end
end
