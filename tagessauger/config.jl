# === Configuration Variables ===

# Rclone
const RCLONE_REMOTE = "gdrive:TagesschauData"

# Email Settings
const EMAIL_RECIPIENTS = [
    "myemailaddress@gmail.com"
]

# Fetch Settings
const FETCH_INTERVAL = 300  # seconds between fetches

# Upload Settings
const UPLOAD_INTERVAL = 300  # seconds between upload checks


# === DO NOT EDIT ===

# API to download JSON data from
const WEB_API_JSON = "https://www.tagesschau.de/api2u/homepage/"

# fetch directory in container
const DATA_DIR = "/app/data"

