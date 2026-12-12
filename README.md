# Prime Hotel – Hotel Booking & Management System

## Project Overview

Prime Hotel is a web-based hotel booking and management system designed to make hotel operations easier to manage. Customers can browse rooms, check availability, make reservations, and manage their bookings. Staff can handle reservations and room status, while administrators can manage rooms, staff, customers, and reports.

The system is developed using PHP and MySQL, with a frontend built using HTML, CSS, and JavaScript. It is intended to reduce manual work, help prevent double bookings, and improve the management of hotel information.

## Main Features

### Customer
- Register and log in.
- Browse room types, details, prices, and availability.
- Search for rooms using check-in and check-out dates and guest count.
- Make room reservations.
- Submit payment information.
- View and manage booking history.
- Update profile information.

### Staff / Reception
- Access the staff or reception dashboard.
- View and manage customer reservations.
- Create bookings for walk-in customers.
- Monitor and update room availability and status.
- Handle customer check-in and check-out.

### Administrator
- Access the admin dashboard.
- Add, update, and delete room information.
- Manage room types and pricing.
- Manage staff accounts and customer information.
- Monitor reservations.
- View or generate booking, revenue, and occupancy reports.
- Configure system settings.

## Technology Stack

| Component | Technology |
|---|---|
| Frontend | HTML5, CSS3, JavaScript |
| Backend | PHP |
| Database | MySQL |
| Local web server | Apache (XAMPP) |

## System Requirements

- PHP 7.4 or later
- MySQL 5.7 or later
- Apache web server
- XAMPP (recommended for local setup)
- A modern web browser

## Installation and Setup

1. Install [XAMPP](https://www.apachefriends.org/).
2. Start **Apache** and **MySQL** from the XAMPP Control Panel.
3. Copy the Prime Hotel project folder into the XAMPP `htdocs` directory.
4. Open phpMyAdmin at `http://localhost/phpmyadmin`.
5. Create a MySQL database for the project.
6. Import the project's database SQL file into the database you created.
7. Open the database configuration file in the project and update the host, username, password, and database name to match your local MySQL setup.
8. Open the project in your browser using its folder name, for example:
   `http://localhost/your-project-folder/`

**Note:** The database SQL filename and exact configuration-file location should be checked against the project source code. The example URL above should be adjusted to match the folder name used in `htdocs`.

## Database Overview

The database design described for Prime Hotel includes the following main entities:

- **Users:** Stores customer, staff, and administrator account information and roles.
- **Room_Types:** Stores room categories, prices, and capacity.
- **Rooms:** Stores individual room information, room numbers, types, and status.
- **Reservations:** Stores booking details, including the user, room, check-in date, check-out date, and reservation status.
- **Payments:** Stores payment information associated with reservations, including amount, method, and payment status.

## System Modules

- **Customer Module:** Account access, room search, booking, payment, booking history, and profile management.
- **Staff Module:** Reservation handling, room-status updates, and check-in/check-out operations.
- **Admin Module:** Room and staff management, reservation oversight, and report generation.

## Project Purpose

Prime Hotel aims to provide a centralized system for hotel room reservations and day-to-day management. It brings customer booking activities, staff operations, and administrative tasks together in one web application.
