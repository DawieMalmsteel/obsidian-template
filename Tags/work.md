# Work

```base
filters:
  and:
    - 'file.hasTag("work")'
    - '!file.inFolder("Tags")'
    - '!file.inFolder("Status")'
views:
  - type: table
    name: Work notes
    order:
      - file.name
      - categories
      - status
      - file.mtime
```
