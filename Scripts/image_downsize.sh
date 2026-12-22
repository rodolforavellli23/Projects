#!/usr/bin/bash

# Script to downsize an image using ImageMagick

# Variables

## Pad

PAD=$(printf "%4c" ' ')

## Messages

MESSAGE_1="" ### Invalid Path Warning 
MESSAGE_1+="\n${PAD}Provide a valid file path\n"

MESSAGE_2="" ### Invalid Operation Warning
MESSAGE_2+="\n${PAD}Invalid Operation\n"

MESSAGE_3="" ### Created Output Directory Warning
MESSAGE_3+="\n${PAD}Created Output Directory\n"

MESSAGE_4="" ### Usage of this script
MESSAGE_4+="\n${PAD}Usage of this script: <this_script> <valid_file_path> <operation>\n"
MESSAGE_4+="\n${PAD}You must also be at the directory where the file is located."
MESSAGE_4+="\n${PAD}Do not use any special or escape characters."
MESSAGE_4+="\n${PAD}This script depends on having both ImageMagick AND the XDG portals on your machine."
MESSAGE_4+="\n${PAD}Please choose an operation from 1 to 4:"
MESSAGE_4+="\n${PAD}${PAD}* Option 1, JPG Downsizing"
MESSAGE_4+="\n${PAD}${PAD}* Option 2, PNG Downsizing"
MESSAGE_4+="\n${PAD}${PAD}* Option 3, WebP Downsizing"
MESSAGE_4+="\n${PAD}${PAD}* Option 4, Large JPG Downsizing (OBS: Only works with jpg as input)"
MESSAGE_4+="\n"

## Input

SOURCE_FILE="$1"
CHOICE="$2"
EXT=""
OUTPUT_FILE=$(echo ${SOURCE_FILE} | cut -d"." -f1)
STATUS=0

## Output directory
OUTPUT_DIR="$(xdg-user-dir PICTURES)/downsized"

### Check if the correct OUTPUT_DIR exists, otherwise create it
if [ ! -d "${OUTPUT_DIR}" ]; then
    mkdir -p "${OUTPUT_DIR}"
    echo -e "${MESSAGE_3}${MESSAGE_4}"
    STATUS=1
fi

### Check if a valid file path has been provided
if [ ! -f "$SOURCE_FILE" ]; then
	echo -e "${MESSAGE_1}${MESSAGE_4}"
	STATUS=1
fi

# Downsizing image file
if [ "$STATUS" -eq 0 ]; then
	case $CHOICE in
		1) ## JPG Downsizing
			EXT=".jpg"
			convert "$SOURCE_FILE" -strip -sampling-factor 4:2:0 -quality 85 -interlace Plane "${OUTPUT_DIR}/${OUTPUT_FILE}_OUTPUT${EXT}"
			;;
		2) ## PNG Downsizing
			EXT=".png"
			convert "$SOURCE_FILE" -strip -colors 256 PNG8:"${OUTPUT_DIR}/${OUTPUT_FILE}_OUTPUT${EXT}"
			;;
		3) ## WebP Downsizing
			EXT=".webp"
			convert "$SOURCE_FILE" -strip -quality 80 "${OUTPUT_DIR}/${OUTPUT_FILE}_OUTPUT${EXT}"
			;;
		4) ## Large JPG Downsizing
			EXT=".jpg"
			convert "$SOURCE_FILE" -resize 1920x1080\> -strip -quality 85 "${OUTPUT_DIR}/${OUTPUT_FILE}_OUTPUT${EXT}"
			;;
		*) ## Default
			echo -e "${MESSAGE_2}${MESSAGE_4}"
			STATUS=1
			;;
	esac
fi

# End of Program
if [ "$STATUS" -eq 0 ]; then
    echo -e "\n${PAD}✓ Downsizing complete!\n"
else
    echo -e "\n${PAD}✗ Downsizing failed!\n"
    exit 1
fi

