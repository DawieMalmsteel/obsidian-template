# Projects

Các note giữ context, quyết định và tiến độ của project.

```base
filters:
  and:
    - 'categories.contains("projects")'
    - '!file.inFolder("Templates")'
    - '!file.inFolder("Dailies")'
    - '!file.inFolder("categories")'
    - '!file.inFolder("Tags")'
    - '!file.inFolder("Status")'
views:
  - type: table
    name: Projects
    order:
      - file.name
      - status
      - tags
      - created_day
      - file.mtime
    sort:
      - property: status
        direction: ASC
      - property: file.mtime
        direction: DESC
```
