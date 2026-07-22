# Question

```base
filters:
  and:
    - 'file.hasTag("question")'
    - '!file.inFolder("Tags")'
    - '!file.inFolder("Status")'
views:
  - type: table
    name: Questions
    order:
      - file.name
      - categories
      - status
      - file.mtime
```
