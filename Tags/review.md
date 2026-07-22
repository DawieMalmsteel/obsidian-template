# Review

```base
filters:
  and:
    - 'file.hasTag("review")'
    - '!file.inFolder("Tags")'
    - '!file.inFolder("Status")'
views:
  - type: table
    name: Review notes
    order:
      - file.name
      - categories
      - status
      - file.mtime
```
