# Inbox

```base
filters:
  and:
    - 'status == "inbox"'
    - '!file.inFolder("Status")'
    - '!file.inFolder("Tags")'
views:
  - type: table
    name: Inbox
    order:
      - file.name
      - categories
      - file.mtime
```
