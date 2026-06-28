# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

A zero-dependency Elixir library that maps a Zambian phone number (MSISDN) to its
mobile operator (`:airtel`, `:mtn`, `:zamtel`). All logic lives in the single module
`lib/zambia_mobile_networks.ex`; tests in `test/`.

## Commands

```bash
mix test                                   # run all tests (includes doctests)
mix test test/zambia_mobile_networks_test.exs:5  # single test by line
mix docs                                   # generate HTML docs (ex_doc)
mix format                                 # format code
```

## Architecture

Detection is data-driven: the `@prefixes` map is the single source of truth for
operator → prefix mappings. `detect/1` normalises a number (strip non-digits → strip
`260`/`0` country code → take first 2 digits) then looks the prefix up. Public
functions (`networks/0`, `prefixes/1`, `label/1`, `supports?/2`) all derive from that
map — add a network or prefix there and the rest follows.

The `@moduledoc` table and the doctests in `detect/1` are part of the test suite, so
keep them accurate when changing prefixes.
