# Khuôn mẫu viết content

Bộ skill giúp AI viết quảng cáo và bài chiêu sinh tiếng Việt (Facebook, Zalo, TikTok, email) cho workshop, khóa học, dịch vụ. Dùng được với **Claude Code**, **OpenAI Codex** và **Google Antigravity**.

## Các skill

| Skill | Dùng để |
|---|---|
| `viet-quang-cao-workshop-mien-phi` | Loạt quảng cáo ND1, ND2… mời chủ doanh nghiệp đăng ký workshop miễn phí (nỗi đau → câu chuyện → giải pháp) |
| `viet-bai-gioi-thieu-workshop-mien-phi` | Bài giới thiệu chương trình miễn phí cho mọi chủ đề, theo khuôn 9 khối |
| `viet-quang-cao-hook-story-offer` | Quảng cáo kể chuyện theo phong cách Russell Brunson |
| `viet-quang-cao-grand-slam-offer` | Quảng cáo lời mời không thể từ chối theo phong cách Alex Hormozi |
| `viet-quang-cao-direct-response` | Quảng cáo phản hồi trực tiếp, thư bán hàng theo phong cách Dan Kennedy |

## Cài đặt

```bash
git clone https://github.com/hoangbacay/khuon-mau-viet-content.git
cd khuon-mau-viet-content
```

Mở thư mục này bằng công cụ bạn dùng – skill được nạp tự động:

| Công cụ | Đọc skill từ | Đọc hướng dẫn từ | Cách gọi |
|---|---|---|---|
| Claude Code (CLI, desktop, VS Code) | `.claude/skills/` | `CLAUDE.md` → `AGENTS.md` | gõ `/tên-skill` hoặc chỉ cần mô tả việc cần viết |
| OpenAI Codex (CLI, IDE) | `.agents/skills/` | `AGENTS.md` | gõ `/skills` để xem, `$tên-skill` để gọi, hoặc mô tả việc cần viết |
| Google Antigravity | `.agents/skills/` | `AGENTS.md`, `GEMINI.md` | mô tả việc cần viết; agent tự chọn skill phù hợp |

Công cụ khác chưa tự nạp skill vẫn dùng được: `AGENTS.md` có danh mục skill và dặn agent đọc `SKILL.md` tương ứng.

> Codex và Antigravity có thể thay đổi thư mục skill giữa các phiên bản. Nếu skill không hiện ra, xem tài liệu: [Codex – Agent Skills](https://developers.openai.com/codex/skills), [Antigravity – Agent skills](https://antigravity.google/docs/skills).

## Ví dụ yêu cầu

- "Viết 10 bài quảng cáo mời đăng ký workshop 5 buổi tối về bán hàng online, link là …"
- "Viết bài giới thiệu khóa 3 ngày ứng dụng AI cho dân văn phòng theo khuôn 9 khối"
- "Viết 3 bài ads kiểu Russell Brunson cho chương trình này, đây là câu chuyện của tôi: …"
- "Dựng lại lời mời theo kiểu Hormozi rồi viết 5 bài"
- "Viết chuỗi 3 bài nhắc hạn đăng ký kiểu Dan Kennedy, đóng đăng ký 20h ngày 15/12"

Skill sẽ hỏi hồ sơ chương trình (tên, số buổi, giờ, đối tượng, câu chuyện, link…). Thông tin nào chưa có sẽ được để trống dạng `[...]`, skill không tự bịa.

## Thêm hoặc sửa skill

1. Sửa trong `.agents/skills/<tên-skill>/` (bản gốc).
2. Đồng bộ sang Claude Code:
   - Windows: `powershell -ExecutionPolicy Bypass -File scripts/sync-skills.ps1`
   - macOS / Linux: `sh scripts/sync-skills.sh`
3. Cập nhật bảng skill trong `AGENTS.md` và `README.md`, rồi commit.

Chi tiết quy ước đặt tên và frontmatter: xem mục 4 của `AGENTS.md`.
