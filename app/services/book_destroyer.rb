class BookDestroyer
  def initialize(book:, librarian_id:, librarian_name:)
    @book = book
    @librarian_id = librarian_id
    @librarian_name = librarian_name
  end

  def call
    librarian = Librarian.find_by(id: @librarian_id, name: @librarian_name)

    return failure if librarian.nil?

    @book.destroy
    success("Book records cleared securely by Librarian #{librarian.name}.")
  end

  private

  def success(message)
    { success: true, message: message }
  end

  def failure
    {
      success: false,
      message: "Invalid Librarian Verification! Book was not removed."
    }
  end
end
