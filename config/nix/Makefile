FLAKE := path:.

.PHONY: all check build switch update fmt clean

all: check switch

check:
	@nix flake check --no-build --impure "$(FLAKE)"

build:
	  @nix build "$(FLAKE)#darwinConfigurations.default.system" --impure --no-link --print-out-paths

switch:
	@if [ "$$(uname)" = Darwin ]; then \
		 sudo darwin-rebuild switch --flake "$(FLAKE)#default" --impure; \
	else \
		 home-manager switch --flake "$(FLAKE)#default" --impure; \
	fi
	@rm -rf result

update:
	@nix flake update

fmt:
	@nix run nixpkgs#nixfmt -- $$(find . -name '*.nix' -not -path './result/*')

clean:
	@rm -rf result
