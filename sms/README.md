# NAME

sms - send and receive SMS messages using Huawei E3372 LTE modem

# USAGE

1. **sms** **-h**
2. **sms** [**-d** *interval*] [**-e**] [**-m** *modem*]
3. **sms** [**-m** *modem*] **phone** **message**

# DESCRIPTION

Usage (1) displays a help message and reports the value of any inbuilt
defaults.

Usage (2) ('read' mode) outputs a list of unread messages from the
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