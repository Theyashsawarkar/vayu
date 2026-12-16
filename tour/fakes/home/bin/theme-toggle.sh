#!/bin/bash
. "$(dirname "$0")/_state"; [ "$(cat $ST/theme 2>/dev/null)" = prefer-light ] && echo prefer-dark > $ST/theme || echo prefer-light > $ST/theme
