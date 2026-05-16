# Clear existing data
Review.destroy_all
Book.destroy_all
User.destroy_all

# Create a test user
user = User.create!(
  email: "reader@thefancyshelf.com",
  password: "password123",
  password_confirmation: "password123"
)

# Books by Caribbean and minority authors
books = [
  {
    title: "Breath, Eyes, Memory",
    author: "Edwidge Danticat",
    description: "A young Haitian woman navigates memory, trauma, and identity as she moves between Haiti and New York. A powerful debut from one of the Caribbean's most celebrated voices.",
    cover_url: "https://covers.openlibrary.org/b/isbn/9781400062751-L.jpg"
  },
  {
    title: "Annie John",
    author: "Jamaica Kincaid",
    description: "A coming-of-age story set in Antigua, following a young girl's journey from childhood innocence to the complexities of adolescence and her fraught relationship with her mother.",
    cover_url: "https://covers.openlibrary.org/b/isbn/9780374525101-L.jpg"
  },
  {
    title: "A Brief History of Seven Killings",
    author: "Marlon James",
    description: "The Booker Prize-winning epic that reimagines the attempted assassination of Bob Marley in 1976 Jamaica, told through a dazzling chorus of voices across decades.",
    cover_url: "https://covers.openlibrary.org/b/isbn/9781594633942-L.jpg"
  },
  {
    title: "Wide Sargasso Sea",
    author: "Jean Rhys",
    description: "The iconic prequel to Jane Eyre, set in Jamaica and Dominica, giving voice to Bertha Mason — the 'madwoman in the attic' — in this haunting exploration of race and identity.",
    cover_url: "https://covers.openlibrary.org/b/isbn/9780393352566-L.jpg"
  },
  {
    title: "The Farming of Bones",
    author: "Edwidge Danticat",
    description: "Set against the backdrop of the 1937 Haitian massacre ordered by Dominican dictator Trujillo, this heartbreaking novel follows a Haitian servant and her fight for survival.",
    cover_url: "https://covers.openlibrary.org/b/isbn/9780140280494-L.jpg"
  },
  {
    title: "Brother Man",
    author: "Roger Mais",
    description: "A Jamaican classic set in the Kingston slums, following a Rastafarian healer and the community around him. One of the most important novels in Caribbean literature.",
    cover_url: "https://covers.openlibrary.org/b/isbn/9780435986513-L.jpg"
  },
  {
    title: "Their Eyes Were Watching God",
    author: "Zora Neale Hurston",
    description: "A masterpiece of African American literature following Janie Crawford's journey through three marriages and self-discovery in the American South. Bold, lyrical and timeless.",
    cover_url: "https://covers.openlibrary.org/b/isbn/9780061120060-L.jpg"
  },
  {
    title: "Homegoing",
    author: "Yaa Gyasi",
    description: "Beginning in 18th century Ghana, this stunning debut traces two half-sisters and their descendants across three centuries, weaving together the history of slavery and its aftermath.",
    cover_url: "https://covers.openlibrary.org/b/isbn/9781101947135-L.jpg"
  },
  {
    title: "The Alchemist",
    author: "Paulo Coelho",
    description: "A Brazilian fable about a young Andalusian shepherd who travels from Spain to Egypt in search of treasure and discovers that the real journey is within. A global phenomenon.",
    cover_url: "https://covers.openlibrary.org/b/isbn/9780061122415-L.jpg"
  },
  {
    title: "In the Castle of My Skin",
    author: "George Lamming",
    description: "A semi-autobiographical novel set in Barbados during the 1930s and 40s, exploring the impact of British colonialism on a young boy and his community. A landmark of Caribbean literature.",
    cover_url: "https://covers.openlibrary.org/b/isbn/9780472063536-L.jpg"
  },
  {
    title: "Roots",
    author: "Alex Haley",
    description: "The epic saga tracing Haley's ancestry from an African village to American slavery and beyond. One of the most influential works of the 20th century.",
    cover_url: "https://covers.openlibrary.org/b/isbn/9780385334570-L.jpg"
  },
  {
    title: "The Lonely Londoners",
    author: "Sam Selvon",
    description: "A groundbreaking novel following Caribbean immigrants navigating life in 1950s London, written in a unique dialect that captures the rhythm and spirit of the West Indian community.",
    cover_url: "https://covers.openlibrary.org/b/isbn/9780141188591-L.jpg"
  },
]

books.each do |book_data|
  book = Book.create!(book_data)

  # Add 2 reviews per book
  2.times do |i|
    reviews = [
      { body: "An absolute masterpiece. Every page pulled me deeper into the story. A must read for anyone who appreciates powerful storytelling.", rating: 5 },
      { body: "Beautifully written with rich cultural depth. This book stayed with me long after I finished it.", rating: 5 },
      { body: "A challenging but rewarding read. The prose is stunning and the characters feel completely real.", rating: 4 },
      { body: "Important, moving and brilliantly crafted. One of the best books I have read this year.", rating: 5 },
      { body: "Dense but worth every page. The author's command of language is extraordinary.", rating: 4 },
    ]
    book.reviews.create!(reviews.sample.merge(user: user))
  end
end

puts "✦ Seeded #{Book.count} books and #{Review.count} reviews"
puts "✦ Test user: reader@thefancyshelf.com / password123"