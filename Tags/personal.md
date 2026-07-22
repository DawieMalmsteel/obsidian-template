# Personal

```base
filters:
  and:
    - 'file.hasTag("personal")'
    - '!file.inFolder("Tags")'
    - '!file.inFolder("Status")'
views:
  - type: table
    name: Personal notes
    order:
      - file.name
      - categories
      - status
      - file.mtime
```
