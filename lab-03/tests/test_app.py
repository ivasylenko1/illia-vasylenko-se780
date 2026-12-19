import app

client = app.app.test_client()


def test_health():
    response = client.get("/health")
    assert response.status_code == 200
    assert response.text == "ok\n"


def test_ready(monkeypatch, tmp_path):
    monkeypatch.setattr(app, "COUNTER_FILE", tmp_path / "visits.txt")
    response = client.get("/ready")
    assert response.status_code == 200
    assert response.json["ready"] is True


def test_visits_counts_up(monkeypatch, tmp_path):
    monkeypatch.setattr(app, "COUNTER_FILE", tmp_path / "visits.txt")
    assert client.get("/visits").json["visits"] == 1
    assert client.get("/visits").json["visits"] == 2


def test_visits_without_database(monkeypatch):
    monkeypatch.setattr(app, "DATABASE_URL", "postgresql://shop@127.0.0.1:1/shop")
    assert client.get("/visits").status_code == 503
