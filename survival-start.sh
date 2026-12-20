#!/usr/bin/env bash
# Put paper.jar in this folder first. Minecraft 26.3 needs Java 25.
MEM=4G
java -Xms${MEM} -Xmx${MEM} -jar paper.jar nogui
