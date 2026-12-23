CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3924-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3924 demo
grafico:
	./bin/ara3924 grafico assets/grafico.svg
serve:
	./bin/ara3924 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3924 demo
	./bin/ara3924 grafico /tmp/ara3924-grafico.svg
	diff assets/grafico.svg /tmp/ara3924-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3924-bin
clean:
	rm -f bin/ara3924-bin
