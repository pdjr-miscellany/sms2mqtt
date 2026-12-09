sms -d 10 \
| cut -d ' ' -f 3- \
| mqtt \
| xargs -n 2 sh -c 'mosquitto_pub -h "192.168.1.2" -u "preeve" -P "samsam" -t "$0" -m "$1"'
