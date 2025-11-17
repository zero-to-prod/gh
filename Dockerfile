FROM alpine/curl:8.11.1 AS builder

WORKDIR /builder

# Download and extract based on archive type
# ARCHIVE_TYPE: tar.gz
# EXTRACT_PATH: gh_2.62.0_linux_amd64/bin/gh

RUN if [ "tar.gz" = "binary" ]; then \
        curl -LO "https://github.com/cli/cli/releases/download/v2.62.0/gh_2.62.0_linux_amd64.tar.gz" && \
        mv $(basename "https://github.com/cli/cli/releases/download/v2.62.0/gh_2.62.0_linux_amd64.tar.gz") gh && \
        chmod +x ./gh; \
    elif [ "tar.gz" = "tar.gz" ]; then \
        curl -LO "https://github.com/cli/cli/releases/download/v2.62.0/gh_2.62.0_linux_amd64.tar.gz" && \
        tar -xzf *.tar.gz && \
        if [ -n "gh_2.62.0_linux_amd64/bin/gh" ]; then \
            chmod +x ./gh_2.62.0_linux_amd64/bin/gh && \
            mv ./gh_2.62.0_linux_amd64/bin/gh ./gh; \
        else \
            chmod +x ./gh; \
        fi; \
    elif [ "tar.gz" = "zip" ]; then \
        apk add --no-cache unzip && \
        curl -LO "https://github.com/cli/cli/releases/download/v2.62.0/gh_2.62.0_linux_amd64.tar.gz" && \
        unzip -q *.zip && \
        if [ -n "gh_2.62.0_linux_amd64/bin/gh" ]; then \
            chmod +x ./gh_2.62.0_linux_amd64/bin/gh && \
            mv ./gh_2.62.0_linux_amd64/bin/gh ./gh; \
        else \
            chmod +x ./gh; \
        fi; \
    fi

FROM alpine:3.21

# Install git for CLI tools that require repository context
RUN apk add --no-cache git

WORKDIR /app

LABEL org.opencontainers.image.title="GH - GitHub CLI"
LABEL org.opencontainers.image.description="Work seamlessly with GitHub from the command line"
LABEL org.opencontainers.image.url="https://github.com/zero-to-prod/gh"
LABEL org.opencontainers.image.documentation="https://cli.github.com/manual/"
LABEL org.opencontainers.image.source="https://github.com/zero-to-prod/gh"
LABEL org.opencontainers.image.vendor="zero-to-prod"
LABEL org.opencontainers.image.licenses="MIT"
LABEL usage="docker run --rm -v ~/.config/gh:/root/.config/gh -v \$(pwd):/workspace -w /workspace zero-to-prod/gh [COMMAND] [OPTIONS]"

COPY --from=builder /builder/gh /usr/local/bin/gh

ENTRYPOINT ["gh"]
CMD ["--help"]
