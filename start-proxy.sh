#!/usr/bin/env bash
# Copied to proxy/start.sh by setup.sh. Put velocity.jar in the proxy folder first.
MEM=1G
java -Xms${MEM} -Xmx${MEM} -jar velocity.jar
