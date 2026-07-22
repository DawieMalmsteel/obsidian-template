# Tags

Đây là view tự động để rà soát các note đang dùng tag. Nguồn dữ liệu vẫn nằm trong frontmatter của từng note.

> Bases hiển thị dữ liệu theo **note**, không tạo một dòng riêng cho từng tag. Muốn xem danh sách tag duy nhất, dùng **Tag pane** của Obsidian.

## Quy ước

- Chỉ tạo tag khi cần lọc hoặc tìm một nhóm note.
- Dùng chữ thường và `kebab-case`: `learning`, `work`, `research`.
- Không dùng tag thay cho `categories`.
- Xóa tag khỏi note nếu nó không còn giúp tìm kiếm hoặc lọc.

## Tag views

[[learning|Learning]] · [[work|Work]] · [[personal|Personal]] · [[research|Research]] · [[reading|Reading]] · [[project|Project]] · [[reference|Reference]] · [[question|Question]] · [[review|Review]] · [[writing|Writing]]

```base
filters:
  and:
    - 'file.ext == "md"'
    - '!file.inFolder("Templates")'
    - '!file.inFolder("Dailies")'
    - '!file.inFolder("categories")'
    - '!file.inFolder("Tags")'
    - '!file.tags.isEmpty()'
views:
  - type: table
    name: Tagged notes
    order:
      - file.name
      - file.tags
      - categories
      - file.mtime
    sort:
      - property: file.tags
        direction: ASC
      - property: file.name
        direction: ASC
```

Thêm tag trong note:

```yaml
tags: [learning, research]
```

Tag pane: **Settings → Core plugins → Tags**, hoặc mở biểu tượng Tags ở sidebar.
