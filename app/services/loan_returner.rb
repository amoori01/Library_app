class LoanReturner
  def initialize(loan_id, student_id_check)
    @loan_id = loan_id
    @student_id_check = student_id_check
  end

  def call
    loan = Loan.find(@loan_id)

    if loan.student_id == @student_id_check.to_i
      loan.update(returned_at: Time.current)
      success(loan.book_id)
    else
      failure(loan.book_id)
    end
  end

  private

  def success(book_id)
    {
      success: true,
      message: "Thank you! Book returned to physical catalog inventory safely.",
      book_id: book_id
    }
  end

  def failure(book_id)
    {
      success: false,
      message: "Student ID does not match the person who checked out this book!",
      book_id: book_id
    }
  end
end
