# Check if the user provided a directory argument
if [ -z "$1" ]; then
  echo "Usage: log-archive <log-directory>"
  exit 1
fi

# Variables
LOG_DIR=$1
ARCHIVE_DIR="$HOME/log_archives"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
ARCHIVE_NAME="logs_archive_${TIMESTAMP}.tar.gz"
LOG_FILE="$ARCHIVE_DIR/archive_history.log"

# Check if the directory exists
if [ ! -d "$LOG_DIR" ]; then
  echo "Error: Directory '$LOG_DIR' not found."
  exit 1
fi

# Create archive directory if not exists
mkdir -p "$ARCHIVE_DIR"

# Create tar.gz archive
tar -czf "$ARCHIVE_DIR/$ARCHIVE_NAME" -C "$LOG_DIR" .

# Log the archive operation
echo "$(date +"%Y-%m-%d %H:%M:%S") : Archived $LOG_DIR -> $ARCHIVE_DIR/$ARCHIVE_NAME" >> "$LOG_FILE"

echo "✅ Logs archived successfully!"
echo "Archive stored at: $ARCHIVE_DIR/$ARCHIVE_NAME"
echo "Log entry recorded in: $LOG_FILE"
