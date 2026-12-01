# TripHub - App UI & Screen Structure

This document outlines the complete User Interface (UI) structure and navigation hierarchy of the **TripHub** mobile application.

```mermaid
flowchart TD
    Login["🔐 Login Page (/login)"] -->|"Authenticated"| Home["🏠 Home Screen: My Trips (/)"]

    Home -->|"FAB (+)"| TripCreate["📝 Create Trip (/trips/new)"]
    Home -->|"Tap Trip Card"| TripDetail["✈️ Trip Details (/trips/:id)"]
    Home -->|"Delete Action"| DeleteTripModal["⚠️ Delete Trip Dialog"]

    TripDetail -->|"Edit Button"| TripEdit["📝 Edit Trip (/trips/:id/edit)"]
    TripDetail -->|"Share Button"| ShareDialog["📲 Native Share Sheet"]
    TripDetail -->|"FAB / Add Item"| AddItemModal["📑 Add to Itinerary Bottom Sheet"]

    TripDetail -->|"Tap Flight Card"| FlightForm["✈️ Flight Form (Edit)"]
    TripDetail -->|"Tap Hotel Card"| HotelForm["🏨 Hotel Form (Edit)"]
    TripDetail -->|"Tap Rental Card"| RentalForm["🚗 Car Rental Form (Edit)"]
    TripDetail -->|"Tap Parking Card"| ParkingForm["🅿️ Parking Form (Edit)"]
    TripDetail -->|"Tap Spot Card"| SpotForm["📍 Spot Form (Edit)"]

    AddItemModal -->|"Select Flight"| FlightFormNew["✈️ Flight Form (New + AI Scan)"]
    AddItemModal -->|"Select Hotel"| HotelFormNew["🏨 Hotel Form (New)"]
    AddItemModal -->|"Select Car Rental"| RentalFormNew["🚗 Car Rental Form (New)"]
    AddItemModal -->|"Select Parking"| ParkingFormNew["🅿️ Parking Form (New)"]
    AddItemModal -->|"Select Place/Spot"| SpotFormNew["📍 Spot Form (New)"]
```

---

## Web-only differences

| Area | Web |
|---|---|
| Login | "Try demo (no sign-up)" is the primary button; server wake-up notice |
| Trip list / trip page | Demo banner with **Start over** |
| Width > 600 px | Phone layout centered at 560 px |
| Reminders | Listed as "Planned"; sent only by the Android app |
| Routes | `/trips/:id`, `/trips/:id/edit`, `/trips/:id/form` survive refresh and Back |

## 1. Screen Hierarchy & Navigation Flow

### 1.1 Authentication Layer

* **Screen**: `LoginPage` (`/login`)
* **Purpose**: User onboarding and authentication.
* **Key Elements**:
  * App branding & logo.
  * Google Sign-In & Email authentication options.
  * Automatically redirects authenticated users to the **Home Screen (`/`)**.

---

### 1.2 Home Screen: Trip List (`/`)

* **Screen**: `TripListPage`
* **Purpose**: Primary dashboard displaying all created trips.
* **AppBar**:
  * Title: `"My Trips"`
  * Action: Logout icon button (signs out user and redirects to `/login`).
* **Main Content**:
  * **Empty State**: Friendly illustration and prompt when no trips exist.
  * **Trip Cards List**:
    * Trip Name (e.g. *"Summer Vacation"*)
    * Destination (e.g. *"Tokyo, Japan"*)
    * Departure / Countdown Badge (e.g. *"Departs soon"*, *"Upcoming"*, *"Past"*)
    * Delete button (triggers confirmation dialog).
* **Floating Action Button (`+`)**:
  * Opens the **Create Trip Page (`/trips/new`)**.

---

### 1.3 Trip Create & Edit Form (`/trips/new`, `/trips/:id/edit`)

* **Screen**: `TripFormPage`
* **Purpose**: Create a new trip or edit existing trip metadata.
* **AppBar**:
  * Title: `"New Trip"` or `"Edit Trip"`
  * Action (when editing): Delete Trip icon button.
* **Form Inputs**:
  * **Trip Name** *(Required)*: Text input with icon.
  * **Destination** *(Required)*: Text input with location icon.
  * **Departure Date** *(Optional)*: Interactive date picker with clear button.
  * **Return / End Date** *(Optional)*: Interactive date picker with clear button.
* **Actions**:
  * `"Create Trip"` / `"Save Changes"` filled button.

---

### 1.4 Trip Details Screen (`/trips/:id`)

* **Screen**: `TripDetailPage`
* **Purpose**: Central hub for viewing trip overview, statistics, and managing the complete itinerary.
* **AppBar**:
  * Title: Dynamic Trip Name (e.g. *"Tokyo Tour"*).
  * **Edit Icon (✏️)**: Opens `TripFormPage` to update trip info and dates.
  * **Share Icon (📤)**: Generates a formatted plain-text itinerary summary and opens the native OS Share dialog.

#### 1.4.1 Trip Overview Hero Card

* Elevated container prominently styled with primary theme colors:
  * **Trip Title & Destination**: Large typography with location icon.
  * **Date Range**: Formatted date string (e.g., *"Aug 20, 2026 – Aug 28, 2026"*).
  * **Status Badge**: *"Upcoming"* vs *"Past Trip"*.
  * **Category Badges Strip**: Live counts for ✈️ Flights, 🏨 Hotels, 🚗 Rentals, 🅿️ Parking, and 📍 Spots.

#### 1.4.2 Itinerary Content Area

* **Empty State (when no cards added)**:
  * Travel illustration and helpful guide.
  * 5 Quick-Add interactive tiles to immediately create:
    1. ✈️ **Flight** *(with AI Boarding Pass scan prompt)*
    2. 🏨 **Hotel & Lodging**
    3. 🚗 **Car Rental**
    4. 🅿️ **Parking**
    5. 📍 **Spot / Attraction**
* **Populated State (when cards exist)**:
  * **Upcoming Itinerary Section**: Chronologically sorted list of active items.
  * **Past Items Section**: Expandable/collapsible history tile.
  * **Card Items UI**:
    * **Flight Card**: Airline, flight #, route (`JFK ➔ CDG`), departure time, confirmation code badge.
    * **Hotel Card**: Hotel name, address, check-in date, confirmation code badge.
    * **Car Rental Card**: Agency name, pickup & return addresses, vehicle type.
    * **Parking Card**: Lot name, address, spot number, shuttle badge.
    * **Spot Card**: Place name, category tag, address, notes, visited status indicator.
  * **Card Interactions**:
    * **Tap card**: Opens the respective Card Form in Edit mode with pre-filled details.
    * **Card Menu (⋮)**: Quick **Edit** or **Delete** with confirmation alert.

#### 1.4.3 Floating Action Button (`+ Add Item`)

* Tapping opens the **"Add to Itinerary" Bottom Sheet Modal**.

---

### 1.5 "Add to Itinerary" Modal Bottom Sheet

* **Component**: Bottom Sheet
* **Purpose**: Quick categorization picker for new travel bookings.
* **Options**:
  1. ✈️ **Flight**: Airline, flight #, airports, departure/arrival times *(Includes **AI Scan** badge)*.
  2. 🏨 **Hotel & Lodging**: Booking ref, stay dates, hotel address, breakfast/parking amenities.
  3. 🚗 **Car Rental**: Agency, vehicle model, pickup and return locations/times.
  4. 🅿️ **Parking**: Parking lot name, spot number, shuttle frequency & phone.
  5. 📍 **Place / Spot**: Sightseeing, restaurants, attractions, and custom notes.

---

### 1.6 Card Form Screens (Add / Edit)

| Card Type                | Screen Component      | Key Form Fields & Capabilities                                                                                                                                                                                 |
| :----------------------- | :-------------------- | :------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| ✈️**Flight**     | `FlightFormPage`    | •**Auto-fill with AI Scan**: Camera & Gallery document upload• Airline & Flight Number• Departure & Arrival Airports (IATA)• Departure & Arrival Timestamps (UTC ISO)• Delete button (when editing) |
| 🏨**Hotel**        | `HotelFormPage`     | • Hotel Name & Address• Confirmation / Booking Code• Phone Number• Check-in & Check-out Timestamps• Includes Breakfast & Includes Parking toggles• Delete button (when editing)                          |
| 🚗**Car Rental**   | `CarRentalFormPage` | • Rental Company Name• Pickup Address & Return Address• Car Type / Model (e.g. SUV, Sedan)• Confirmation Code & Phone• Pickup Time & Return Time• Delete button (when editing)                           |
| 🅿️**Parking**    | `ParkingFormPage`   | • Lot Name & Address• Spot Number / Section & Landmark• Daily Rate ($)• Entry Time & Exit Time• Airport / Free Shuttle toggle with frequency & dispatch phone• Delete button (when editing)              |
| 📍**Spot / Place** | `SpotFormPage`      | • Spot / Attraction Name• Category (Restaurant, Museum, Viewpoint, etc.)• Address / Location• Notes / Tips / Operating Hours• Mark as Visited toggle• Delete button (when editing)                       |

---

## 2. Summary Table of Routes & Screens

| Route / Path           | Screen Widget         | Description                                           |
| :--------------------- | :-------------------- | :---------------------------------------------------- |
| `/login`             | `LoginPage`         | User login and authentication entry                   |
| `/`                  | `TripListPage`      | Home screen listing all user trips                    |
| `/trips/new`         | `TripFormPage`      | Create a new trip with destination & dates            |
| `/trips/:id`         | `TripDetailPage`    | Trip overview header, statistics, and itinerary cards |
| `/trips/:id/edit`    | `TripFormPage`      | Edit trip destination, name, and dates                |
| *(Modal Navigation)* | `FlightFormPage`    | Create or edit flight card (with AI extraction)       |
| *(Modal Navigation)* | `HotelFormPage`     | Create or edit hotel reservation                      |
| *(Modal Navigation)* | `CarRentalFormPage` | Create or edit rental car booking                     |
| *(Modal Navigation)* | `ParkingFormPage`   | Create or edit parking reservation                    |
| *(Modal Navigation)* | `SpotFormPage`      | Create or edit destination spots and sights           |

---

## Trip page sections (Phases 1–2)

| Order | Section | Shows | Tap |
|---|---|---|---|
| 1 | Trip header | route and date range derived from the itinerary | — |
| 2 | **Next up** | next deadline with live countdown | opens that card |
| 3 | **Parking pin** | return day only: lot, spot, note, photo | Navigate / Uber / Lyft |
| 4 | **Reminders** | scheduled · passed · unconfirmed · notifications off | unconfirmed row opens its card |
| 5 | **Checklist** | colored notes with tick, recolor, add, delete | — |
| 6 | Route map | airports and legs | — |
| 7 | **Timeline** | days (Today / Tomorrow), No date yet, Ideas, collapsed Past | tile opens its form |

| Route | Screen | Added |
|---|---|---|
| `/settings` | `SettingsPage` — temperature °F / °C | Phase 1 |
| flight form → **Original** tab | scanned ticket image (device-local) | Phase 1 |
| all card forms | times in local zone + "These times are correct" | Phase 2 |
| parking form | photos of where you parked | Phase 2 |

