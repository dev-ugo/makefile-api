APP_NAME ?= demo-api
TAG ?= latest
PORT ?= 8000

IMAGE := $(APP_NAME):$(TAG)

.PHONY: help install lint test build run stop ci

.DEFAULT_GOAL := help


help: ## Show commands available
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-15s\033[0m %s\n", $$1, $$2}'

install:
	pip install -r requirements.txt

lint: ## Verify code quality with flake8
	flake8 main.py test_main.py

test: ## Verify unit tests
	pytest -v

build:
	docker build -t $(IMAGE) .

run: 
	docker run -d -p $(PORT):8000 --name $(APP_NAME) $(IMAGE)
	@echo "API available on http://localhost:$(PORT)"

stop:
	docker rm -f $(APP_NAME) || true

ci: lint test build ## Simulate a CI pipeline (Lint -> Test -> Build)
	@echo "Pipeline CI completed successfully !"