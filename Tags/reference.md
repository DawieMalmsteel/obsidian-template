# Reference

```base
filters:
  and:
    - 'file.hasTag("reference")'
    - '!file.inFolder("Tags")'
    - '!file.inFolder("Status")'
views:
  - type: table
    name: Reference notes
    order:
      - file.name
      - categories
      - status
      - file.mtime
```
