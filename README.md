# BD Online Bus Ticket Booking System

A simple web application for booking bus tickets online, built with **PHP**, **MySQL**, HTML/CSS and jQuery. Passengers can search for buses, pick seats from a seat layout, enter their details and print a ticket. Admins can manage routes and reservations from a dashboard.

## Features

**Passengers**
- Search buses by route and travel date
- View the bus list, schedules, locations, FAQ and contact page
- Choose seats from a visual seat layout
- Enter passenger details and confirm the booking
- Print the ticket

**Admin**
- Log in to the admin dashboard
- Add, edit and delete bus routes (company, from/to, price, seats, type, time)
- View reservations and update their payment/booking status
- Delete reservations

## Tech stack

- **Backend:** PHP (uses the old `mysql_*` functions, so it needs PHP 5.x)
- **Database:** MySQL / MariaDB
- **Frontend:** HTML, CSS, JavaScript, jQuery, plus some jQuery plugins (Facebox, prettyPhoto, a date picker)

## Project structure

```
BUS-Ticket-Booking/
├── index.php          # home page: search for a bus, admin login
├── selectset.php      # choose seats
├── seatlocation.php   # seat layout of a bus
├── save.php           # save the booking
├── print.php          # printable ticket
├── Buslist.php        # list of buses
├── Schedule*.php      # bus schedules
├── Location.php, Contact.php, FAQ.php
├── login.php          # admin login
├── db.php             # database connection settings
├── ticket.sql         # database schema and sample data
├── admin/             # admin dashboard (routes, reservations, status)
├── css/, js/, lib/, src/, vallenato/, xres/   # styles and scripts
└── images/, img/, media/, *.jpg               # images
```

## Database

`ticket.sql` creates a database with four tables:

| Table | Purpose |
|---|---|
| `admin` | admin login accounts |
| `route` | bus routes: company, from/to, price, number of seats, type, time |
| `customer` | passenger details and booking status |
| `reserve` | reserved seats per bus and date |

## Setup

1. Install a local server with **PHP 5.6** and MySQL, for example XAMPP 5.6.
2. Copy the `BUS-Ticket-Booking` folder into the web root (`htdocs/` for XAMPP).
3. Open phpMyAdmin, create a database named `ticket` and import `ticket.sql`.
4. If your MySQL username or password is different, edit `db.php`.
5. Open `http://localhost/BUS-Ticket-Booking/` in your browser.

**Default admin login:** username `badhan`, password `badhan`. Change it after the first login.

## Notes

This was built as an academic project and is not meant for production use:
- It uses the `mysql_*` extension, which was removed in PHP 7. Running it on PHP 7+ means switching to `mysqli` or PDO.
- Queries are built from user input without prepared statements, and passwords are stored as plain text.
- `cancel.php` uses a `config.php` file and a `user_history` table that are not in this repository, so cancelling a booking does not work yet.


