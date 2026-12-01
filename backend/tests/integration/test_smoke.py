import sys
import httpx
import uuid
import datetime

BASE_URL = "http://localhost:8000"

def run_smoke_test(id_token: str):
    headers = {
        "Authorization": f"Bearer {id_token}",
        "Content-Type": "application/json"
    }

    print("1. Testing Health Endpoint...")
    r = httpx.get(f"{BASE_URL}/healthz")
    assert r.status_code == 200
    print("Health OK")

    print("\n2. Listing Trips (Empty State)...")
    r = httpx.get(f"{BASE_URL}/api/v1/trips", headers=headers)
    assert r.status_code == 200, r.text
    initial_count = r.json().get("count", 0)
    print(f"Current trips count: {initial_count}")

    print("\n3. Creating a Trip...")
    op_id = str(uuid.uuid4())
    create_headers = {**headers, "x-op-id": op_id}
    trip_data = {
        "name": "Integration Test Trip",
        "destination": "London",
        "departureTime": {
            "utcInstant": datetime.datetime.now(datetime.UTC).isoformat(),
            "ianaTimeZone": "Europe/London",
            "rawLocalText": "2026-08-20 10:00",
            "confirmedByUser": True
        }
    }
    r = httpx.post(f"{BASE_URL}/api/v1/trips", headers=create_headers, json=trip_data)
    assert r.status_code == 200, r.text
    trip_response = r.json()["data"]
    trip_id = trip_response["tripId"]
    print(f"Created trip: {trip_id}")

    print("\n4. Getting the Trip...")
    r = httpx.get(f"{BASE_URL}/api/v1/trips/{trip_id}", headers=headers)
    assert r.status_code == 200, r.text
    print(f"Fetched trip: {r.json()['data']['name']}")

    print("\n5. Updating the Trip...")
    update_op_id = str(uuid.uuid4())
    update_headers = {**headers, "x-op-id": update_op_id}
    r = httpx.patch(f"{BASE_URL}/api/v1/trips/{trip_id}", headers=update_headers, json={"name": "Updated Test Trip"})
    assert r.status_code == 200, r.text
    print(f"Updated trip name: {r.json()['data']['name']}")

    print("\n6. Soft Deleting the Trip...")
    delete_op_id = str(uuid.uuid4())
    delete_headers = {**headers, "x-op-id": delete_op_id}
    r = httpx.post(f"{BASE_URL}/api/v1/trips/{trip_id}/delete", headers=delete_headers)
    assert r.status_code == 200, r.text
    print(f"Deleted trip, isDeleted: {r.json()['data']['isDeleted']}")

    print("\nAll integration smoke tests passed successfully!")

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: python test_smoke.py <firebase_id_token>")
        sys.exit(1)
    
    token = sys.argv[1]
    run_smoke_test(token)
