# DevOps Mini-Pipeline with Make & Docker

> **About**: This project was created as part of my learning journey into DevOps practices and tools. It allows me to practice automation, containerization, and continuous integration on a concrete codebase.

This demonstration project illustrates the use of **GNU Make** as a central orchestrator to automate an application's lifecycle (development, testing, linting, and containerization). 

The target application is a minimalist REST API developed in Python with **FastAPI**.

## Tech Stack

- **Language**: Python 3.11
- **Web Framework**: FastAPI
- **Quality & Testing**: Flake8, Pytest
- **Containerization**: Docker
- **Orchestration**: GNU Make

## Prerequisites

To run this project locally, you will need:
- `make` (Usually pre-installed on Linux/macOS)
- `docker`
- `python 3.11+` (for local development)

## How to use this project?

All the command complexity is hidden by the `Makefile`. Open your terminal and simply type `make` to discover the available commands:

```bash
make help
```

### Local CI Pipeline (Fail Fast)

To simulate a Continuous Integration pipeline (Formatting check -> Test execution -> Docker image build), use:

```bash
make ci
```
*If linting or testing fails, the Docker image creation is automatically aborted.*

### Quick Start

1. Install local dependencies (preferably in a virtual environment):
   `make install`
2. Build the image and run the container in the background:
   `make build` then `make run`
3. The API will be accessible at http://localhost:8000
4. To stop and clean the environment:
   `make stop`

## Modifiable Variables

The `Makefile` is flexible. You can override its default variables on the fly. For example, to run the API on port `9090` instead of `8000`:

```bash
make run PORT=9090
```