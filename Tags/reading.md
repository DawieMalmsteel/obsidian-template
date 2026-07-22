# Reading

```base
filters:
  and:
    - 'file.hasTag("reading")'
    - '!file.inFolder("Tags")'
    - '!file.inFolder("Status")'
views:
  - type: table
    name: Reading notes
    order:
      - file.name
      - categories
      - status
      - file.mtime
```
