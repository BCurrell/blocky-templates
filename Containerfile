# Pull in the blocky container just so we can copy out the binary
FROM "docker.io/spx01/blocky:latest" AS blocky_build

# Use Alpine so we have a distro but still keep the size small
FROM "docker.io/library/alpine:3"

# Install gettext (for envsubst) and run-parts
RUN apk add --no-cache gettext run-parts

# Copy the entrypoint directory, make it (and the contents) executable
COPY --chmod=0755 ./rootfs/entrypoint.d /entrypoint.d
# Copy the main entrypoint script, make it executable
COPY --chmod=0755 ./rootfs/entrypoint.sh /entrypoint.sh
# Copy the /app directory from the blocky container, make sure it is executable
COPY --chmod=0755 --from=blocky_build /app /app

# Switch to an unprivileged user
USER 1000:1000

# Execute everything from the entrypoint directory
# TODO: Maybe a better location for this, possibly /config or /app?
WORKDIR /entrypoint.d

# Run the main entrypoint script
ENTRYPOINT ["/entrypoint.sh"]
