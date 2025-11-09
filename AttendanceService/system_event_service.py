import requests
import time
import platform
import socket
import uuid
import sys
import logging
import os
import json

CONFIG_DIR = os.path.join(os.getenv("ProgramData", "C:\\ProgramData"), "SystemEventService")
CONFIG_FILE = os.path.join(CONFIG_DIR, "config.json")
LOG_FILE = os.path.join(CONFIG_DIR, "service.log")
WEBHOOK_URL = "https://example.com/api/system-event"  # <-- your endpoint

os.makedirs(CONFIG_DIR, exist_ok=True)
logging.basicConfig(filename=LOG_FILE, level=logging.INFO, format="%(asctime)s %(message)s")

def load_config():
    if os.path.exists(CONFIG_FILE):
        try:
            with open(CONFIG_FILE, "r", encoding="utf-8") as f:
                return json.load(f)
        except:
            pass
    return {}

def send_event(event_type):
    cfg = load_config()
    national_code = cfg.get("nationalCode", "unknown")

    data = {
        "event": event_type,
        "timestamp": int(time.time()),
        "host": socket.gethostname(),
        "uuid": str(uuid.getnode()),
        "os": platform.platform(),
        "nationalCode": national_code
    }

    try:
        res = requests.post(WEBHOOK_URL, json=data, timeout=5)
        logging.info(f"Sent {event_type} with nationalCode={national_code}, status={res.status_code}")
    except Exception as e:
        logging.error(f"Failed {event_type}: {e}")

if __name__ == "__main__":
    if len(sys.argv) > 1 and sys.argv[1] == "shutdown":
        send_event("shutdown")
    else:
        send_event("startup")
