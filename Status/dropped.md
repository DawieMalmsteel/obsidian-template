# Dropped

```base
filters:
  and:
    - 'status == "dropped"'
    - '!file.inFolder("Status")'
    - '!file.inFolder("Tags")'
views:
  - type: table
    name: Dropped
    order:
      - file.name
      - categories
      - file.mtime
```
