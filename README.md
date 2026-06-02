# Library App

A Ruby on Rails library management app for tracking books, students, librarians, and book loans.

The app provides a browser interface for:

- Viewing and searching books
- Adding books with librarian verification
- Borrowing books with student and librarian verification
- Returning borrowed books
- Deleting books with librarian verification

## Tech Stack

- Ruby on Rails 8.1
- SQLite
- Puma
- Turbo, Stimulus, and Importmap
- Minitest

## Main Models

### Book

Fields:

- `title`
- `author`

Rules:

- `title` is required
- `author` is required
- A book can have many loans
- A book is available when it has no active loan where `returned_at` is blank

### Student

Fields:

- `name`

Rules:

- `name` is required
- A student can have many loans

### Librarian

Fields:

- `name`

Rules:

- `name` is required
- A librarian can authorize many loans
- Librarian name and ID are used to verify protected actions

### Loan

Fields:

- `book_id`
- `student_id`
- `librarian_id`
- `borrowed_at`
- `returned_at`

Rules:

- A loan belongs to a book, student, and librarian
- `borrowed_at` is required
- A book cannot be borrowed if it already has an active loan
- A loan is active when `returned_at` is blank

## Setup

Install dependencies:

```bash
bundle install
```

Create and migrate the database:

```bash
bin/rails db:create
bin/rails db:migrate
```

Start the Rails server:

```bash
bin/rails server
```

Open the app:

```text
http://localhost:3000
```

The library page is also available at:

```text
http://localhost:3000/library
```

## Test Data

The current `db/seeds.rb` file does not create default records. Before testing add, borrow, return, or delete actions, create at least one librarian and one student.

You can use the Rails console:

```bash
bin/rails console
```

Example records:

```ruby
Librarian.create!(id: 1, name: "Ahmed")
Student.create!(id: 1, name: "Omar")
Book.create!(id: 1, title: "The Hobbit", author: "J.R.R. Tolkien")
```

Exit the console:

```ruby
exit
```

## Browser Routes

| Method | Path | Description |
| --- | --- | --- |
| `GET` | `/` | Library book list |
| `GET` | `/library` | Library book list with optional search |
| `GET` | `/books/new` | New book form |
| `POST` | `/books` | Create a book |
| `GET` | `/books/:id/gate` | Manage, borrow, return, or delete one book |
| `POST` | `/loans/borrow` | Borrow a book |
| `PATCH` | `/loans/:id/return` | Return a borrowed book |
| `DELETE` | `/books/:id` | Delete a book |

## Postman Testing

Base URL:

```text
http://localhost:3000
```

This app currently returns browser-style HTML pages and redirects. In Postman, successful form actions may show `302 Found`. That is expected.

Use `x-www-form-urlencoded` body format for the `POST`, `PATCH`, and `DELETE` examples below.

### View All Books

Method:

```text
GET
```

URL:

```text
http://localhost:3000/library
```

### Search Books

Method:

```text
GET
```

URL:

```text
http://localhost:3000/library?search=hobbit
```

Search checks both book title and author.

### Open New Book Page

Method:

```text
GET
```

URL:

```text
http://localhost:3000/books/new
```

### Add A Book

Method:

```text
POST
```

URL:

```text
http://localhost:3000/books
```

Body type:

```text
x-www-form-urlencoded
```

Body:

| Key | Value |
| --- | --- |
| `book[title]` | `Clean Code` |
| `book[author]` | `Robert C. Martin` |
| `creator_librarian_id` | `1` |
| `creator_librarian_name` | `Ahmed` |

The librarian ID and name must match an existing librarian record.

### Open Book Management Page

Method:

```text
GET
```

URL:

```text
http://localhost:3000/books/1/gate
```

Replace `1` with the book ID you want to manage.

### Borrow A Book

Method:

```text
POST
```

URL:

```text
http://localhost:3000/loans/borrow
```

Body type:

```text
x-www-form-urlencoded
```

Body:

| Key | Value |
| --- | --- |
| `book_id` | `1` |
| `student_id_input` | `1` |
| `student_name` | `Omar` |
| `librarian_id` | `1` |

Requirements:

- The book must exist
- The book must be available
- The student ID and name must match an existing student
- The librarian ID must match an existing librarian

### Return A Book

Method:

```text
PATCH
```

URL:

```text
http://localhost:3000/loans/1/return
```

Replace the `1` in the URL with the loan ID.

Body type:

```text
x-www-form-urlencoded
```

Body:

| Key | Value |
| --- | --- |
| `student_id_check` | `1` |

The student ID must match the student who borrowed the book.

### Delete A Book

Method:

```text
DELETE
```

URL:

```text
http://localhost:3000/books/1
```

Replace `1` with the book ID.

Body type:

```text
x-www-form-urlencoded
```

Body:

| Key | Value |
| --- | --- |
| `lib_id` | `1` |
| `lib_name` | `Ahmed` |

The librarian ID and name must match an existing librarian record.


## Running Tests

Run the test suite:

```bash
bin/rails test
```

## Useful Rails Commands

Start the server:

```bash
bin/rails server
```

Open the Rails console:

```bash
bin/rails console
```

Run migrations:

```bash
bin/rails db:migrate
```

Reset the database:

```bash
bin/rails db:drop db:create db:migrate
```

Load seed data:

```bash
bin/rails db:seed
```

## Project Structure

Important files:

- `config/routes.rb` defines app routes
- `app/controllers/books_controller.rb` handles book listing, creation, gate page, and deletion
- `app/controllers/loans_controller.rb` handles borrowing and returning
- `app/models/book.rb` contains book availability logic
- `app/models/loan.rb` prevents borrowing an unavailable book
- `app/views/books/index.html.erb` displays the catalog
- `app/views/books/new.html.erb` displays the add book form
- `app/views/books/gate.html.erb` displays borrow, return, and delete actions

## Current Behavior

- The app is not a JSON API yet.
- The controllers are designed for HTML forms and redirects.
- Postman can still test the routes by sending form data.
- CSRF protection uses `null_session`, so Postman form requests can be submitted without copying a browser CSRF token.

## Future Improvements

Possible improvements:

- Add JSON responses for API clients
- Add seed data for default students and librarians
- Add controller tests for failed verification paths
- Add authentication instead of using name and ID fields as verification
- Add a page to manage students and librarians
