.PHONY: build pack docs-config
build:
	mkdir -p bin
	go build -trimpath -o bin/notifications-worker ./cmd/notifications-worker

pack:
	bash scripts/pack.sh dist

docs-config:
	python3 scripts/gen-readme-config.py .
