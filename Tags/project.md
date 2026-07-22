# Project

```base
filters:
  and:
    - 'file.hasTag("project")'
    - '!file.inFolder("Tags")'
    - '!file.inFolder("Status")'
views:
  - type: table
    name: Project notes
    order:
      - file.name
      - categories
      - status
      - file.mtime
```
