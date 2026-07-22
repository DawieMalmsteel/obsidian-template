# Paused

```base
filters:
  and:
    - 'status == "paused"'
    - '!file.inFolder("Status")'
    - '!file.inFolder("Tags")'
views:
  - type: table
    name: Paused
    order:
      - file.name
      - categories
      - file.mtime
```
