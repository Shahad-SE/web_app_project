# Muqrin Study Hub

Muqrin Study Hub is an online learning marketplace I built for students. Students can sell their study materials, like PDF summaries and video lessons, and other students can search for them and buy them.
Sellers upload and manage their products from one dashboard, buyers browse, filter and purchase, and the platform takes a commission on every sale.

**Student:** Shahad Alhejali (4311027)
**Course:** CS317 – Web Development
**Instructor:** Dr. Ali Ahmed

---

## Technologies

| Layer | Technology |
|---|---|
| Front end | HTML, CSS, JavaScript |
| Web pages | PHP (XAMPP / Apache) |
| Back end API | Django 5.0.14, Python 3.12 |
| Database | MariaDB 10.4 (MySQL, via XAMPP) |

The PHP front end calls the Django API for **login and registration**, so Django must be running while you use the site.

### Dependencies

Listed in `requirements.txt`:

```
asgiref==3.13.0
Django==5.0.14
mysqlclient==2.3.2
sqlparse==0.6.1
tzdata==2026.6
```

---

## Folder structure

```
muqrin_study_hub.zip
├── django_project/        Django project (config/, market/, manage.py)
├── php_frontend/          PHP pages, CSS, JS and uploads/
├── database/
│   └── DB_muqrin_study_hub.sql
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

> Database settings are in `config/settings.py` (default XAMPP user `root` with an empty password). Change them if your MySQL uses a different user or password.

### 4. Run the PHP front end
1. Copy the `php_frontend` folder into `C:\xampp\htdocs\` and rename it to `muqrin`.
2. Open http://localhost/muqrin/register.php


---

## Demo accounts

| Role | Username | Password |
|---|---|---|
| Seller | demo_seller | [password] |
| Buyer | demo_buyer | [password] |

Admin panel: http://127.0.0.1:8000/admin — create your own admin account with:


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

## Deploying to Render

`render.yaml` defines two Docker web services:

| Service | Folder | What it runs |
|---|---|---|
| `muqrin-api` | `django_project/` | Django API with gunicorn |
| `muqrin-web` | `php_frontend/` | PHP pages on Apache |

Render has no MySQL, so the database runs on a free external MySQL host (e.g. Aiven or TiDB Cloud). Import `database/DB_muqrin_study_hub.sql` there once.

Environment variables (set in the Render dashboard): `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER`, `DB_PASSWORD` on both services, and `DJANGO_API_URL` (the `muqrin-api` URL) on `muqrin-web`.

Note: on the free plan, files uploaded after deployment are lost when the service redeploys or restarts.

