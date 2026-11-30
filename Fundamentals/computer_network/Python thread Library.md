


The `threading` library in Python provides high-level support for working with threads. Threads allow you to run multiple tasks concurrently in the same process, enabling better utilization of multi-core processors. Below is a summary of important objects, methods, and constants in the `threading` library:

### 1. **Thread Class**

The `Thread` class represents a thread of execution. It has several important methods and attributes.

#### Methods:

- **`__init__(self, group=None, target=None, name=None, args=(), kwargs={}, *, daemon=None)`**
    
    - `group`: Reserved for future extension, should always be `None`.
    - `target`: The callable object (function or method) to be invoked by the thread.
    - `name`: A name for the thread. Useful for debugging.
    - `args`: A tuple of positional arguments to pass to the target.
    - `kwargs`: A dictionary of keyword arguments to pass to the target.
    - `daemon`: If `True`, the thread will be a daemon thread, meaning it will automatically shut down when the main program exits.
- **`start(self)`**  
    Starts the thread's activity by invoking the `run()` method. The thread will be alive after calling this method.
    
- **`run(self)`**  
    Defines the thread's behavior. If a `target` was provided to the `__init__`, this will call `target(*args, **kwargs)`.
    
- **`join(self, timeout=None)`**  
    Waits for the thread to finish.
    - `timeout`: Time in seconds to wait before giving up. If not specified, it waits indefinitely.

- **`is_alive(self)`**  
    Returns `True` if the thread is still running, otherwise `False`.
    
- **`setName(self, name)` / `getName(self)`**  
    Setter and getter for the thread name.
    
- **`setDaemon(self, daemon)` / `getDaemon(self)`**  
    Setter and getter for the thread's daemon status.
    

#### Attributes:

- **`name`**: The thread's name (can be customized).
- **`daemon`**: Boolean that determines if the thread is a daemon.
- **`ident`**: Thread identifier (a unique integer or `None` before the thread starts).
- **`native_id`**: The operating system identifier of the thread.

```python
import threading

# Define a function for the thread to execute, with arguments
def greet(name, greeting):
    print(f"{greeting}, {name}!")

# Initialize a thread with the target function and arguments
thread = threading.Thread(target=greet, args=("Alice", "Hello"))
# or # Initialize a thread with the target function and keyword arguments 
thread = threading.Thread(target=greet, kwargs={"name": "Bob", "greeting": "Good morning"})


# Or create a custom thread class
class MyThread(threading.Thread):
    def run(self):
        print("Hello from MyThread!")

# Initialize a thread without a target, but using custom run logic
my_thread = MyThread()

# Start the thread
my_thread.start()
# Wait for the thread to complete
my_thread.join()
```

### 2. **Lock Object**

Locks are used to prevent race conditions in multi-threaded programs. The `Lock` class provides methods to ensure only one thread can hold a lock at a time.

#### Methods:

- **`acquire(self, blocking=True, timeout=-1)`**
    
    - `blocking`: If `True`, it blocks until the lock is acquired. If `False`, it does not block.
    - `timeout`: Specifies a timeout period to wait for the lock to become available. Negative values mean it waits indefinitely.
- **`release(self)`**  
    Releases the lock. If another thread is blocked waiting for the lock, it will be allowed to proceed.
    
- **`locked(self)`**  
    Returns `True` if the lock is currently held by some thread, `False` otherwise.
    

### 3. **RLock Object (Reentrant Lock)**

Similar to `Lock`, but allows the same thread to acquire it multiple times without blocking itself. The lock must be released the same number of times it was acquired.

#### Methods:

- **`acquire(self, blocking=True, timeout=-1)`**  
    Similar to `Lock`'s `acquire`, but supports reentrancy.
    
- **`release(self)`**  
    Releases the lock. If the lock was acquired multiple times, it must be released an equal number of times.
    

### 4. **Semaphore Object**

Semaphores control access to a resource with a limited number of slots. When the count reaches zero, threads are blocked until a slot is released.

#### Methods:

- **`acquire(self, blocking=True, timeout=None)`**
    
    - `blocking`: If `True`, it blocks until the semaphore is acquired.
    - `timeout`: Time in seconds to wait before giving up.

- **`release(self, n=1)`**  
    Releases `n` slots in the semaphore, increasing the internal counter by `n` (default is `1`).
    

### 5. **Event Object**

An `Event` object is used for thread synchronization. Threads can wait for an event to be set, and once set, all waiting threads are awakened.

#### Methods:

- **`set(self)`**  
    Sets the event, causing all waiting threads to be awakened.
    
- **`clear(self)`**  
    Resets the event, causing threads to block if they wait for the event again.
    
- **`wait(self, timeout=None)`**
    
    - `timeout`: Time to wait for the event. If not set, the thread waits indefinitely.
- **`is_set(self)`**  
    Returns `True` if the event is set, otherwise `False`.
    

### 6. **Timer Object**

A `Timer` is a subclass of `Thread` that executes a function after a certain delay.

#### Methods:

- **`__init__(self, interval, function, args=None, kwargs=None)`**
    
    - `interval`: Time in seconds before the function is executed.
    - `function`: The function to be called.
    - `args`: Optional positional arguments for the function.
    - `kwargs`: Optional keyword arguments for the function.
- **`start(self)`**  
    Starts the timer.
    
- **`cancel(self)`**  
    Cancels the timer before it finishes.
    

### 7. **Condition Object**

A `Condition` object allows one or more threads to wait until they are notified by another thread.

#### Methods:

- **`acquire(self, *args)`**  
    Acquires the underlying lock (similar to `Lock`'s `acquire` method).
    
- **`release(self)`**  
    Releases the underlying lock.
    
- **`wait(self, timeout=None)`**
    
    - `timeout`: Time to wait before raising an error if the condition isn’t met.
- **`notify(self, n=1)`**
    
    - `n`: Number of threads to notify (default is 1).
- **`notify_all(self)`**  
    Wakes up all threads waiting for the condition.
    

### 8. **Constants**

- **`threading.TIMEOUT_MAX`**: Represents the maximum value that can be passed for a timeout in `Lock`, `RLock`, `Semaphore`, and `Condition` objects.