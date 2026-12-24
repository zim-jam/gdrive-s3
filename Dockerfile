FROM rclone/rclone:latest

ENV RCLONE_CONFIG="/config/rclone/rclone.conf" \
    RCLONE_CACHE_DIR="/tmp/rclone-cache" \
    RCLONE_VFS_CACHE_MODE="writes" \
    RCLONE_VFS_CACHE_MAX_SIZE="400M" \
    RCLONE_BUFFER_SIZE="16M" \
    RCLONE_DRIVE_CHUNK_SIZE="16M"

RUN mkdir -p /config/rclone /tmp/rclone-cache

EXPOSE 8080

ENTRYPOINT ["/bin/sh", "-c"]
CMD ["printf '%s\n' \"$RCLONE_CONFIG_DATA\" > \"$RCLONE_CONFIG\" && exec rclone serve s3 gdrive: --addr \"0.0.0.0:${PORT:-8080}\" --auth-key \"${S3_ACCESS_KEY},${S3_SECRET_KEY}\""]
