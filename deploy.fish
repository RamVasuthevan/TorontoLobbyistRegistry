#!/usr/bin/fish

set -x SERVER_IP 147.182.141.143
pipenv install
pipenv run python main.py
rsync -avz --delete ./ root@$SERVER_IP:/root/TorontoLobbyistRegistry
ssh root@$SERVER_IP "systemctl restart TorontoLobbyistRegistry"
