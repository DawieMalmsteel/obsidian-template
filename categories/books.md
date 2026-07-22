---
id: books
aliases: []
tags: []
---
# Books

Mỗi cuốn sách là một note có `categories: [books]`. Danh sách dưới đây tự cập nhật từ Properties.

```base
filters:
  and:
    - categories.contains("books")
    - file.folder != "Templates"
views:
  - type: table
    name: Books
    order:
      - file.name
      - status
      - author
      - rating
      - created
    sort:
      - property: created
        direction: ASC
      - property: file.name
        direction: ASC
      - property: status
        direction: ASC
      - property: rating
        direction: ASC
    columnSize:
      note.created: 319

```

Không cần thêm link thủ công vào trang này. Chỉ cần thêm `categories: [books]` vào book note.

![[Pasted image 20260717170840.png]]
