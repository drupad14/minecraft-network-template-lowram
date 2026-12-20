#!/usr/bin/env bash
# Copied to proxy/start.sh by setup.sh. Put velocity.jar in the proxy folder first.
XMS=128M
XMX=384M
exec java -Xms${XMS} -Xmx${XMX} -jar velocity.jar
