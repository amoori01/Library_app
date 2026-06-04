class LoansController < ApplicationController
  def create
    result = LoanCreator.new(
      student_id_input: params[:student_id_input],
      student_name: params[:student_name],
      librarian_id: params[:librarian_id],
      book_id: params[:book_id]
    ).call

    if result[:success]
      redirect_to library_path, notice: result[:message]
    else
      redirect_to book_gate_path(params[:book_id]), alert: result[:message]
    end
  end

  def return
    result = LoanReturner.new(
      loan_id: params[:id],
      student_id_check: params[:student_id_check]
    ).call

    if result[:success]
      redirect_to library_path, notice: result[:message]
    else
      redirect_to book_gate_path(result[:book_id]), alert: result[:message]
    end
  end
end
