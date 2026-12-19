SHELL := zsh

INDEX_URL := https://kapeli.com/feeds/zzz/user_contributed/build/index.json
INDEX     := index.json
FEED_LIST := feeds.txt
FEED_URL  := https://zealusercontributions.vercel.app/api/docsets/

help: ## show this message
	@cat $(MAKEFILE_LIST)                   \
		| grep -E '^[a-zA-Z_-]+:.*?## .*$$' \
		| awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-15s\033[0m %s\n", $$1, $$2}'

all: clean build ## clean & build

build: $(FEED_LIST) ## download XML feeds
	wget -nv -nd -nc --no-config --timeout 30 --base $(FEED_URL) -i $^

clean: ## remove downloaded files
	rm -rf $(INDEX) $(FEED_LIST) *.xml(N)

$(INDEX):
	curl -fsSL "$(INDEX_URL)" > $@

$(FEED_LIST): $(INDEX)
	jq -r '.docsets | keys | .[]' < $^ | xargs -I '{}' -n1 echo "{}.xml" > $@

.PHONY: build all clean help

