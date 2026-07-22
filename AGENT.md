# AGENT.md

## Mục đích

Workspace này là một Obsidian vault để ghi chú tri thức cá nhân theo hướng local-first. Dữ liệu gốc là file Markdown, có thể mở bằng bất kỳ editor nào. **Neovim + obsidian.nvim** là luồng chính; Obsidian app dùng khi cần Graph view hoặc mobile.

## Nguyên tắc cốt lõi

- **Markdown + YAML + WikiLinks** là nguồn dữ liệu gốc.
- Dùng **một vault duy nhất** nếu chưa có lý do mạnh để tách.
- Ưu tiên sạch về cấu trúc trước khi phức tạp hóa công cụ.
- Một file nên tập trung vào một ý/đối tượng rõ ràng.
- Evergreen notes đọc được độc lập.

## Phân loại thư mục (chỉ giữ các loại sau)

```text
categories/          # MOC / Bases (inbox, books, concepts, research, projects, ...)
Tags/                # tag overview bằng Bases
Status/              # status overview bằng Bases
inbox.md             # inbox capture index
Dailies/              # nhật ký theo ngày (DD-MM-YYYY.md)
Templates/           # templates
attachments/         # ảnh, pdf, audio, video

[notes...]           # note nội dung (book/research/concept/etc.) ở root
```

- `Dailies/` là thời gian, không nên nhét kiến thức lâu dài.
- `categories/` không phải nơi phân loại nội dung; chỉ là điểm điều hướng.
- Tránh tạo folder theo chủ đề cho notes nội dung.

## Quy ước metadata

Schema tối thiểu:

```yaml
categories: [inbox|concepts|books|research|daily]
tags: []
created: YYYY-MM-DDTHH:mm:ss
```

Các trường mở rộng chỉ dùng khi cần:

`status`, `authors`, `rating`, `started`, `finished`, `source`, `aliases`.

`created_day` và `updated_day` dùng timestamp ISO (`YYYY-MM-DDTHH:mm:ss`) và được obsidian.nvim tự quản lý để Daily Bases liệt kê note theo ngày. Không sửa tay hai field này.

### Luật sử dụng

- Nếu đã là book note → `categories: [books]`.
- Ý tưởng trưởng thành/lâu dài → `categories: [concepts]`.
- Nghiên cứu ngoài nguồn thông tin → `categories: [research]`.
- Ghi nhanh chưa xử lý → `categories: [inbox]`.
- Journal → `categories: [daily]`.

## Quy tắc đặt tên file

- Ưu tiên: `kebab-case`, chữ thường, ASCII.
- Tránh dấu tiếng Việt, space, tên quá dài.
- Ví dụ: `atomic-habits.md`, `aws-devops-agent.md`.

## MOC (categories/)

`categories/inbox.md`, `categories/books.md`, `categories/concepts.md`, `categories/research.md`, `categories/projects.md`... là các chỉ mục con và Bases view. `Tags/index.md` và `Status/index.md` là các overview riêng.

- Chỉ thêm link vào MOC khi note đủ “quan trọng/có giá trị điều hướng”.
- Mỗi MOC nên có nội dung ngắn, dễ đọc, dễ cập nhật.

## Capture và review

1. Ghi nhanh vào `inbox.md` (hoặc note riêng có `categories: [inbox]`).
2. Khi ý tưởng rõ hơn: chuyển thành note chuẩn (`books`, `concepts`, `research`).
3. Đặt câu hỏi: có thể tái sử dụng/ liên kết trong 2 tuần sau chưa?
4. Nếu không dùng được: archive hoặc xóa.

### Chuyển đổi

- Dev/reading note: chỉ chuyển khi có tóm tắt, ứng dụng, và liên kết chéo ít nhất 1 liên kết.

## Editor: Neovim + obsidian.nvim

Lệnh hay dùng:

| Lệnh | Chức năng |
|---|---|
| `:Obsidian today` | Mở/tạo daily note hôm nay |
| `:Obsidian yesterday` / `:Obsidian tomorrow` | Theo dõi các ngày lân cận |
| `:Obsidian new Note Name` | Tạo note mới |
| `:Obsidian new_from_template` | Tạo note từ template |
| `:Obsidian quick_switch` | Fuzzy find note |
| `:Obsidian search query` | Tìm nội dung (rg) |
| `:Obsidian backlinks` | Xem backlink |
| `:Obsidian follow_link` | Follow link |
| `:Obsidian template` | Chèn template |
| `:Obsidian rename NewName` | Đổi tên + cập nhật backlink |
| `:Obsidian paste_img` | Paste ảnh từ clipboard |
| `:Obsidian tags tag-name` | Browse theo tag |
| `:Obsidian open` | Mở note hiện tại trong app Obsidian |

Keymap nhanh:

- `<C-p>`: Quick switch
- `<C-n>`: Tạo note mới
- `<CR>`: Follow link
- `<backspace>` / `<M-CR>`: Backlinks
- `<M-p>`: Paste ảnh
- `[[`: autocompletion link
- `#`: autocompletion tag
- `grr`: xem references
- `grn`: rename note
- `gra`: code actions (extract/link/template)

## Điều hướng, tìm kiếm và overview trong Obsidian

- Dùng **Quick Switcher** (`Ctrl/Cmd + O`) để mở note theo tên.
- Dùng **Search** (`Ctrl/Cmd + Shift + F`) để tìm trong toàn vault.
- Dùng **Backlinks** và **Outgoing links** để khám phá quan hệ giữa các note.
- Dùng **Graph view** khi cần nhìn tổng quan mạng lưới liên kết.
- Dùng **Properties view** để kiểm tra hoặc lọc metadata.
- Dùng **Bases** trong các MOC để tự động liệt kê note theo `categories` hoặc `tags`.
- `Tags/index.md` là view tự động để rà soát note đang dùng tag.
- `Status/index.md` là view tự động để rà soát tiến độ note.
- Chỉ cập nhật frontmatter của note; không duy trì danh sách link thủ công trong bảng.
- Dùng `categories` làm bộ lọc chính trước khi thêm taxonomy phức tạp.

## Quy tắc liên kết

- Link kiểu wiki `[[note]]` làm chuẩn.
- Một dòng riêng: quan hệ cấu trúc (MOC/link parent-child).
- Trong câu: quan hệ nội dung (reference/backlink).
- Không phụ thuộc vào plugin để giữ dữ liệu.

## Attachment

- Dùng folder chuẩn: `attachments/`.
- Tên file tài nguyên có ý nghĩa, dễ tìm (`aws-devops-architecture.png`).
- Dùng Markdown path để tương thích đa công cụ:

```md
![mô tả](attachments/aws-devops-architecture.png)
[Source](attachments/aws-devops-agent-doc.pdf)
```

## Workflow định kỳ

- Cuối ngày: cập nhật `Dailies`; Base trong Daily note tự liệt kê note tạo/cập nhật trong ngày.
- Cuối tuần: review `inbox`, promote thành `concepts/research/books`.
- Cuối tháng: rà soát `categories/books.md`, `categories/concepts.md`.

## Làm việc có kỷ luật

- Ưu tiên triển khai dứt khoát trước, tối ưu sau.
- Không refactor hàng loạt khi chưa có bài toán rõ.
- Ghi lại quyết định khi đổi quy ước lớn (nhỏ thôi cũng được, miễn rõ lý do).