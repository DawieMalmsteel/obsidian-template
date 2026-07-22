# Hướng dẫn dùng vault Obsidian

## Mục tiêu

Dùng Markdown làm dữ liệu gốc và Obsidian (với obsidian.nvim nếu cần) để ghi chú, liên kết và điều hướng.

---

## Cấu trúc đang dùng (single source of truth)

```text
categories/          # MOC/Bases: inbox, books, concepts, research, projects, ...
Tags/                # tag overview bằng Bases
Status/              # status overview bằng Bases
Dailies/              # nhật ký theo ngày: DD-MM-YYYY.md
Templates/           # mẫu note
attachments/         # ảnh, pdf, tài nguyên nhị phân

inbox.md
[... notes gốc ...]      # atomic-habits.md, devops.md, ...
```

### Nguyên tắc

- **Note dữ liệu (content) luôn ưu tiên nằm ở root**.
- `categories/` chỉ chứa các note chỉ mục (MOC).
- Không tạo folder cho từng chủ đề chỉ để phân loại theo nội dung.
- Khi thấy nhiều note quá hỗn loạn mới tạo `categories/...` mới.

---

## Metadata tối thiểu (không cần quá nặng)

```yaml
categories: [inbox|concepts|books|research|daily]
tags: [optional]
created: YYYY-MM-DDTHH:mm:ss
```

Các field bổ sung (như `status`, `authors`, `rating`, `started`, `finished`, `source`) dùng **khi cần workflow**, tránh ghi ồ ạt. `created_day` và `updated_day` dùng timestamp ISO (`YYYY-MM-DDTHH:mm:ss`) và được obsidian.nvim tự cập nhật để Daily Bases liệt kê note theo ngày.

---

## Đặt tên note

- Ưu tiên `kebab-case` ASCII: `atomic-habits.md`, `aws-devops-agent.md`.
- Không dùng dấu tiếng Việt hoặc space trong tên file.
- Một note = một chủ đề đủ rõ.
- Đổi tên/di chuyển một lần đã làm xong rồi mới mở rộng.

---

## Quy trình đọc sách

### Trước khi đọc

- Tạo note sách bằng template `books` (`categories: [books]`).
- Ghi `status: planned`, tác giả, lý do đọc.

### Trong khi đọc

- Chỉ giữ lại: ý chính, phản biện, trích dẫn then chốt, trang/đoạn tham chiếu.
- Liên kết trực tiếp sang concept hoặc note liên quan.

### Sau khi đọc

- Đổi `status: done`.
- Viết review ngắn.
- Tách ý tưởng lâu dài thành concept note (`categories: [concepts]`).

---

## Ví dụ file templates

### Book note

```md
---
categories: [books]
status: planned
authors:
rating:
created: 2026-07-11
tags: []
---

# {{title}}

## Vì sao tôi đọc

## Ghi chú khi đọc

## Review

### Tóm tắt

### Điều tôi thích

### Điều tôi không đồng ý

### Tôi áp dụng gì?

### Ai nên đọc?

### Đánh giá
```

### Concept note

```md
---
categories: [concepts]
created: 2026-07-11
tags: []
---

# {{title}}

## Ý chính

## Giải thích

## Ví dụ

## Ứng dụng

## Nguồn
```

### Daily note

```md
---
categories: [daily]
created: 2026-07-11
---

# 2026-07-11

## Đã làm

- [ ]

## Đã học / đã đọc

## Ghi chú nhanh

## Ngày mai

- [ ]
```

---

## Điều hướng, tìm kiếm và overview trong Obsidian

- **Quick Switcher** (`Ctrl/Cmd + O`): mở note theo tên.
- **Search** (`Ctrl/Cmd + Shift + F`): tìm trong toàn bộ vault.
- **Backlinks**: xem các note đang liên kết tới note hiện tại.
- **Outgoing links**: xem các note được link từ note hiện tại.
- **Graph view**: khám phá mạng lưới liên kết khi cần.
- **Properties view**: lọc và kiểm tra metadata.
- `categories/inbox.md`, `categories/books.md`, `categories/concepts.md`, `categories/research.md`, `categories/projects.md`, `Tags/index.md` và `Status/index.md` dùng **Bases** để tự động liệt kê note.
- Chỉ cần cập nhật `categories`, `tags` hoặc `status` trong frontmatter; không cần thêm link thủ công vào bảng.
- Dùng `categories` làm bộ lọc chính trước khi nghĩ tới taxonomy phức tạp.

---

## Quy tắc link

```md
[[atomic-habits]]
[[aws-devops-agent|AWS DevOps Agent]]
```

- Link đứng riêng dòng: dùng cho MOC/quan hệ cha-con.
- Link trong câu: liên kết tư duy.

### Attachment

- Dùng đúng folder `attachments/` (lowercase).
- Link chuẩn Markdown:

```md
![Mô tả](attachments/ten-anh.png)
[PDF](attachments/source.pdf)
```

- Trong notes ở `Dailies/`, nếu muốn tường minh hơn:

```md
![Mô tả](../attachments/ten-anh.png)
```

- Tránh dùng `![[...]]` làm chuẩn dữ liệu chính nếu cần tương thích tools.

---

## Backup & refactor

- Trước khi rename, extract hoặc refactor hàng loạt: backup hoặc commit trước.
- Nên test refactor trên bản sao vault.
- Giữ tên file và attachment ổn định cho lâu dài.