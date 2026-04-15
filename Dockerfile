FROM node:24-slim

# -----------------------------
# Install Japanese UTF-8 locale
# -----------------------------
RUN apt-get update \
 && apt-get install -y --no-install-recommends locales \
 && sed -i 's/^# *ja_JP.UTF-8 UTF-8/ja_JP.UTF-8 UTF-8/' /etc/locale.gen \
 && locale-gen \
 && rm -rf /var/lib/apt/lists/*

ENV LANG=ja_JP.UTF-8
ENV LC_ALL=ja_JP.UTF-8

# -----------------------------
# Install ReDoc CLI globally
# -----------------------------
RUN npm install -g redoc-cli

# Default working directory
WORKDIR /work

# Default command: run all YAML -> HTML generation script in /work
CMD ["sh", "/work/generate-all.sh"]
