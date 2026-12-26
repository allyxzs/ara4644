CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4644-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4644 demo
grafico:
	./bin/ara4644 grafico assets/grafico.svg
serve:
	./bin/ara4644 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4644 demo
	./bin/ara4644 grafico /tmp/ara4644-grafico.svg
	diff assets/grafico.svg /tmp/ara4644-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4644-bin
clean:
	rm -f bin/ara4644-bin
