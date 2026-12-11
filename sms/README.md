# NAME

**sms** - send and receive SMS messages using Huawei E3372 LTE modem.

# USAGE

1. **sms** **--help**
2. **sms** [**--keep**] [**--modem** *modem*] **phone** **message**

# DESCRIPTION

Usage (1) displays a help message and reports the value of any inbuilt
program defaults.

Usage (2) interacts with the internally configured modem (if one has
been specified) or with *modem* if the **-modem** option is used.

If **phone** and **message** are supplied then an attempt is made to
send **message** to **phone**.

If neither **phone** nor **message** are supplied, then an attempt is
made to retrieve unread messages from the selected modem and to list
them on standard output.

Each line in any ouput message list has the form:

    *message_id* *phone* *message*

Where *message_id* is the modem's internal message identifier, *phone*
is the telephone number of the message sender, and *message* is the
text of the message.

Normally, messages are discarded after processing; i.e. read messages
are deleted from the modem's 'Inbox' and sent messages are deleted
from the modem's 'Sent items' folder. This behaviour can be inhibited
using the **--keep** option.

# AUTHOR

Paul Reeve <*preeve_at_pdjr_dot_eu*>