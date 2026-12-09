#!/bin/bash
broker=${1}
userid=${2}
passwd=${3}

sms -d 10 \
| tr -d ' ' -f 3-a \
| mqtt \
| xargs -n 2 sh -c 'mosquitto_pub -h "${broker}" -u "${userid}" -P "${passwd}" -t "$0" -m "$1"'