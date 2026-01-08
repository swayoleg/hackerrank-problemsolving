# Python Range

## Syntax

```python
range(stop)           # 0 to stop-1
range(start, stop)    # start to stop-1  
range(start, stop, step)  # start to stop-1, incrementing by step
```

> **Note:** `stop` is always **exclusive** (not included in the output)

## Basic Usage

| Pattern | Code | Output |
|---------|------|--------|
| Count from 0 | `range(5)` | 0, 1, 2, 3, 4 |
| Custom start | `range(2, 6)` | 2, 3, 4, 5 |
| Negative range | `range(-6, 1)` | -6, -5, -4, -3, -2, -1, 0 |

## Decrementing (Count Down)

For decrementing, use a **negative step** and ensure `start > stop`:

| Pattern | Code | Output |
|---------|------|--------|
| Count down | `range(5, 0, -1)` | 5, 4, 3, 2, 1 |
| Include zero | `range(5, -1, -1)` | 5, 4, 3, 2, 1, 0 |
| Negative countdown | `range(0, -7, -1)` | 0, -1, -2, -3, -4, -5, -6 |
| Skip by -2 | `range(10, 0, -2)` | 10, 8, 6, 4, 2 |

## Step Variations

| Pattern | Code | Output |
|---------|------|--------|
| Skip by 2 | `range(0, 10, 2)` | 0, 2, 4, 6, 8 |
| Skip by 3 | `range(0, 10, 3)` | 0, 3, 6, 9 |
| Skip by -2 | `range(10, 0, -2)` | 10, 8, 6, 4, 2 |

## Loop Examples

### Standard Index Loop
```python
for i in range(len(arr)):
    print(arr[i])
```

### Reverse Loop
```python
for i in range(len(arr) - 1, -1, -1):
    print(arr[i])
```

### Enumerate Alternative
```python
# Often cleaner than range(len())
for i, val in enumerate(arr):
    print(i, val)
```

## Common Gotchas

| Issue | Wrong | Right |
|-------|-------|-------|
| Include endpoint | `range(-6, 0)` misses 0 | `range(-6, 1)` includes 0 |
| Decrement direction | `range(0, 5, -1)` = empty | `range(5, 0, -1)` |
| Zero step | `range(0, 5, 0)` = error | Step cannot be zero |

## Related

- [[Python Loops]]
- [[Python Arrays]]
- [[Python Increment]] - Remember: Python has no `++` operator

## Tags

#python #loops #range #iteration
