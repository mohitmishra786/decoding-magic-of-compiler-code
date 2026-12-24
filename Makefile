# make ch04               build and test the examples of chapter 4
# make exercise CH=04 N=2 test your answer to exercise 2 of chapter 4
# make exercises-ch04     check that starters fail and solutions pass
# make test               all examples and exercises
# make shell              a shell with the pinned compilers, in Docker
# make listings           regenerate assembly and output, inside that shell
# make check-listings     compare them with the files, inside that shell
PY ?= python3
CHAPTERS := $(sort $(patsubst code/ch%,%,$(wildcard code/ch[0-9][0-9])))

.PHONY: test check index shell listings check-listings exercise \
        $(CHAPTERS:%=ch%) $(CHAPTERS:%=exercises-ch%)

test: check $(CHAPTERS:%=ch%) $(CHAPTERS:%=exercises-ch%)

$(CHAPTERS:%=ch%): ch%:
	$(PY) tools/run_tests.py $*

$(CHAPTERS:%=exercises-ch%): exercises-ch%:
	$(PY) tools/run_tests.py $* --exercises

exercise:
	@test -n "$(CH)" -a -n "$(N)" || { echo "usage: make exercise CH=04 N=2"; exit 2; }
	@$(PY) tools/run_tests.py $(CH) --exercise $(N)

shell:
	docker build -t dmc-compilers -f tools/docker/compilers.Dockerfile tools/docker
	docker run --rm -it -v "$(CURDIR)":/book dmc-compilers bash

listings:
	$(PY) tools/gen_asm.py
	$(PY) tools/capture.py

check-listings:
	$(PY) tools/gen_asm.py --check
	$(PY) tools/capture.py --check

index:
	$(PY) tools/gen_index.py

check:
	$(PY) tools/gen_index.py --check
