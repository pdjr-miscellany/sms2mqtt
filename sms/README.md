# NAME

**sms** - send and receive SMS messages using Huawei E3372 LTE modem.

# USAGE

1. **sms** **-h**
2. **sms** [**-e**] [**-m** *modem*] **phone** **message**

# DESCRIPTION

Usage (1) displays a help message and reports the value of any inbuilt
program defaults.

Usage (2) interacts with the internally configured modem (if one has
been specified) or with *modem* if the **-m** option is used.

If **phone** and **message** are supplied then an attempt is made to
send **message** to **phone**. If the attempt fails than a diagnostic
message is written to stderr.

If neither **phone** nor **message** are supplied, then an attempt is
made to retrieve unread messages from the selected modem and to list
them on standard output. If the modem connection attempt fails than a
diagnostic message is written to stderr.

Each line in any ouput message list has the form:

*message_id* *phone* *message*

Where *message_id* is the modem's internal message identifier, *phone*
is the telephone number of the message sender, and *message* is the
text of the message.

The **-e** option can be used to expunge read messages.

# AUTHOR

Paul Reeve <*preeve_at_pdjr_dot_eu*>