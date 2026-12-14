> Reference from the original starter. Run setup before the timer. **Use the two tasks in `../README.md` for submission.** Commands below may show the original lab walkthrough; do not run its baseline unless the new task requests it. Stop the current Compose lab with `docker compose down` before switching labs.

# API practice: stations

Needs Python 3.12 (the course pins 3.12; see `.python-version`). Everything runs on your laptop; no internet API or key is needed.

```bash
python3.12 -m venv .venv          # Windows: py -3.12 -m venv .venv
source .venv/bin/activate   # Windows: .venv\Scripts\activate
pip install -r requirements.txt
```

Terminal 1 (leave it running):

```bash
python api_server.py
```

Terminal 2 (activate .venv here too):

```bash
python fetch_status.py
```
