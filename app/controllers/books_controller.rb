class BooksController < ApplicationController
  before_action :set_book, only: [:gate, :destroy]

  def index
    if params[:search].present?
      @books = Book.where("title LIKE ? OR author LIKE ?", "%#{params[:search]}%", "%#{params[:search]}%")
    else
      @books = Book.all
    end
  end

  def db_viewer
    @books = Book.all
    @loans = Loan.all
    @students = Student.all
    @librarians = Librarian.all
  end

  def gate
  end

  def new
    @book = Book.new
  end

  def create
    result = BookCreator.new(
      book_params: book_params,
      librarian_id: params[:creator_librarian_id],
      librarian_name: params[:creator_librarian_name]
    ).call

    @book = result[:book]

    if result[:success]
      redirect_to library_path, notice: result[:message]
    else
      flash.now[:alert] = result[:message]
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    result = BookDestroyer.new(
      book: @book,
      librarian_id: params[:lib_id],
      librarian_name: params[:lib_name]
    ).call

    if result[:success]
      redirect_to library_path, notice: result[:message]
    else
      redirect_to book_gate_path(@book), alert: result[:message]
    end
  end

  private

  def set_book
    @book = Book.find(params[:id])
  end

  def book_params
    params.require(:book).permit(:title, :author)
  end
end
