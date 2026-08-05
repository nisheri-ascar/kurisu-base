#!/bin/bash

if [ ! -d /home/kurisu/.ssh ]; then
	~/extract-keys.sh
fi
gcloud cloud-shell ssh --ssh-flag="-t" --ssh-flag="-L 0.0.0.0:6969:0.0.0.0:6969" --command="/home/kertkert704/elitu.sh"
