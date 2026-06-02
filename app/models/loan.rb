class Loan < ApplicationRecord
  belongs_to :student
  belongs_to :librarian
  belongs_to :book

  validates :borrowed_at, presence: true
  validate :book_must_be_available, on: :create

  private

  def book_must_be_available
    if book && !book.available?
      errors.add(:book, "is already borrowed by another student.")
    end
  end
end
