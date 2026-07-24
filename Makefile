# Image URL to use all building/pushing image targets
IMG                  ?= controller:latest
VERSION              ?= $(if $(findstring :,$(IMG)),$(lastword $(subst :, ,$(IMG))),latest)
CONTAINER_IMAGE_NAME ?= $(IMG)

export GOTOOLCHAIN ?= go1.25.0+auto

# Get the currently used golang install path (in GOPATH/bin, unless GOBIN is set)
ifeq (,$(shell go env GOBIN))
GOBIN=$(shell go env GOPATH)/bin
else
GOBIN=$(shell go env GOBIN)
endif

# CONTAINER_TOOL defines the container tool to be used for building images.
# Be aware that the target commands are only tested with Docker which is
# scaffolded by default. However, you might want to replace it to use other
# tools. (i.e. podman)
CONTAINER_TOOL ?= docker

# Setting SHELL to bash allows bash commands to be executed by recipes.
# Options are set to exit when a recipe line exits non-zero or a piped command fails.
SHELL = /usr/bin/env bash -o pipefail
.SHELLFLAGS = -ec

BRANCH    ?= $(shell git rev-parse --abbrev-ref HEAD)
BUILDDATE ?= $(shell date -Iseconds)
REVISION  ?= $(shell git rev-parse HEAD)

VERSION_LDFLAGS := \
  -X github.com/prometheus/common/version.Version=$(VERSION) \
  -X github.com/prometheus/common/version.Revision=$(REVISION) \
  -X github.com/prometheus/common/version.Branch=$(BRANCH) \
  -X github.com/prometheus/common/version.BuildDate=$(BUILDDATE)

.PHONY: print-version-ldflags
print-version-ldflags:
	@echo "$(VERSION_LDFLAGS)"
