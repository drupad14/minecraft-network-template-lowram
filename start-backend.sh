#!/usr/bin/env bash
# Copied into each backend folder as start.sh. Put paper.jar in that folder first.
# Minecraft 26.3 needs Java 25.
MEM=2G
java -Xms${MEM} -Xmx${MEM} -jar paper.jar nogui
