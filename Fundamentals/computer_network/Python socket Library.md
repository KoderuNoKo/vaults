


The Python `socket` library provides low-level networking interfaces that allow communication between devices over a network. It's commonly used for creating client-server applications, sending and receiving data over the internet, or local networks. Here's an overview of the key components, objects, methods, constants, and default arguments of the `socket` library:

### 1. **Socket Objects**

A `socket` object is the main abstraction used to represent network connections. The basic syntax for creating a socket is:

```python
import socket
sock = socket.socket(family=AF_INET, type=SOCK_STREAM, proto=0)
```

- **`family`**: The address family, which determines the communication domain. Common values:
    - `AF_INET`: IPv4 (default)
    - `AF_INET6`: IPv6
    - `AF_UNIX`: Local communication (Unix)

- **`type`**: The socket type, which determines the communication semantics. Common values:
    - `SOCK_STREAM`: Provides TCP, a reliable connection-based service (default).
    - `SOCK_DGRAM`: Provides UDP, a connectionless datagram service.
    - `SOCK_RAW`: Allows raw network protocol access.

- **`proto`**: The protocol, typically 0, which allows the library to select the correct protocol based on the address family and socket type.


### 2. **Common Methods**

Here are some key methods associated with socket objects:

- **`bind(address, port)`**: Binds the socket to an address (host, port tuple). Used in server applications to specify the address that listens for incoming connections. `port=0` to bind to an available port.
    
- **`listen(backlog)`**: Enables the server to accept incoming connections. The `backlog` parameter specifies the number of unaccepted connections allowed before refusing new ones.
    
- **`accept()`**: Accepts a new incoming connection. It returns a new socket object and the address of the connected client.
    
- **`connect(address)`**: Initiates a connection to a remote server, given the address (host, port tuple).

- `getsockname()` retrieve the local **address** (IP address and port) that the socket is bound to. Return a tuple of form `(IP, port)` 
    
- **`send(data)`**: Sends data to the connected socket. Data may not be sent all in one call. Instead, it return the number of bytes sent. Typically uses with loop to send entire data.

```python
import socket

sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
sock.connect(('example.com', 80))

message = b'GET / HTTP/1.1\r\nHost: example.com\r\n\r\n'

bytes_sent = sock.send(message)
print(f"Sent {bytes_sent} bytes.")

sock.close()
```

- **`sendall(data)`**: Sends all the data, ensuring it’s fully sent by repeatedly call `send()` internally. Return `None` if send succeeds or `socket.error` exception if send fails.

- **`recv(bufsize)`**: Receives data from the connected socket. The `bufsize` argument determines the maximum amount of data to be received at once.
    
- **`close()`**: Closes the socket and releases the resources.
    
- **`setsockopt(level, optname, value)`**: Sets a socket option, allowing more advanced socket behavior (e.g., adjusting timeouts, reusability of addresses).
    
- **`getsockopt(level, optname)`**: Gets the value of a socket option.
    
- **`shutdown(how)`**: Disables sending, receiving, or both (`how` can be `SHUT_RD`, `SHUT_WR`, or `SHUT_RDWR`).
    

### 3. **Socket Constants**

Several constants help configure socket behavior:

- **Address Family (family)**:
	  
    - `AF_INET`: IPv4 addresses (default).
    - `AF_INET6`: IPv6 addresses.
    - `AF_UNIX`: Unix domain sockets.

- **Socket Types (type)**:
    
    - `SOCK_STREAM`: TCP (default).
    - `SOCK_DGRAM`: UDP.
    - `SOCK_RAW`: Direct IP packet manipulation.


- **Protocol Constants (proto)**:
    
    - `IPPROTO_TCP`: For TCP sockets.
    - `IPPROTO_UDP`: For UDP sockets.


- **Socket Options (used with `setsockopt` or `getsockopt`)**:
    
    - `SO_REUSEADDR`: Allows reuse of local addresses for binding.
    - `SO_BROADCAST`: Enables permission to send broadcast messages.
    - `SO_RCVBUF`: Socket receive buffer size.
    - `SO_SNDBUF`: Socket send buffer size.


### 4. **Blocking and Non-blocking Modes**

- **`setblocking(flag)`**: Sets the blocking or non-blocking mode of the socket. If `flag` is 0, the socket will be non-blocking, meaning it won’t wait for operations like `recv()` to complete.

### 5. **Timeouts**

- **`settimeout(value)`**: Sets a timeout for socket operations, where `value` is the number of seconds. If the operation takes longer than this, an exception is raised.
    
- **`gettimeout()`**: Returns the current timeout value.
    

### 6. **Exception Handling**

Common exceptions raised by the socket module include:

- **`socket.error`**: Base class for all socket-related errors.
- **`socket.timeout`**: Raised when a socket operation times out.
- **`socket.gaierror`**: Raised for address-related errors.

### 7. **High-Level Functions**

- **`gethostbyname(hostname)`**: Returns the IP address for a given hostname. 
```python 
socket.gethostbyname('www.google.com') # return '142.250.180.196'
```
    
- **`gethostname()`**: Returns the local hostname.
    
- **`getaddrinfo(host, port)`**: Provides a list of tuples with information that can be used to connect to a service running on the given host and port.

```python
import socket

host = 'www.google.com'
port = 80

address_info = socket.getaddrinfo(host, port)

for info in address_info:
    print(info)
```

will return 

```bash
(AddressFamily.AF_INET6, SocketKind.SOCK_STREAM, 6, '', ('2607:f8b0:4004:801::200e', 80, 0, 0))
(AddressFamily.AF_INET, SocketKind.SOCK_STREAM, 6, '', ('142.250.180.196', 80))
```
    
- `create_connection(address, timeout=None)`: High-level function that simplifies socket connection by returning a socket connected to the specified address.

```python 
import socket

server_address = ('www.google.com', 80)
timeout = 5 

sock = socket.create_connection(server_address, timeout)

print(f"Connected to {server_address}")

sock.close()
```

- `socketpair()` return 2 connected sockets. Can be used for communication between processes in the same machine???

```python
import socket

parent_sock, child_sock = socket.socketpair()

# Send a message from parent to child
parent_sock.send(b"Hello from parent")
message = child_sock.recv(1024)

print(f"Child received: {message.decode()}")

# Close the sockets
parent_sock.close()
child_sock.close()
```

- `getfqdn()` return the fully qualified domain name (FQDN) of the local machine. E.g. `my-computer.local` or `www.`

- `getprotobyname()` return the number associated with the protocol name, e.g. `'tcp'` will return `6`

- `getservbyname(service_name, protocol_name)` return the port number associated with the service name, e.g. HTTP over TCP return 80

- `getservbyport(port, protocol_name)` return the service name from its port number

### 8. **Defaults**

- **Default Address Family**: `AF_INET` (IPv4)
- **Default Socket Type**: `SOCK_STREAM` (TCP)
- **Default Protocol**: 0 (Automatic selection)

