`ps auxf | grep hello`: the `aufx` inputs for the `ps` command are
- `a`: show process for all users.
- `u`: display process user, owner.
- `x`: includes processes that do not have a controlling terminal, e.g. daemons and services.
- `f`: enable forest display, shows parent child relationship between processes, essentially showing a tree-like structure of processes and their children.

`int msgctl(int msgid , int cmd, struct msqid_ds ∗buf)`: perform various control operations on a message queue
- `msgid`: recognizes the message queue. i.e. the message queue identifier. The identifier value is received upon the success call of `msgget()`
- `cmd`: the command to perform required control operations on the message queue

	- `IPC_STAT`: copy information from the kernel data structure associated with `msgid` into `msqid_ds` structure pointed to by the `buf`.  Retrieve current status and permission of the message queue

	- `IPC_SET`: update the message queue status and permission using information provided in the `struct msqid_ds ∗buf`,  updating is limited to just some certain fields (e.g. `msg_qbytes` - maximum size of queue in bytes, ownership, permission bits)

	- `IPC_RMID`: marks the message queue for deletion, the queue will be deleted as the last process detached from it. This command ignore the `buf` argument

	- `IPC_INFO` (System V specific): Provide general information about the message queue system. E.g. maximum number of message queues, maximum number of messages, maximum message size, etc... Output written to `buf`

	- `MSG_INFO` (System V specific): return information specific to the message queue usage of the calling process. E.g. number of message queues the process is using, total number of messages, their sizes, etc...

	- `MSG_STAT` and `MSG_STAT_ANY` (some system): 
		- similar to `IPC_STAT` but are used to obtain information about a message queue by specifying its ID in the kernel internal array of message queues rather than its message queue identifier. 
		- `MSG_STAT_ANY` is similar but can retrieve information about any queue, not subject to the usual permission checks 



![[Pasted image 20240415193452.png]]