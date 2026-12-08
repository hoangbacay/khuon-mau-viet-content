# Khuôn mẫu viết content – hướng dẫn cho AI agent

Dự án này chứa các **skill viết quảng cáo, bài chiêu sinh tiếng Việt** (Facebook, Zalo, TikTok, email) cho workshop, khóa học, dịch vụ. File này dành cho mọi agent làm việc trong thư mục: Codex, Antigravity, Claude Code, Gemini CLI, Cursor…

## 1. Các skill có sẵn

Bản gốc của mọi skill nằm ở `.agents/skills/<tên-skill>/SKILL.md`.

| Skill | Dùng khi người dùng muốn |
|---|---|
| `viet-quang-cao-workshop-mien-phi` | viết loạt quảng cáo ND1, ND2… mời chủ doanh nghiệp đăng ký workshop / thử thách miễn phí, công thức nỗi đau → câu chuyện → giải pháp |
| `viet-bai-gioi-thieu-workshop-mien-phi` | viết bài giới thiệu / thông báo chương trình miễn phí cho **bất kỳ chủ đề nào** theo khuôn 9 khối (rút từ bài "3 Ngày Tắm Tiếng Anh") |
| `viet-quang-cao-hook-story-offer` | viết quảng cáo kể chuyện theo phong cách **Russell Brunson**: Hook – Story – Offer, câu chuyện vỡ lẽ, phá 3 niềm tin sai |
| `viet-quang-cao-grand-slam-offer` | viết quảng cáo theo phong cách **Alex Hormozi**: dựng lời mời không thể từ chối, phương trình giá trị, câu ngắn, con số |
| `viet-quang-cao-direct-response` | viết quảng cáo phản hồi trực tiếp theo phong cách **Dan Kennedy**: PAS, tiêu đề "CHÚ Ý / CẢNH BÁO", bullet tò mò, hạn chót, thư bán hàng dài, chuỗi nhắc |

**Cách dùng một skill:** khi yêu cầu khớp với cột bên phải, đọc toàn bộ `SKILL.md` của skill đó và làm theo. Chỉ đọc file trong `references/` khi `SKILL.md` bảo đọc. Nếu yêu cầu khớp nhiều skill (ví dụ "viết 10 bài, mỗi bài một phong cách"), đọc từng skill liên quan.

Nếu công cụ của bạn tự nạp skill (Codex, Antigravity, Claude Code), skill sẽ xuất hiện sẵn; bảng trên vẫn là danh mục để tra.

## 2. Nguyên tắc chung cho mọi bài viết

Áp dụng cho mọi skill, kể cả khi người dùng nhờ viết mà không gọi tên skill nào:
- **Không bịa:** câu chuyện cá nhân, lời chứng thực, số liệu, số chỗ, hạn chót, quà tặng, bảo đảm. Thiếu thông tin thì để chỗ trống dạng `[...]` và liệt kê ở cuối.
- **Tuân thủ chính sách quảng cáo Meta:** không hứa thu nhập hay kết quả chắc chắn, không tuyên bố sức khỏe, không khẳng định đặc điểm cá nhân của người đọc ("Bạn đang nợ nần?").
- **Viết cho người đọc trên điện thoại:** câu ngắn, đoạn 1–3 dòng, xuống dòng nhiều.
- **Đầu ra copy là đăng được ngay:** không lẫn ghi chú nội bộ trong thân bài.
- Xưng "tôi – bạn" trừ khi người dùng hoặc skill quy định khác. Trả lời người dùng bằng tiếng Việt.

## 3. Cấu trúc thư mục

```
.agents/skills/     ← BẢN GỐC. Codex và Antigravity đọc trực tiếp ở đây.
.claude/skills/     ← bản sao cho Claude Code. KHÔNG sửa trực tiếp.
scripts/sync-skills.ps1 | sync-skills.sh   ← chép .agents/skills sang .claude/skills
AGENTS.md           ← file này (Codex, Antigravity và nhiều công cụ khác đọc)
CLAUDE.md           ← Claude Code đọc, trỏ về file này
GEMINI.md           ← Gemini CLI / Antigravity đọc, trỏ về file này
```

## 4. Khi thêm hoặc sửa skill

1. Chỉ sửa trong `.agents/skills/<tên-skill>/`.
2. Mỗi skill là một thư mục tên viết thường, nối bằng gạch ngang (ví dụ `viet-quang-cao-abc`), có `SKILL.md` mở đầu bằng frontmatter:
   ```yaml
   ---
   name: <trùng tên thư mục>
   description: <làm gì + khi nào dùng; không chứa chuỗi ": " (dấu hai chấm + dấu cách) vì sẽ làm hỏng YAML; dưới 1024 ký tự>
   ---
   ```
3. Tài liệu dài để trong `references/` và được `SKILL.md` nhắc tới.
4. Chạy đồng bộ sang Claude Code:
   - Windows: `powershell -ExecutionPolicy Bypass -File scripts/sync-skills.ps1`
   - macOS / Linux: `sh scripts/sync-skills.sh`
5. Thêm một dòng vào bảng ở mục 1 của file này và bảng trong `README.md`.
6. Commit cả `.agents/skills` và `.claude/skills`.
