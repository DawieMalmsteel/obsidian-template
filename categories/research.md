# Research

Các note nghiên cứu từ tài liệu, bài viết, khóa học hoặc thử nghiệm.

```base
filters:
  and:
    - 'categories.contains("research")'
    - '!file.inFolder("Templates")'
    - '!file.inFolder("Dailies")'
    - '!file.inFolder("categories")'
    - '!file.inFolder("Tags")'
    - '!file.inFolder("Status")'
views:
  - type: table
    name: Research
    order:
      - file.name
      - status
      - tags
      - created_day
      - file.mtime
    sort:
      - property: file.mtime
        direction: DESC
```
