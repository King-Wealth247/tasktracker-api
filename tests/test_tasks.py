import pytest

from app import create_app
from app.tasks import _tasks


@pytest.fixture()
def client():
    _tasks.clear()
    app = create_app({"TESTING": True})
    with app.test_client() as client:
        yield client
    _tasks.clear()


def test_delete_existing_task(client):
    created = client.post("/tasks", json={"title": "Delete me"})
    task_id = created.get_json()["id"]

    response = client.delete(f"/tasks/{task_id}")

    assert response.status_code == 204
    assert response.data == b""
    assert all(task["id"] != task_id for task in client.get("/tasks").get_json())


def test_delete_missing_task_returns_404(client):
    response = client.delete("/tasks/999999")
    assert response.status_code == 404


def test_delete_same_task_twice_returns_404(client):
    task_id = client.post(
        "/tasks", json={"title": "Delete me"}
    ).get_json()["id"]

    assert client.delete(f"/tasks/{task_id}").status_code == 204
    assert client.delete(f"/tasks/{task_id}").status_code == 404
