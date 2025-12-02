# CodeSmoker Test - Dockerfile Only

A simple project with only a Dockerfile for testing CodeSmoker's Docker-based builds.

## Overview

This project contains a simple Go application that is built entirely via Docker. There are no language-specific build files (like `go.mod`) - just the Dockerfile.

## Building

```bash
docker build -t codesmoker-test-dockerfile .
```

## Running

```bash
docker run -p 8080:8080 codesmoker-test-dockerfile
```

## Endpoints

| Method | Path | Description |
|--------|------|-------------|
| GET | `/` | Welcome message |
| GET | `/health` | Health check |
