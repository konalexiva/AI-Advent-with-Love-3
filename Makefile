VENV := .venv
PYTHON := $(VENV)/bin/python
PIP := $(VENV)/bin/pip
LOG_DIR := logs
LOG_FILE := $(LOG_DIR)/run_$(shell date +%Y%m%d_%H%M%S).log

.PHONY: all help lab1_venv lab1_install lab1_run lab1_clean

all: help

help:
	@echo "Available commands:"
	@echo "  make lab1_run      - Install dependencies and run lab1/script.py"
	@echo "  make lab1_install  - Create venv and install lab1 dependencies"
	@echo "  make lab1_venv     - Create virtual environment"
	@echo "  make lab1_clean    - Remove logs and venv"

$(VENV):
	python3 -m venv $(VENV)

lab1_venv: $(VENV)

$(LOG_DIR):
	mkdir -p $(LOG_DIR)

lab1_install: $(VENV)
	$(PIP) install -r lab1/requirements.txt

lab1_run: lab1_install $(LOG_DIR)
	@echo "[INFO] Running lab1/script.py" | tee -a $(LOG_FILE)
	$(PYTHON) lab1/script.py 2>&1 | tee -a $(LOG_FILE)

lab1_clean:
	rm -rf $(LOG_DIR) $(VENV)
