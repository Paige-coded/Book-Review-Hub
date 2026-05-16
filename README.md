# 📚 The Fancy Shelf

A curated book review web application built with Ruby on Rails. Users can browse a collection of books, submit reviews, and manage their own contributions in a beautifully designed environment inspired by a classic bookshelf.

---

## Features

- Browse a curated collection of books on an interactive bookshelf
- View book details and reader reviews
- Create an account and log in securely
- Submit star-rated reviews for any book
- Edit and delete books you have added
- Delete your own reviews
- Fully responsive and styled with Tailwind CSS
- Page turn transition animation between pages

---

##  Tech Stack

- **Ruby on Rails** 8.1
- **SQLite3** (development database)
- **Tailwind CSS** (styling)
- **Devise** (user authentication)
- **Ruby** 3.4

---

## Getting Started

### Prerequisites

Make sure you have the following installed:

- Ruby 3.4
- Rails 8.1
- Bundler
- Node.js
- Git

### Setup

1. **Clone the repository**

```bash
git clone https://github.com/Paige-coded/Book-Review-Hub.git
cd Book-Review-Hub
```

2. **Install dependencies**

```bash
bundle install
```

3. **Set up the database**

```bash
rails db:create
rails db:migrate
rails db:seed
```

4. **Start the server**

```bash
bin/dev
```

5. **Visit the app**

Open your browser and go to `http://localhost:3000`

---

##  Seed Data

The app comes pre-loaded with 12 books by Caribbean and minority authors including Edwidge Danticat, Marlon James, Jamaica Kincaid, Jean Rhys, Zora Neale Hurston and more.

A test account is created automatically:

- **Email:** reader@thefancyshelf.com
- **Password:** password123

---

##  Usage

| Action | Requirement |
|---|---|
| Browse books | Anyone |
| View book details and reviews | Anyone |
| Add a book | Must be signed in |
| Edit or delete a book | Must be signed in |
| Write a review | Must be signed in |
| Delete a review | Must be your own review |

---

##  Database Schema

### Books
| Column | Type |
|---|---|
| title | string |
| author | string |
| description | text |
| cover_url | string |

### Reviews
| Column | Type |
|---|---|
| body | text |
| rating | integer (1–5) |
| book_id | references |
| user_id | references |

### Users
| Column | Type |
|---|---|
| email | string |
| encrypted_password | string |

---

## Project Structure
app/
├── controllers/
│   ├── books_controller.rb      # Full CRUD for books
│   └── reviews_controller.rb   # Nested under books
├── models/
│   ├── book.rb                  # has_many reviews
│   ├── review.rb                # belongs_to book and user
│   └── user.rb                  # has_many reviews (Devise)
└── views/
├── books/                   # index, show, new, edit, _form
├── reviews/                 # new, _form
└── devise/                  # Styled auth pages

---

##  Author

Built by Paige as an independent technical project.

*Every book tells a story.*