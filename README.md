# Muqrin Study Hub

Muqrin Study Hub is an online learning marketplace I built for students. Students can sell their study materials, like PDF summaries and video lessons, and other students can search for them and buy them.
Sellers upload and manage their products from one dashboard, buyers browse, filter and purchase, and the platform takes a commission on every sale.

**Student:** Shahad Alhejali (4311027)
**Course:** CS317 – Web Development
**Instructor:** Dr. Ali Ahmed

---

## Live demo

The application is deployed online:

| Part | Link |
|---|---|
| Website (PHP) | https://muqrin-web.onrender.com |
| Django API and admin panel | https://muqrin-api.onrender.com/admin |

> The site runs on Render's free plan, so it goes to sleep when nobody uses it. The first page can take up to a minute to load, and after that it is fast.

---

## Technologies

| Layer | Technology |
|---|---|
| Front end | HTML, CSS, JavaScript |
| Web pages | PHP (XAMPP / Apache) |
| Back end API | Django 5.0.14, Python 3.12 |
| Database | MariaDB 10.4 (MySQL, via XAMPP) |
| Hosting | Render (two Docker web services) |
| Online database | Aiven for MySQL |

The PHP front end calls the Django API for **login and registration**, so Django must be running while you use the site.

### Dependencies

Listed in `requirements.txt`:

```
asgiref==3.13.0
Django==5.0.14
mysqlclient==2.3.2
sqlparse==0.6.1
tzdata==2026.6
gunicorn==23.0.0
whitenoise==6.9.0
```

`gunicorn` runs Django on the server, and `whitenoise` serves the admin panel's CSS and JavaScript.

---

## Folder structure

```
muqrin_study_hub/
├── django_project/        Django project (config/, market/, manage.py) and its Dockerfile
├── php_frontend/          PHP pages, CSS, JS, uploads/ and its Dockerfile
├── database/
│   ├── DB_muqrin_study_hub.sql   Database dump (for phpMyAdmin)
│   └── aiven_import.sql          Same dump, prepared for Aiven
├── render.yaml            Render setup for the two services
├── README.md
└── requirements.txt
```

---

## How to run

### 1. Start XAMPP
Open the XAMPP Control Panel and start **Apache** and **MySQL**.

### 2. Create and import the database
1. Open http://localhost/phpmyadmin
2. Create a new database named `muqrin_study_hub` (collation `utf8mb4_general_ci`).
3. Select it, open the **Import** tab, choose `database/DB_muqrin_study_hub.sql` and click **Import**.

### 3. Run the Django back end
Open a terminal inside `django_project/`:

```bash
python -m venv venv
venv\Scripts\activate          # Windows
pip install -r ../requirements.txt
python manage.py runserver
```

Django runs at http://127.0.0.1:8000 — **keep this terminal open.**

> Database settings are in `config/settings.py`. They are read from environment variables, and when none are set they use the default XAMPP user `root` with an empty password, so nothing needs to change to run the project locally.

### 4. Run the PHP front end
1. Copy the `php_frontend` folder into `C:\xampp\htdocs\` and rename it to `muqrin`.
2. Open http://localhost/muqrin/register.php


---

## Demo accounts

| Role | Username | Password |
|---|---|---|
| Seller | demo_seller | [password] |
| Buyer | demo_buyer | [password] |

Admin panel: http://127.0.0.1:8000/admin (or https://muqrin-api.onrender.com/admin online). To create your own admin account locally:


```bash
python manage.py createsuperuser
```
## Main features

- Registration and login with roles (buyer / seller) through the Django API
- Seller dashboard (`seller.php`): add products with file upload, view own products, sales report (orders, commission, net earnings)
- Product browsing with search and filters
- Purchase flow with automatic platform commission
- Django admin panel for managing users, products and orders

---

## Deployment

The project is hosted on **Render**, with the database on **Aiven**. The code is on GitHub, and Render builds the site from it automatically every time I push.

`render.yaml` defines two Docker web services:

| Service | Folder | What it runs |
|---|---|---|
| `muqrin-api` | `django_project/` | Django API with gunicorn |
| `muqrin-web` | `php_frontend/` | PHP pages on Apache |

### How I deployed it

1. **Database:** Render does not offer MySQL, so I created a free MySQL database on Aiven and imported `database/aiven_import.sql` into it. This file is the same dump with one line added at the top, because Aiven refuses tables without a primary key and phpMyAdmin dumps add the keys at the end.
2. **Settings:** The database details, the Django secret key and the address of the Django API are read from environment variables instead of being written in the code. On my laptop the old XAMPP values are used.
3. **Render:** I created both services from `render.yaml` (New → Blueprint) and set these environment variables in the Render dashboard:
   - On both services: `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER`, `DB_PASSWORD`
   - On `muqrin-web`: `DJANGO_API_URL` (the address of `muqrin-api`)

### Limitations of the free plan

- The services sleep after 15 minutes without visitors, so the first page after that loads slowly.
- Files uploaded after deployment are lost when a service restarts or redeploys. The demo files included in the code always stay.
