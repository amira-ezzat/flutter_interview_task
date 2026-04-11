# 📅 Meeting Room Booking App

A Flutter application built as an interview task for booking meeting rooms, viewing available rooms, and managing time-slot reservations with validation to avoid conflicts.

---

## 🚀 How to Run the Project

flutter pub get  
flutter run

> Make sure Flutter SDK is installed and properly configured.

---

## 🧰 Libraries Used

- dio → For handling API requests
- flutter_bloc → For state management (Cubit)
- equatable → For comparing states efficiently

---

## 🏗️ Architecture

The project follows Clean Architecture:

lib/
├── core/            → Shared resources (API client, constants, utilities)
│   ├── api/         → Dio helper and network configuration
│   ├── utils/       → App colors, images, constants, helpers
│
├── data/            → API services, models, repository implementation
├── domain/          → Entities, repository contracts, use cases
└── presentation/    → UI layer (Cubit, screens, widgets)

---

## 🧠 Key Decisions

- Used Cubit (Bloc pattern) for simple and scalable state management
- Used Dio for API handling
- Applied Clean Architecture for separation of concerns
- Implemented time slot validation to prevent overlapping bookings
- Handled loading, success, and error states in UI

---

## ⚙️ API Base URL

https://employeevoice.hub2.icall.com.eg

---

## 📡 API Endpoints

### Get Rooms
GET /items/rooms

### Get Bookings
GET /items/bookings

### Filter Bookings by Room
GET /items/bookings?filter[room_id][_eq]={room_id}

### Create Booking
POST /items/bookings

Request Body:
{
"room_id": 1,
"date": "2026-04-10",
"start_time": "10:00",
"end_time": "11:00",
"user_name": "Ahmed"
}

---

## ✨ Features

### 🟣 Splash Screen
Animated startup screen
Preloads data before navigation

### 🏢 Rooms List
- Displays meeting rooms
- Shows room name + capacity
- Button to book room

---

### 📅 Booking Screen
- Select room
- Choose date
- Choose start & end time
- Enter user name

---

### 📋 Existing Bookings
- Shows all bookings for selected room
- Helps avoid time conflicts

---

### ⚠️ Booking Validation
- Prevents overlapping bookings
- Ensures valid time slots per room

---

## ⏱️ Time Spent

~ 3–4 hours
---

## 📦 Deliverables

- Flutter project (Clean Architecture)
- GitHub repository
- README file
- Optional APK / Web build

---
## 📸 Screenshots

### 🏠 Home Screen
![Splash Screen](screenshots/splash.png)

---

### 🏠 Home Screen
![Home Screen](screenshots/home.png)

---

### 🏢 Rooms List
![Rooms Screen](screenshots/rooms.png)

---

### 📅 Bookings Screen
![Bookings Screen](screenshots/bookings.png)

---

### ✏️ Create Booking
![Create Booking](screenshots/create_booking.png)

## 🎯 Notes

- Focus was on clean and readable code
- Prioritized simplicity and maintainability
- Core requirement: booking logic + validation