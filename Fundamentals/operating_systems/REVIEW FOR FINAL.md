
INTRODUCTION TO OPERATING SYSTEM
---


OS operating on signal from devices
- Trap: signal from software
- interrupt: signal from hardware

Interrupt and poling
- Interrupt cause context switch overhead
- interrupt and poling is both used: interrupt is used when the waiting is long, poling when the waiting is short
---
***Uni-programming***

- A section for OS
- you have 1 job: IO and CPU using, only one job at a time

***Multiprogramming***

- Also a section for OS
- The system is divided into IO bound and CPU bound. Can load multiple processes at once to increase CPU utilization. Each process compete for either IO and CPU

***Multitasking***

- Similar to multiprogramming, but increase responsiveness. Make sure user don't wait. Give away some CPU utilization in exchange for responsiveness. 
- Realized typically by Round-robin like algorithms, make sure user processes wont have to wait for too long
---
Disk scheduling: Elevator algorithm

\* in a context switch: IO is the most costly operation


OPERATING SYSTEM STRUCTURE
---


***System calls***


- Why user cannot use system calls directly
- system calls parameter passing: registers, memory, stack
- 


***Static linking vs Dynamic linking***


PROCESS
---

- PCB
- thread
- wait queue
- process scheduling
- context switch (context switch cost count for OS time, not process time)

***IPC***
- what are the IPC techniques: pros and cons
- types of links between processes communication
- process synchronization


THREAD
---


- multithreading vs multiprogramming
- exec() vs fork()


SCHEDULING
---


SJF and SRTF problems: Must predict cpu burst time. Starvation, prior to IO bound processes as they have short CPU burst time   

