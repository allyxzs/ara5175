CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5175-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5175 demo
grafico:
	./bin/ara5175 grafico assets/grafico.svg
serve:
	./bin/ara5175 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5175 demo
	./bin/ara5175 grafico /tmp/ara5175-grafico.svg
	diff assets/grafico.svg /tmp/ara5175-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5175-bin
clean:
	rm -f bin/ara5175-bin
