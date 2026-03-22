VENV := .venv
PYTHON := $(VENV)/bin/python
PIP := $(VENV)/bin/pip
LOG_DIR := logs
LOG_FILE := $(LOG_DIR)/run_$(shell date +%Y%m%d_%H%M%S).log

.PHONY: all help lab1_venv lab1_install lab1_run lab1_clean lab2_install lab2_run lab2_free lab2_strict

all: help

help:
	@echo "Available commands:"
	@echo "  make lab1_run      - Install dependencies and run lab1/script.py"
	@echo "  make lab1_install  - Create venv and install lab1 dependencies"
	@echo "  make lab1_venv     - Create virtual environment"
	@echo "  make lab1_clean    - Remove logs and venv"
	@echo "  make lab2_run      - Run lab2/script.py (both modes)"
	@echo "  make lab2_free     - Run lab2/script.py without restrictions"
	@echo "  make lab2_strict   - Run lab2/script.py with restrictions"
	@echo "  make lab2_install  - Install lab2 dependencies"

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

lab2_install: $(VENV)
	$(PIP) install -r lab2/requirements.txt

lab2_run: lab2_install $(LOG_DIR)
	@echo "[INFO] Running lab2/script.py (both)" | tee -a $(LOG_FILE)
	$(PYTHON) lab2/script.py --mode both 2>&1 | tee -a $(LOG_FILE)

lab2_free: lab2_install $(LOG_DIR)
	@echo "[INFO] Running lab2/script.py (free)" | tee -a $(LOG_FILE)
	$(PYTHON) lab2/script.py --mode free 2>&1 | tee -a $(LOG_FILE)

lab2_strict: lab2_install $(LOG_DIR)
	@echo "[INFO] Running lab2/script.py (strict)" | tee -a $(LOG_FILE)
	$(PYTHON) lab2/script.py --mode strict 2>&1 | tee -a $(LOG_FILE)
