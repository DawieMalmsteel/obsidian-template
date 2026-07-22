# Inbox

Các note mới capture, chưa được xử lý hoặc phân loại.

```base
filters:
  and:
    - 'categories.contains("inbox")'
    - '!file.inFolder("Templates")'
    - '!file.inFolder("Dailies")'
    - '!file.inFolder("categories")'
    - '!file.inFolder("Tags")'
    - '!file.inFolder("Status")'
views:
  - type: table
    name: Inbox
    order:
      - file.name
      - tags
      - status
      - file.mtime
    sort:
      - property: file.mtime
        direction: DESC
```

Khi xử lý xong, đổi `categories` sang loại phù hợp như `research`, `concepts`, `books` hoặc `projects`.
