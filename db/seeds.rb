# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

Favorite.destroy_all
Cartitem.destroy_all
Order.destroy_all
Cart.destroy_all
Product.destroy_all
User.destroy_all

admin = User.create!(
    name: "Admin User",
    email: "admin@scu.edu",
    password: "password1",
    password_confirmation: "password1",
    admin: true)
  
user = User.create!(
    name: "Regular User",
    email: "user@scu.edu",
    password: "password2",
    password_confirmation: "password2",
    admin: false)

Product.create!(name: 'Hirono: The Fox',
    description:
    %{
        "With the quiet ones, we talk freely. With the loud ones, we stay silent. The Fox watches closely.
        It sees patterns in people. Over time, it realizes something strange. The ones we connect with — or 
        clash with — are mirrors. They reflect parts of ourselves we don't always see. This figure it about 
        self-awareness. It's about understanding how others show us who we are. The Fox reminds us: every 
        interaction is a chance to learn. Not just about others, but about ourselves." — Fig Palace
    },
    image: 'thefox.jpeg',
    price: 19.99)
# . . .
Product.create!(name: 'Hirono: Being Alive',
    description:
    %{
        "Life pushes us to prove ourselves. We say things we don't mean. We do things we don't love. Being Alive 
        is about armor. We build walls to protect what matters. Family, friends, dreams — they're worth fighting for. 
        But the fight changes us. We work hard. We build a home. We find love. But freedom slips away. It's the 
        price we pay for safety. This figure isn't just about surviving. It's about the sacrifices we make. We give 
        up pieces of ourselves to keep going. Being Alive asks a tough question: Is it worth it? The answer isn't 
        simple. But it's a reminder — even in the struggle, we're still here." — Fig Palace
    },
    image: 'beingalive.jpg',
    price: 19.99)
# . . .
Product.create!(name: 'Hirono: Cuckoo',
    description:
    %{
        "Greed and cunning live inside us. They're part of being human. We don't like to admit it, but they're there. 
        Cuckoo holds time in its hands. It wears a crown made of paper. It looks proud, but the crown is fragile. 
        On the outside, everything seems fine. But inside, there's worry. Anxiety hides behind a calm face. 
        This figure is a mirror. It shows how we pretend to have it all together. We chase success, but it doesn't 
        always make us happy. Cuckoo reminds us: what we show the world isn't always real. Behind the mask, we're 
        all a little scared." — Fig Palace
    },
    image: 'cuckoo.jpeg',
    price: 19.99)
# . . .