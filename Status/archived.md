# Archived

```base
filters:
  and:
    - 'status == "archived"'
    - '!file.inFolder("Status")'
    - '!file.inFolder("Tags")'
views:
  - type: table
    name: Archived
    order:
      - file.name
      - categories
      - file.mtime
```
