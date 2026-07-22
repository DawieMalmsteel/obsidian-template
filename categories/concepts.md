---
id: concepts
aliases: []
tags: []
categories:
  - index
---

# Concepts

Danh sách concept note tự cập nhật từ Properties. Chỉ cần thêm `categories: [concepts]` vào note.

```base
filters:
  and:
    - 'categories.contains("concepts")'
    - 'file.folder != "Templates"'
views:
  - type: table
    name: Concepts
    order:
      - file.name
      - created
      - tags
    sort:
      - property: file.name
        direction: ASC
```

Các link quan trọng vẫn có thể đặt thủ công bên ngoài bảng để tạo hierarchy hoặc MOC có tuyển chọn.

![[/attachments/Pasted image 20260713223921.png]]

```mermaid
flowchart LR
    A[Raw Data] --> B[Spark]
    B --> C[MinIO]
    C --> D[Trino]
    D --> E[dbt]
```
