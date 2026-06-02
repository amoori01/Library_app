Rails.application.routes.draw do
  get "/library", to: "books#index", as: "library"
  get "/books/new", to: "books#new", as: "new_book"
  post "/books", to: "books#create", as: "books"
  delete "/books/:id", to: "books#destroy", as: "delete_book"
  get "/books/:id/gate", to: "books#gate", as: "book_gate"
  post "/loans/borrow", to: "loans#create", as: "borrow_book"
  patch "/loans/:id/return", to: "loans#return", as: "return_book"

  root "books#index"
end
