

---
	***Scheduler***


**The description of MLQ policy**: the traversed step of Ready queue list is a fixed formulated number based on the priority, i.e. slot= (MAX PRIO- prio), each queue have only fixed slot to use the CPU and when it is used up, the system must change the resource to the other process in the next queue and left the remaining work for future slot even though it needs a completed round of ready queue.

- Traversed step: the process of traversing through the ready queues based on their priority level. In MLQ, each queues is assigned a priority level and the CPU serves these queue based on their priorities


---
	***Memory Management***


Memory Area

- **Memory Area** refers to a continuous range of virtual memory addresses assigned to a process. Each memory area can act as a code, stack, or heap segment within a process’s virtual address space.

- **Management**: the OS manage these areas, ensuring isolation between these virtual address space

- **Allocation**: Physical memory is allocated only within the usable area of a memory area, up to the `sbrk` limit. Unused portions are tracked for efficient memory usage 

