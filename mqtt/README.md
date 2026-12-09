# NAME

mqtt - map arbitrary text commands into MQTT topics and values.

# USAGE

1. **mqtt** **-h**
2. **mqtt** [**-b** *broker*] [**-t** *topic*] [**-r** *regex*]

# DESCRIPTION

Usage (1) displays a help message and reports the value of any inbuilt
defaults.

Usage (2) starts a filter which accepts commands on standard input and
outputs an associated topic and message on standard output. In systems
where MQTT is used to mediate control mechanisms this can provide the
basis of a mechanism for building a control chain. 

echo "switch central heating on" \
| mqtt \
| xargs -n 2 \
| sh -c 'mosquitto_pub -h 192.168.1.1 -t ${0} -m ${1}'

The mapping between input commands and ouput topics is maintained in a
table which can be hard-coded in the script and extended, or built entirely,
through inspection of topics on the target broker using the selection
mechanism described below.

appropriate use of the
command options.

 list of unread messages from the
internally configured default modem or, with the **-m** option, from
*modem*. The **-e** option can be used to expunge read messages.

The **-d** option can be used to daemonise the listening process so
that the selected modem is polled every *interval* seconds. A
daemonised listener always expunges read messages.

Each line in any ouput message list has the form:

*message_id* *phone* *message*

Where *message_id* is the modem's internal message identifier; *phone*
is the telephone number of the message sender; and *message* is the
text of the message.

Usage (3) ('send' mode) attempts to send *message* to the the specified
*phone* number using the default modem or, with the **-m** option, from
*modem*.

# AUTHOR

Paul Reeve <*preeve_at_pdjr_dot_eu*>