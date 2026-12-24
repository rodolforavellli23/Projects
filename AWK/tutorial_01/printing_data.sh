#!/usr/bin/bash

# Learning how to use awk from an old book

awk '$3 > 0 { print $1, $2 * $3 }' emp.data
