class BooksController < ApplicationController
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
  # GET /books/:id/gate
  def gate
    @book = Book.find(params[:id])
  end

  def new
    @book = Book.new
  end

  def create
    librarian = Librarian.find_by(id: params[:creator_librarian_id], name: params[:creator_librarian_name])

    if librarian.nil?
      @book = Book.new(book_params) # Keep form fields filled out for convenience
      flash.now[:alert] = "Access Denied: No librarian found with that matching Name and ID Code."
      render :new, status: :unprocessable_entity
    else
      @book = Book.new(book_params)
      if @book.save
        redirect_to library_path, notice: "Book authorized by Librarian #{librarian.name} and successfully added!"
      else
        render :new, status: :unprocessable_entity
      end
    end
  end

  def destroy
    @book = Book.find(params[:id])
    librarian = Librarian.find_by(id: params[:lib_id], name: params[:lib_name])
    if librarian
      @book.destroy
      redirect_to library_path, notice: "Book records cleared securely by Librarian #{librarian.name}."
    else
      redirect_to book_gate_path(@book), alert: "Invalid Librarian Verification! Book was not removed."
    end
  end

  private

  def book_params
    params.require(:book).permit(:title, :author)
  end
end