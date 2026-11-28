# rtsp2yt: an RTSP camera to YouTube Live, kept up with the camera's last frame while the camera is down.
# Alpine's ffmpeg (with OpenSSL and x264), tini to reap ffmpeg's leftovers, and one shell script. See README.md.
FROM alpine:3.24
# Upgrade first: the base image can lag behind Alpine's repo.
RUN apk upgrade --no-cache && apk add --no-cache ffmpeg tini \
 && adduser -D -H -u 1000 -s /sbin/nologin rtsp2yt \
 && install -d -o rtsp2yt -g rtsp2yt /state
COPY rtsp2yt /usr/local/bin/rtsp2yt
USER rtsp2yt
ENTRYPOINT ["/sbin/tini", "--", "/usr/local/bin/rtsp2yt"]
