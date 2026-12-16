#!/bin/bash
. "$(dirname "$0")/_state"; cat "$ST/theme" 2>/dev/null || echo prefer-dark
