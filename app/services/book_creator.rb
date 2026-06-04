class BookCreator
  def initialize(book_params:, librarian_id:, librarian_name:)
    @book_params = book_params
    @librarian_id = librarian_id
    @librarian_name = librarian_name
  end

  def call
    book = Book.new(@book_params)
    librarian = Librarian.find_by(id: @librarian_id, name: @librarian_name)

    return failure(book, "Access Denied: No librarian found with that matching Name and ID Code.") if librarian.nil?

    if book.save
      success(book, "Book authorized by Librarian #{librarian.name} and successfully added!")
    else
      failure(book, book.errors.full_messages.to_sentence)
    end
  end

  private

  def success(book, message)
    { success: true, book: book, message: message }
  end

  def failure(book, message)
    { success: false, book: book, message: message }
  end
end
