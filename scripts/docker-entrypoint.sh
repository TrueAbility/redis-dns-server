#!/bin/sh

# ARE WE LINKED TO A DOCKER CONTAINER?
if [ ! -z $DB_PORT_6379_TCP_ADDR ]; then
    REDIS_HOST=$DB_PORT_6379_TCP_ADDR
    REDIS_PORT=$DB_PORT_6379_TCP_PORT
fi

[ -z $REDIS_HOST ] && echo "REDIS_HOST Not Set" && exit 1
[ -z $REDIS_PORT ] && REDIS_PORT="6379"
[ -z $REDIS_DB ] && REDIS_DB="0"
[ -z $HOSTNAME ] && echo "HOSTNAME Not Set" && exit 1

if [ ! -z $REDIS_USERNAME ]; then
    USER_PASS="${REDIS_USERNAME}:${REDIS_PASSWORD}@"
else
    USER_PASS=""
fi

# Pass the URL (it contains the password) through the environment, not as a
# command-line argument, so it does not show up in ps or /proc/<pid>/cmdline.
REDIS_SERVER_URL="redis://${USER_PASS}${REDIS_HOST}:${REDIS_PORT}/${REDIS_DB}"
export REDIS_SERVER_URL
unset USER_PASS REDIS_PASSWORD

/redis-dns-server \
    --hostname=${HOSTNAME}
