#!/usr/bin/env bash
# Copied into each backend folder as start.sh. Put paper.jar in that folder first.
# Minecraft 26.3 needs Java 25.
XMS=256M
XMX=1G
exec java -Xms${XMS} -Xmx${XMX} -jar paper.jar nogui
