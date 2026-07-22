# Blocked

```base
filters:
  and:
    - 'status == "blocked"'
    - '!file.inFolder("Status")'
    - '!file.inFolder("Tags")'
views:
  - type: table
    name: Blocked
    order:
      - file.name
      - categories
      - file.mtime
```
