

### Key Functions and Classes in the `mmap` Module

1. **mmap.mmap** This is the main class of the `mmap` module, which creates a memory-mapped object. It maps the contents of a file into memory, providing array-like access.

#### `mmap.mmap` Constructor:

```python
mmap.mmap(fileno, length, access=mmap.ACCESS_DEFAULT, offset=0)
```

- **`fileno`**: The file descriptor (an integer) obtained from the `open()` function.
- **`length`**: The number of bytes to map into memory. If set to 0, the entire file is mapped.
- **`access`**: The access mode of the mapping. It can be one of:
    - `mmap.ACCESS_READ`: Read-only access.
    - `mmap.ACCESS_WRITE`: Write access (modifies the underlying file).
    - `mmap.ACCESS_COPY`: Private copy-on-write access (changes are not reflected in the original file).
- **`offset`**: The starting point in the file to begin mapping. It defaults to 0.

#### Example:

```python
import mmap

# open a file
with open('example.txt', 'r+b') as f:
	# create a memory-mapped object for the file
	mm = mmap.mmap(f.fileno(), 0)

	# access the file's content as a byte array
	print(mm[:10])
	mm.close()
```

### 2. **Methods of `mmap.mmap` Object**

- **`close()`**: Closes the memory-mapped object.
    
- **`find(sub, start=0)`**: Searches for a byte string `sub` starting from `start`. Returns the index of the first occurrence or `-1` if not found.
    
- **`flush(offset=0, size=len(mm))`**: Writes changes made in memory to the underlying file.
    
- **`read(n)`**: Reads `n` bytes from the memory-mapped file.
    
- **`resize(new_size)`**: Resizes the memory-mapped file to the new size.
    
- **`seek(offset, whence=0)`**: Moves the file pointer to a specific position.
	- `whence=0` start of file
	- `whence=1` current pos
	- `whence=2` end of file
    
- **`tell()`**: Returns the current position of the file pointer.
    
- **`write(bytes)`**: Writes bytes to the memory-mapped file. The number of bytes written must match the number of bytes provided.
    
- **`__getitem__(index)` / `__setitem__(index, value)`**: Allows indexing and slicing like a byte array. You can access and modify specific parts of the file in memory using index-based operations.
    

#### Example:

```python
with open('example.txt', 'r+b') as f:
	mm = mmap.mmap(f.fileno(), 0)
	
	# find a substring in mmaped file
	index = mm.find(b'hello')
	print(f"Index of 'hello': {index}")

	# modify content
	mm[0:5] = b'HELLO'

	# ensure changes are written to the file
	mm.flush()
	
	# close map after use
	mm.close()
```

### 3. **File Access Modes**

When using `mmap`, you can specify access modes to control how the memory-mapped file can be used:

- **Read-only (`ACCESS_READ`)**: The file is read-only; any attempt to write to the memory-mapped object will raise an exception.
- **Read-write (`ACCESS_WRITE`)**: The file can be read and modified, and changes will be written back to the underlying file.
- **Copy-on-write (`ACCESS_COPY`)**: The file is writable, but changes are not reflected in the underlying file. This mode is useful when you want to experiment with modifications without affecting the actual file.

### 4. **Constants**

- **`mmap.ACCESS_READ`**: Read-only access to the file.
- **`mmap.ACCESS_WRITE`**: Read-write access to the file.
- **`mmap.ACCESS_COPY`**: Copy-on-write access.

### 5. **Anonymous Mapping**

You can create an anonymous memory map (i.e., one not backed by a file on disk) by using `mmap.mmap(-1, length)`.

```python
mm = mmap.mmap(-1, 100)
mm[0:10] = b'Anonymous'
print(mm[:10])
mm.close()
```
