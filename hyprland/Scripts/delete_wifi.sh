#!/bin/bash

SSID="$1"

if [ -z "$SSID" ]; then
	echo "Usage: $0 <SSID>"
	exit 1
fi

echo "Deleting connection profisle for '$SSID'..."
nmcli connection delete id "$SSID"
