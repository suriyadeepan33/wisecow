
FROM debian:bookworm-slim

# Install application dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    fortune-mod fortunes-min\
    cowsay \
    netcat-openbsd \
    && rm -rf /var/lib/apt/lists/*

# Add games directory to PATH
ENV PATH="/usr/games:${PATH}"

# Set working directory
WORKDIR /app

# Copy application source
COPY wisecow.sh .

# Create a non-root application user
RUN chmod +x wisecow.sh && \
    useradd --system --create-home --shell /usr/sbin/nologin appuser && \
    chown -R appuser:appuser /app

USER appuser

# Application port
EXPOSE 4499

# Start Wisecow
CMD ["./wisecow.sh"]
