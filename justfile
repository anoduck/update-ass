# vim: set ft=just:
# -*- mode: just -*-
# ------------------------------
# Settings
# ------------------------------
set shell := ["bash", "-euo", "pipefail", "-c"]
set dotenv-load := true

# -------------------------
# Variables
# -------------------------
project_name := `basename $(pwd)`
export PATH := env("PATH")
HOME := env("HOME")

bin_dir := "{{HOME}}/bin"
bin_file := "{{bin_dir}}/update-ass.sh"

# -------------------------
# Defaults
# -------------------------
# List available recipes (this is the default when you just run `just`)
[group('meta')]
default:
    @just --list --unsorted

# Show help / list recipes with descriptions
[group('meta')]
help:
    @just --list --unsorted

# -------------------------
# Commands
# -------------------------

# Compare which file is newer and sync copies.
[group('dev')]
sync:
	@echo "Fix Me"
	test -e "{{bin_file}}" || echo "file does not exist" && exit 1
