# Backend Setup

## Project Overview

This backend serves the FixFinder application. It handles user authentication, real-time chat functionality, and core application logic. It is built using Django and Django Rest Framework.

## Prerequisites

- Python 3 (3.8+ recommended)
- pip (Python package installer)
- MySQL Server

## Environment Setup

### 1. Create and Activate Virtual Environment

It's highly recommended to use a virtual environment to manage project dependencies.

```bash
# Navigate to the backend directory if you aren't already there
cd backend

# Create a virtual environment (named 'venv' here)
python3 -m venv venv
# or python -m venv venv

# Activate the virtual environment
# On macOS and Linux:
source venv/bin/activate
# On Windows:
# venv\Scripts\activate
```

### 2. Create `.env` File

The backend configuration relies on environment variables. These are loaded from a `.env` file located at `backend/fixfinder/.env`.

You can create this file by copying the example below and populating it with your actual credentials.

Create a file named `.env` inside the `backend/fixfinder/` directory with the following content:

```env
# Django Secret Key - Make this a long, random string
SECRET_KEY=your_super_secret_django_key_here

# Database Configuration
DB_NAME=your_db_name
DB_USER=your_db_user
DB_PASS=your_db_password
DB_HOST=localhost # or your db host ip/dns

# Email Configuration (e.g., for password reset, email verification)
EMAIL_HOST=your_email_host_smtp_server # e.g., smtp.example.com
EMAIL_PORT=587 # Or 465 for SSL
EMAIL_HOST_USER=your_email_address
EMAIL_HOST_PASSWORD=your_email_password
```

**Note:** Ensure the `.env` file is added to your `.gitignore` to prevent committing sensitive credentials.

## Install Dependencies

Once your virtual environment is activated and the `.env` file is configured:

```bash
# Ensure you are in the 'backend' directory where requirements.txt is located
pip install -r requirements.txt
```

## Database Setup

This project uses MySQL. Ensure your MySQL server is running and accessible with the credentials provided in your `.env` file.

After installing dependencies:

1.  **Make Migrations:**
    This command creates new migration files based on the changes detected to your models.
    ```bash
    python manage.py makemigrations
    ```

2.  **Apply Migrations:**
    This command applies the pending migrations to the database, creating or updating the schema.
    ```bash
    python manage.py migrate
    ```

## Running the Development Server

Once the dependencies are installed and the database is set up:

```bash
# Ensure you are in the 'backend' directory where manage.py is located
python manage.py runserver
```

The development server will typically start on `http://127.0.0.1:8000/`.

## API Endpoints

The backend exposes several API endpoints for various functionalities. Key groups of endpoints include:

-   `/auth/`: For user authentication (login, registration, logout, password reset, etc.).
-   `/chat/`: For real-time chat functionalities (details depend on implementation).
-   Other endpoints related to core application features.

Refer to `fixfinder/urls.py` and specific app `urls.py` files (e.g., `core/urls.py`, `chat/urls.py`) for a detailed list of endpoints.

## Authentication

Authentication is handled by `dj_rest_auth`. It uses JSON Web Tokens (JWT) for authenticating users. Upon successful login, JWT access and refresh tokens are provided to the client. The access token is typically sent in the `Authorization` header for protected requests.

-   **Registration:** `auth/registration/`
-   **Login:** `auth/login/`
-   **Logout:** `auth/logout/`
-   **Password Reset:** `auth/password/reset/`
-   **Token Refresh:** `auth/token/refresh/`

## Channels/WebSockets

The backend uses Django Channels to enable real-time communication, primarily for the chat feature. This allows for bidirectional communication between the client and server over WebSockets. The specific WebSocket endpoints and message formats are defined within the `chat` application.

---

Happy Coding!
