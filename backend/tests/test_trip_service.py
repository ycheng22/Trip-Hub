import pytest
from unittest.mock import MagicMock
from datetime import datetime, timezone
from app.services.trip_service import TripService
from app.models.trip import TripDocument
from app.schemas.trip import TripCreate, TripUpdate
from app.core.errors import NotFoundError

@pytest.fixture
def mock_trip_repo():
    return MagicMock()

@pytest.fixture
def mock_idemp_repo():
    repo = MagicMock()
    repo.check_and_set.return_value = True
    return repo

@pytest.fixture
def service(mock_trip_repo, mock_idemp_repo):
    return TripService(trip_repo=mock_trip_repo, idemp_repo=mock_idemp_repo)

def test_create_trip(service, mock_trip_repo):
    mock_trip_repo.create.side_effect = lambda t: t
    
    trip_in = TripCreate(name="Paris Trip")
    trip = service.create_trip("user_1", "op_1", trip_in)
    
    assert trip.userId == "user_1"
    assert trip.name == "Paris Trip"
    assert trip.name_meta.source.value == "USER"
    assert trip.tripId is not None

def test_get_trip_success(service, mock_trip_repo):
    existing = TripDocument(
        tripId="t1", userId="u1", createdAt=datetime.now(), updatedAt=datetime.now()
    )
    mock_trip_repo.get.return_value = existing
    
    trip = service.get_trip("u1", "t1")
    assert trip.tripId == "t1"

def test_get_trip_cross_user_404(service, mock_trip_repo):
    existing = TripDocument(
        tripId="t1", userId="u2", createdAt=datetime.now(), updatedAt=datetime.now()
    )
    mock_trip_repo.get.return_value = existing
    
    with pytest.raises(NotFoundError):
        service.get_trip("u1", "t1")

def test_get_trip_deleted_404(service, mock_trip_repo):
    existing = TripDocument(
        tripId="t1", userId="u1", createdAt=datetime.now(), updatedAt=datetime.now(),
        isDeleted=True
    )
    mock_trip_repo.get.return_value = existing
    
    with pytest.raises(NotFoundError):
        service.get_trip("u1", "t1")

def test_update_trip(service, mock_trip_repo):
    existing = TripDocument(
        tripId="t1", userId="u1", createdAt=datetime.now(), updatedAt=datetime.now()
    )
    mock_trip_repo.get.return_value = existing
    mock_trip_repo.update.side_effect = lambda t: t
    
    trip_in = TripUpdate(destination="Tokyo")
    updated = service.update_trip("u1", "t1", "op_1", trip_in)
    
    assert updated.destination == "Tokyo"
    assert updated.destination_meta is not None

def test_delete_trip(service, mock_trip_repo):
    existing = TripDocument(
        tripId="t1", userId="u1", createdAt=datetime.now(), updatedAt=datetime.now()
    )
    mock_trip_repo.get.return_value = existing
    
    def mock_soft_delete(t):
        t.isDeleted = True
        return t
    mock_trip_repo.soft_delete.side_effect = mock_soft_delete
    
    deleted = service.delete_trip("u1", "t1", "op_1")
    assert deleted.isDeleted is True
