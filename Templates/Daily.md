---
categories: [daily]
tags: []
created_day: {{date}}
updated_day: {{date}}
---

# {{date:DD-MM-YYYY}}

## Notes tạo hoặc cập nhật hôm nay

```base
filters:
  and:
    - or:
        - 'file.ctime.format("DD-MM-YYYY") == this.file.name'
        - 'file.mtime.format("DD-MM-YYYY") == this.file.name'
    - '!file.inFolder("Dailies")'
    - '!file.inFolder("Templates")'
    - '!file.inFolder("categories")'
    - '!file.inFolder("Tags")'
    - '!file.inFolder("Status")'
formulas:
  created_display: 'file.ctime.format("DD/MM/YYYY, HH:mm:ss")'
  modified_display: 'file.mtime.format("DD/MM/YYYY, HH:mm:ss")'
properties:
  formula.created_display:
    displayName: Created
  formula.modified_display:
    displayName: Modified
views:
  - type: table
    name: Today
    order:
      - file.name
      - categories
      - status
      - formula.created_display
      - formula.modified_display
    sort:
      - property: file.mtime
        direction: DESC
```
