# smart-beauty-recommendation-platform

Smart Beauty Artist Recommendation Platform — Graduation Project

Smart Beauty helps clients in Jeddah find makeup and hair artists that fit their look, budget and location: prices, areas, services and home visits in one place, with no more scrolling through Instagram.

## Features

- **Browse artists**: home page with featured artists and a full "Find artists" page
- **Search & filters**: search by name, filter by category (Makeup / Hair / Makeup & Hair), area (North / Central / South), service location (client's home, salon, studio, artist's home) and budget range
- **Sort by price**: low to high or high to low
- **Artist profile**: portfolio images, specialty tags, regular and bridal prices, service locations, WhatsApp and social media links
- **Reviews**: signed-in users can rate artists (1–5 stars) and leave a comment, with an average rating per artist
- **Accounts**: sign up and log in (passwords hashed with scrypt and a random salt)

## Tech Stack

| Layer    | Technology                    |
| -------- | ----------------------------- |
| Frontend | HTML, CSS, vanilla JavaScript |
| Backend  | Node.js, Express              |
| Database | MySQL (`mysql2`)              |
| Other    | `dotenv`, `cors`              |

## Project Structure

```
backend/
├── server.js        # Starts the server, connects routes, serves frontend and images
├── db.js            # MySQL connection pool
├── artists.js       # /api/artists routes
├── auth.js          # /api/auth routes (register, login)
├── reviews.js       # /api/artists/:id/reviews routes
└── Smart Beauty -Artist Profoilo/   # Artist images

frontend/
├── home.html, findartists.html, artist-profile.html
├── login.html, signup.html, contact.html
├── style.css
├── common.js        # Shared helpers + login/logout button
├── artists-ui.js    # Talks to backend artists.js
├── reviews-ui.js    # Talks to backend reviews.js
└── auth-ui.js       # Talks to backend auth.js
```

Each frontend `*-ui.js` file matches the backend file with the same name.

## Getting Started

### 1. Install dependencies

```bash
cd backend
npm install express mysql2 dotenv cors
```

### 2. Set up the database

Create an empty MySQL database, then run these files in order:

1. `schema.sql` (creates the tables: `artists`, `artist_images`, `artist_locations`, `users`, `reviews`)
2. `seed.sql` (adds the 40 artists with their locations and images)

Run `seed.sql` on empty tables only.

### 3. Create a `.env` file in `backend/`

```env
DB_HOST=localhost
DB_PORT=3306
DB_USER=your_user
DB_PASSWORD=your_password
DB_NAME=your_database
PORT=3000
```

### 4. Run the server

```bash
node server.js
```

Open http://localhost:3000

## API Endpoints

| Method | Endpoint                   | Description                                                                       |
| ------ | -------------------------- | --------------------------------------------------------------------------------- |
| GET    | `/api/artists`             | List artists (optional: `search`, `service`, `area`, `home_service`, `max_price`) |
| GET    | `/api/artists/:id`         | One artist with images and locations                                              |
| GET    | `/api/artists/:id/reviews` | Reviews and average rating                                                        |
| POST   | `/api/artists/:id/reviews` | Add or update a review (one per user per artist)                                  |
| POST   | `/api/auth/register`       | Create an account                                                                 |
| POST   | `/api/auth/login`          | Log in                                                                            |
| GET    | `/api/health`              | Check backend and database connection                                             |

Note: the frontend loads all artists with one request and filters them in the browser.

## Future Work

- Token-based authentication (e.g. JWT) so the server verifies who submits a review
- Recommend artists from an uploaded inspiration photo
- Online booking

## Team

- Abrar Al Zahrani
- Refal Turkistani
- Doaa Bashrahil
- Asma Aljadani
- Riyam Muqbil

## Contact

- Email: Smartbeautyuj@gmail.com
- Instagram: [@smartbeauty_uj](https://instagram.com/smartbeauty_uj)
