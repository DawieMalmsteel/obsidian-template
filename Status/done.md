# Done

```base
filters:
  and:
    - 'status == "done"'
    - '!file.inFolder("Status")'
    - '!file.inFolder("Tags")'
views:
  - type: table
    name: Done
    order:
      - file.name
      - categories
      - file.mtime
```
