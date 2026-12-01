import pytest
from unittest.mock import MagicMock
from datetime import datetime

from app.services.card_service import CardService
from app.core.errors import NotFoundError

# Import models and schemas for each card type
from app.models.flight import FlightSegmentDocument
from app.schemas.flight import FlightSegmentCreate, FlightSegmentUpdate

from app.models.parking import ParkingDocument
from app.schemas.parking import ParkingCreate, ParkingUpdate

from app.models.car_rental import CarRentalDocument
from app.schemas.car_rental import CarRentalCreate, CarRentalUpdate

from app.models.hotel import HotelDocument
from app.schemas.hotel import HotelCreate, HotelUpdate

from app.models.spot import SpotDocument
from app.schemas.spot import SpotCreate, SpotUpdate

from app.models.trip import TripDocument

CARD_CONFIGS = [
    {
        "doc_class": FlightSegmentDocument,
        "create_class": FlightSegmentCreate,
        "update_class": FlightSegmentUpdate,
        "test_field": "airline",
        "test_value": "Delta",
        "update_value": "United",
    },
    {
        "doc_class": ParkingDocument,
        "create_class": ParkingCreate,
        "update_class": ParkingUpdate,
        "test_field": "lotName",
        "test_value": "Economy Lot",
        "update_value": "Premium Lot",
    },
    {
        "doc_class": CarRentalDocument,
        "create_class": CarRentalCreate,
        "update_class": CarRentalUpdate,
        "test_field": "company",
        "test_value": "Hertz",
        "update_value": "Avis",
    },
    {
        "doc_class": HotelDocument,
        "create_class": HotelCreate,
        "update_class": HotelUpdate,
        "test_field": "hotelName",
        "test_value": "Hilton",
        "update_value": "Marriott",
    },
    {
        "doc_class": SpotDocument,
        "create_class": SpotCreate,
        "update_class": SpotUpdate,
        "test_field": "spotName",
        "test_value": "Eiffel Tower",
        "update_value": "Louvre",
    },
]

@pytest.fixture
def mock_trip_repo():
    repo = MagicMock()
    # By default, trip ownership check passes
    trip = TripDocument(
        tripId="t1", userId="u1", createdAt=datetime.now(), updatedAt=datetime.now()
    )
    repo.get.return_value = trip
    return repo

@pytest.fixture
def mock_idemp_repo():
    repo = MagicMock()
    repo.check_and_set.return_value = True
    return repo

@pytest.fixture
def mock_repo():
    return MagicMock()

@pytest.mark.parametrize("config", CARD_CONFIGS)
def test_create_card(config, mock_trip_repo, mock_idemp_repo, mock_repo):
    mock_repo.create.side_effect = lambda t, c: c
    service = CardService(
        doc_class=config["doc_class"],
        repo=mock_repo,
        trip_repo=mock_trip_repo,
        idemp_repo=mock_idemp_repo
    )
    
    card_in = config["create_class"](**{config["test_field"]: config["test_value"]})
    card = service.create_card("u1", "t1", "op_1", card_in)
    
    assert card.userId == "u1"
    assert card.tripId == "t1"
    assert getattr(card, config["test_field"]) == config["test_value"]
    assert getattr(card, f"{config['test_field']}_meta").source.value == "USER"
    assert card.id is not None

@pytest.mark.parametrize("config", CARD_CONFIGS)
def test_get_card_success(config, mock_trip_repo, mock_idemp_repo, mock_repo):
    service = CardService(
        doc_class=config["doc_class"],
        repo=mock_repo,
        trip_repo=mock_trip_repo,
        idemp_repo=mock_idemp_repo
    )
    
    existing = config["doc_class"](
        id="c1", tripId="t1", userId="u1", createdAt=datetime.now(), updatedAt=datetime.now()
    )
    mock_repo.get.return_value = existing
    
    card = service.get_card("u1", "t1", "c1")
    assert card.id == "c1"

@pytest.mark.parametrize("config", CARD_CONFIGS)
def test_get_card_cross_user_404(config, mock_trip_repo, mock_idemp_repo, mock_repo):
    # Setup trip access to FAIL
    mock_trip_repo.get.return_value = TripDocument(
        tripId="t1", userId="u2", createdAt=datetime.now(), updatedAt=datetime.now()
    )
    
    service = CardService(
        doc_class=config["doc_class"],
        repo=mock_repo,
        trip_repo=mock_trip_repo,
        idemp_repo=mock_idemp_repo
    )
    
    with pytest.raises(NotFoundError):
        service.get_card("u1", "t1", "c1")

@pytest.mark.parametrize("config", CARD_CONFIGS)
def test_update_card(config, mock_trip_repo, mock_idemp_repo, mock_repo):
    service = CardService(
        doc_class=config["doc_class"],
        repo=mock_repo,
        trip_repo=mock_trip_repo,
        idemp_repo=mock_idemp_repo
    )
    
    existing = config["doc_class"](
        id="c1", tripId="t1", userId="u1", createdAt=datetime.now(), updatedAt=datetime.now()
    )
    setattr(existing, config["test_field"], config["test_value"])
    mock_repo.get.return_value = existing
    mock_repo.update.side_effect = lambda t, c: c
    
    card_in = config["update_class"](**{config["test_field"]: config["update_value"]})
    updated = service.update_card("u1", "t1", "c1", "op_1", card_in)
    
    assert getattr(updated, config["test_field"]) == config["update_value"]
    assert getattr(updated, f"{config['test_field']}_meta") is not None

@pytest.mark.parametrize("config", CARD_CONFIGS)
def test_delete_card(config, mock_trip_repo, mock_idemp_repo, mock_repo):
    service = CardService(
        doc_class=config["doc_class"],
        repo=mock_repo,
        trip_repo=mock_trip_repo,
        idemp_repo=mock_idemp_repo
    )
    
    existing = config["doc_class"](
        id="c1", tripId="t1", userId="u1", createdAt=datetime.now(), updatedAt=datetime.now()
    )
    mock_repo.get.return_value = existing
    
    def mock_soft_delete(t, c):
        c.isDeleted = True
        return c
    mock_repo.soft_delete.side_effect = mock_soft_delete
    
    deleted = service.delete_card("u1", "t1", "c1", "op_1")
    assert deleted.isDeleted is True
