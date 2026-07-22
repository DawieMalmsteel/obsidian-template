# Research

```base
filters:
  and:
    - 'file.hasTag("research")'
    - '!file.inFolder("Tags")'
    - '!file.inFolder("Status")'
views:
  - type: table
    name: Research notes
    order:
      - file.name
      - categories
      - status
      - file.mtime
```
