# FixFinder - Technician-Customer Web Application

FixFinder is a web application designed to connect technicians with customers, providing a streamlined platform for finding and booking reliable technician services. This README provides an in-depth explanation of how the application works, including its key features, installation instructions, and usage guidelines.

## Table of Contents
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
- [Features](#features)
- [Installation](#installation) - *See [Getting Started](#getting-started)*
- [Usage](#usage)
- [Contributing](#contributing)
- [License](#license)

## Project Structure

This project is a full-stack application composed of two main parts:

-   **Backend:** A Django-based application that provides the API, handles business logic, user authentication, database interactions, and real-time chat functionality.
-   **Frontend:** A Flutter-based application that provides the user interface for web browsers.

Each part has its own specific setup and dependencies, detailed in their respective README files.

## Getting Started

To get the FixFinder application up and running, you will need to set up both the backend and the frontend components.

-   **Backend Setup:**
    For detailed instructions on how to set up the Django backend, please refer to the [backend/README.md](backend/README.md). This includes setting up the environment, installing dependencies, configuring the database, and running the development server.

-   **Frontend Setup:**
    For detailed instructions on how to set up the Flutter frontend, please refer to the [frontend/README.md](frontend/README.md). This includes installing Flutter, setting up dependencies, and running the frontend application.

## Features
- **Technician Search**: Customers can search for qualified technicians based on location, expertise, and ratings. Detailed technician profiles provide information on experience, availability, and reviews, assisting customers in making informed decisions.

- **Repair Orders**: Technicians can get orders from multiple customers for product repairs.

- **User Authentication**: Secure user authentication is implemented to ensure only authorized users can access the system. Passwords are securely stored and verified.

- **Rating and Reviews**: Customers can rate technicians and leave reviews based on their experiences. This feature promotes trust and transparency within the platform.

- **Admin Dashboard**: An administrative dashboard is available to manage users, technicians, and monitor system activities. It provides functionalities for user and technician verification, content moderation, and generating reports.

## Installation
For detailed installation and setup instructions, please see the [Getting Started](#getting-started) section above, which will guide you to the specific README files for the backend and frontend.

The general prerequisites are:
1. [Python version 3 or higher](https://www.python.org/downloads/)
2. [Django version 4.2 or higher](https://www.google.com/url?sa=t&rct=j&q=&esrc=s&source=web&cd=&cad=rja&uact=8&ved=2ahUKEwj3qOjd4IuAAxXiQ0EAHUJADVUQFnoECBcQAQ&url=https%3A%2F%2Fdocs.djangoproject.com%2Fen%2F4.2%2Ftopics%2Finstall%2F&usg=AOvVaw1qEQ6UM0hycn1frbGP1Qr8&opi=89978449)
3. [MySQL Verison 8.0.0 or higher](https://dev.mysql.com/downloads/installer/)
4. [Flutter Version 3.0 or higher](https://www.google.com/url?sa=t&rct=j&q=&esrc=s&source=web&cd=&cad=rja&uact=8&ved=2ahUKEwiDvI-R4YuAAxWGWUEAHYXoCAcQFnoECB4QAQ&url=https%3A%2F%2Fdocs.flutter.dev%2Fget-started%2Finstall&usg=AOvVaw0_DysGRxe6bHMb0c8Whvun&opi=89978449)

The old detailed instructions have been moved to the respective `backend/README.md` and `frontend/README.md` files.

## Usage
1. Register as a customer or technician through the provided registration form.
2. Use the search functionality to find qualified technicians based on your location, expertise requirements, and ratings.
3. View technician profiles to gather detailed information, including experience, availability, and customer reviews.
4. Chat with a technician and agree on a good rate for your device fix
5. Technicians can accept or propose alternative offers and also initiate an order once you come to an agreement.
6. Track the status of your appointments and receive notifications throughout the service process.
7. After the service is completed, customers can rate the technician and leave a review to provide feedback.

## Contributing
We welcome contributions from the community! If you'd like to contribute to FixFinder, please follow our [Contribution Guidelines](CONTRIBUTING.md) for details on how to get started.

## License
FixFinder is released under the [MIT License](LICENSE). Feel free to use, modify, and distribute this project as per the terms of the license.

---

We hope this documentation provides a comprehensive understanding of the FixFinder web application.
