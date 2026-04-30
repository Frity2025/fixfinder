#!/bin/bash
set -e

echo "Setting up FixFinder development environment..."

# Backend setup
echo "Configuring backend..."
pip install pysqlite3-binary
# Ensure other dependencies are installed, excluding mysqlclient and twisted-iocpsupport
grep -v -E "mysqlclient|twisted-iocpsupport" backend/requirements.txt > backend/requirements_clean.txt
pip install -r backend/requirements_clean.txt
pip install --upgrade djangorestframework-simplejwt

cd backend
python3 manage.py migrate
# Note: superuser creation is omitted here as it's already done or should be interactive

# Frontend setup
echo "Configuring frontend..."
cd ../frontend
flutter pub upgrade --major-versions
flutter build web

echo "Setup complete!"
echo "To run the backend: cd backend && python3 manage.py runserver"
echo "To run the frontend: cd frontend && flutter run -d chrome"
