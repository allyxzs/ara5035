CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5035-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5035 demo
grafico:
	./bin/ara5035 grafico assets/grafico.svg
serve:
	./bin/ara5035 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5035 demo
	./bin/ara5035 grafico /tmp/ara5035-grafico.svg
	diff assets/grafico.svg /tmp/ara5035-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5035-bin
clean:
	rm -f bin/ara5035-bin
