#!/bin/bash

if [ ! -d /home/kurisu/.ssh ]; then
	~/extract-keys.sh
fi
gcloud cloud-shell ssh --ssh-flag="-t" --ssh-flag="-L 0.0.0.0:8080:0.0.0.0:8080" --command="/home/kertkert704/elitu.sh"
