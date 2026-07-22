# Status

Bảng này tự động liệt kê các note có property `status`.

## Giá trị nên dùng

- `inbox`: mới capture, chưa xử lý
- `planned`: dự định làm/đọc sau
- `active`: đang làm/đọc/nghiên cứu
- `paused`: tạm dừng nhưng chưa bỏ
- `blocked`: đang bị phụ thuộc hoặc vướng
- `done`: đã hoàn thành/đã đọc
- `archived`: giữ lại nhưng không còn hoạt động
- `dropped`: chủ động bỏ

## Status views

[[inbox|Inbox]] · [[planned|Planned]] · [[active|Active]] · [[paused|Paused]] · [[blocked|Blocked]] · [[done|Done]] · [[archived|Archived]] · [[dropped|Dropped]]

```base
filters:
  and:
    - file.ext == "md"
    - status.isTruthy()
    - '!file.inFolder("Templates")'
    - '!file.inFolder("Dailies")'
    - '!file.inFolder("categories")'
    - '!file.inFolder("Tags")'
    - '!file.inFolder("Status")'
formulas:
  created_display: 'file.ctime.format("DD/MM/YYYY, HH:mm:ss")'
  updated_display: 'file.mtime.format("DD/MM/YYYY, HH:mm:ss")'
  modified_display: 'file.mtime.format("DD/MM/YYYY, HH:mm:ss")'
properties:
  formula.created_display:
    displayName: Created
  formula.updated_display:
    displayName: Updated
  formula.modified_display:
    displayName: Modified
views:
  - type: table
    name: Notes by status
    order:
      - status
      - file.name
      - categories
      - formula.created_display
      - formula.updated_display
      - formula.modified_display
    sort:
      - property: created_day
        direction: ASC
      - property: status
        direction: ASC
      - property: file.mtime
        direction: DESC

```

Thêm status trong frontmatter:

```yaml
status: in-progress
```
