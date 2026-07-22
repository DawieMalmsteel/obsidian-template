# Writing

```base
filters:
  and:
    - 'file.hasTag("writing")'
    - '!file.inFolder("Tags")'
    - '!file.inFolder("Status")'
views:
  - type: table
    name: Writing notes
    order:
      - file.name
      - categories
      - status
      - file.mtime
```
