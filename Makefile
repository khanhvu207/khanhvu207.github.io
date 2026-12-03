.PHONY: help install serve drafts build clean

HOST ?= 127.0.0.1
PORT ?= 4000

help:
	@echo "make install  - install Ruby gems (bundle install)"
	@echo "make serve    - run the site locally with live reload at http://$(HOST):$(PORT)"
	@echo "make drafts   - same as serve, but also render _drafts and future-dated posts"
	@echo "make build    - build the site into _site/"
	@echo "make clean    - remove generated files"

install:
	bundle install

serve:
	bundle exec jekyll serve --livereload --host $(HOST) --port $(PORT)

drafts:
	bundle exec jekyll serve --livereload --drafts --future --host $(HOST) --port $(PORT)

build:
	bundle exec jekyll build

clean:
	bundle exec jekyll clean
