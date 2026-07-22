# Learning

```base
filters:
  and:
    - 'file.hasTag("learning")'
    - '!file.inFolder("Tags")'
    - '!file.inFolder("Status")'
views:
  - type: table
    name: Learning notes
    order:
      - file.name
      - categories
      - status
      - file.mtime
```
