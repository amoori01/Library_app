class LoansController < ApplicationController
  def create
    student = Student.find_by(id: params[:student_id_input], name: params[:student_name])
    librarian = Librarian.find_by(id: params[:librarian_id])

    if student.nil?
      redirect_to book_gate_path(params[:book_id]), alert: "Borrowing Failed: Student Name and ID combination not found in system registers."
    elsif librarian.nil?
      redirect_to book_gate_path(params[:book_id]), alert: "Borrowing Failed: The Authorizing Librarian ID code does not exist."
    else
      @loan = Loan.new(
        book_id: params[:book_id],
        student_id: student.id,
        librarian_id: librarian.id,
        borrowed_at: Time.current
      )

      if @loan.save
        redirect_to library_path, notice: "Enjoy reading! Book successfully checked out to #{student.name}."
      else
        redirect_to book_gate_path(params[:book_id]), alert: @loan.errors.full_messages.to_sentence
      end
    end
  end

  def return
    @loan = Loan.find(params[:id])
    # Verify that the student returning it matches the active loan record input
    if @loan.student_id == params[:student_id_check].to_i
      @loan.update(returned_at: Time.current)
      redirect_to library_path, notice: "Thank you! Book returned to physical catalog inventory safely."
    else
      redirect_to book_gate_path(@loan.book_id), alert: "Student ID does not match the person who checked out this book!"
    end
  end
end