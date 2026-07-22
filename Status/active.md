# Active

```base
filters:
  and:
    - 'status == "active"'
    - '!file.inFolder("Status")'
    - '!file.inFolder("Tags")'
views:
  - type: table
    name: Active
    order:
      - file.name
      - categories
      - file.mtime
```
