# Planned

```base
filters:
  and:
    - 'status == "planned"'
    - '!file.inFolder("Status")'
    - '!file.inFolder("Tags")'
views:
  - type: table
    name: Planned
    order:
      - file.name
      - categories
      - file.mtime
```
