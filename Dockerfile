# Every tool the backup CronJob and its helper pods run, in one LaraKube-pinned image:
#   kubectl  - stream database dumps and volume archives out of the apps' own pods
#   openssl  - encrypt each item before it leaves the cluster
#   aws-cli  - upload to the S3-compatible destination
#   sqlite3  - SQLite's online backup, for a consistent copy of a live database
#   GNU tar  - --transform, to put those copies back under their original names
# kubectl supports servers one minor version either side: bump it with the clusters.
FROM alpine:3.25.1

LABEL org.opencontainers.image.source="https://github.com/luchavez-technologies/larakube-backup-tools" \
      org.opencontainers.image.description="Tools LaraKube's backups run inside a cluster: kubectl, openssl, aws-cli, sqlite3, GNU tar" \
      org.opencontainers.image.licenses="MIT"

RUN apk add --no-cache \
        bash \
        'kubectl~1.37' \
        'openssl~3.5' \
        'aws-cli~2' \
        'sqlite~3.54' \
        tar \
        gzip

ENTRYPOINT []
CMD ["sleep", "3600"]
