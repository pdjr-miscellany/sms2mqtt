#!/bin/bash
broker=${1}
userid=${2}
passwd=${3}

sms -d 10 \
| cut -d ' ' -f 3- \
| mqtt \
| xargs -n 2 sh -c 'mosquitto_pub -h "${broker}" -u "${userid}" -P "${passwd}" -t "$0" -m "$1"'
