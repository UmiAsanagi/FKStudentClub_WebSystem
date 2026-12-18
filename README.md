# FK Student Club Management System

A full-stack PHP & MySQL web system for managing faculty clubs, committees and events, with QR-code attendance, merit points and analytics dashboards. It has separate dashboards for Administrators, Committee members and Students.

![Login page](https://umiasanagi.github.io/hasif-portfolio/images/web-1.png)

## Features

- **QR attendance check-in:** committees generate time-limited QR slots. Students scan them with their webcam and are marked Present, Late or Absent automatically.
- **Merit points & rankings:** each check-in awards points, which feed a faculty engagement leaderboard and student activity tiers.
- **Analytics dashboards:** Chart.js charts for events per club, popular events and attendance trends.
- **Role-based access:** hashed passwords, session-based login and prepared SQL statements.
- **Full management:** create, edit and delete clubs, committees, events, users and memberships.

| | |
|---|---|
| ![Event registration](https://umiasanagi.github.io/hasif-portfolio/images/web-2.png) | ![Event management](https://umiasanagi.github.io/hasif-portfolio/images/web-3.png) |

## Run it locally (about 5 minutes)

1. Install [XAMPP](https://www.apachefriends.org), then start **Apache** and **MySQL** in the XAMPP Control Panel.
2. Copy this repository into `C:\xampp\htdocs\FKstudentclub\`.
3. Open http://localhost/phpmyadmin, create a database named `fkclub`, and import `database/fkclub.sql`.
4. Open http://localhost/FKstudentclub/login.php.

If your MySQL password or database name is different, edit `config.php`.

## Demo logins

The password for every account is `demo123`. Choose the matching **User Role** on the login page.

| Role | User ID | What you'll see |
|---|---|---|
| Administrator | `A001` | Analytics dashboard, users, clubs, faculty engagement rankings |
| Committee | `C001` | Committee, events, QR check-in slots |
| Student | `S001` | Student dashboard, profile, QR attendance scanner |

All data is sample data with placeholder names and emails.

## Tech

- PHP
- MySQL
- JavaScript
- HTML
- CSS
- [Chart.js](https://www.chartjs.org/)
- [PHP QR Code](https://phpqrcode.sourceforge.net/) (LGPL, in `lib/phpqrcode`)
- [html5-qrcode](https://github.com/mebjas/html5-qrcode)

## Credits

Group project, Faculty of Computing, Universiti Malaysia Pahang Al-Sultan Abdullah.
