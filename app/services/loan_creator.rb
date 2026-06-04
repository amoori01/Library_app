class LoanCreator
    def initialize(book_id:, student_id_input:, student_name:, librarian_id:)
      @book_id = book_id.to_i
      @student_id_input = student_id_input.to_i
      @student_name = student_name.to_s.strip
      @librarian_id = librarian_id.to_i
    end

  def call
    student = Student.find_by(
      id: @student_id_input,
      name: @student_name
    )

    return failure("Borrowing Failed: Student Name and ID combination not found in system registers.") if student.nil?

    librarian = Librarian.find_by(id: @librarian_id)

    return failure("Borrowing Failed: The Authorizing Librarian ID code does not exist.") if librarian.nil?

    loan = Loan.new(
      book_id: @book_id,
      student_id: student.id,
      librarian_id: librarian.id,
      borrowed_at: Time.current
    )

    if loan.save
      success("Enjoy reading! Book successfully checked out to #{student.name}.")
    else
      failure(loan.errors.full_messages.to_sentence)
    end
  end

  private

  def success(message)
    { success: true, message: message }
  end

  def failure(message)
    { success: false, message: message }
  end
end
