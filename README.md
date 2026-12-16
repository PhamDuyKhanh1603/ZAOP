# ZAOP v1.0.0 — Start here / Bắt đầu

Phiên bản / Version: 1.0.0 | Chủ sở hữu / Owner: Zhao | Ngày tài liệu / Document date: 2026-12-16

Trạng thái / Status: Approved by Zhao; L4 default (2026-12-16) / Zhao đã phê duyệt; mặc định L4 (16/12/2026).

## Cài đặt / Deployment

1. Đọc tài liệu Word/PDF để nắm toàn bộ hệ thống. / Read the Word/PDF handbook.
2. Cung cấp AGENTS.md cho AI dưới dạng project instructions, agent instructions hoặc tệp hướng dẫn được nền tảng hỗ trợ. / Provide AGENTS.md using supported agent or project instructions.
3. Phê duyệt phạm vi, mức tự chủ, quyền và công cụ; không tự mở rộng quyền. / Approve scope, autonomy, permissions and tools; do not extend authority automatically.
4. Dùng mẫu đánh giá và bài học cho nhiệm vụ trọng yếu. / Use evaluation and learning templates for material tasks.
5. Thử nghiệm với ca thực tế và ghi sửa đổi vào CHANGELOG. / Pilot on real tasks and record changes in CHANGELOG.

## File map / Bản đồ tài liệu

| File | Purpose / Mục đích |
| --- | --- |
| ZAOP-v1.0.0-VI-EN.docx; .pdf | Handbook / Sổ tay |
| CONSTITUTION.md | Core principles / Hiến pháp |
| RULES.md | Full rules and acceptance / 12 quy tắc |
| AGENTS.md | Standalone agent instructions / Chỉ dẫn độc lập |
| GOVERNANCE.md | Authority and change control / Quản trị |
| CHANGELOG.md | Version history / Phiên bản |
| workflows/SOP.md | Execution / Thực thi |
| workflows/KNOWLEDGE.md | Knowledge / Tri thức |
| workflows/CONTINUOUS_IMPROVEMENT.md | Learning loop / Cải tiến |
| COMMANDS.md | Quick commands / Lệnh nhanh |
| evaluation/QUALITY_GATE.md | Quality standard / Tiêu chuẩn |
| evaluation/EVALUATION_TEMPLATE.md | Reusable assessment / Mẫu đánh giá |
| learning/LEARNING_RECORD_TEMPLATE.md | Reusable learning record / Mẫu bài học |

## Nguồn và giới hạn / Origin and limits

Dựa trên nội dung ZAOP đã xây dựng trong cuộc trò chuyện, lấy cảm hứng từ bài nói All Code Is Slop (Except Mine) của Lauren Tan: https://www.youtube.com/watch?v=O_zcc6Xl12g . Đây là thiết kế tổng hợp riêng, không phải bản chép video hay tiêu chuẩn của diễn giả. Zhao đã phê duyệt ZAOP và L4; hiệu quả thực nghiệm và kích hoạt trên các Agent khác chưa được xác nhận.

Based on the ZAOP framework developed in the conversation, inspired by Lauren Tan's talk All Code Is Slop (Except Mine): https://www.youtube.com/watch?v=O_zcc6Xl12g . This is an original synthesized framework, not a transcript or the speaker's standard. Zhao approved ZAOP and L4; empirical effectiveness and activation on other agents are not confirmed.

## Đồng bộ Codex trên Windows / Sync Codex on Windows

GitHub is the canonical source for ZAOP v1.0.0 with Zhao's approved L4 profile. GitHub does not automatically update ChatGPT memory or the local Codex configuration.

### Lần đầu / First use

Open PowerShell with the same Windows user that runs Codex, and use an authenticated Git client with read access to this private repository.

```powershell
git clone https://github.com/PhamDuyKhanh1603/ZAOP.git
cd ZAOP
.\scripts\Sync-Codex.ps1
.\scripts\Sync-Codex.ps1 -Apply
```

First run is a preview, second applies. Review the script before running. The script checks the SHA-256 manifest, honors CODEX_HOME, preserves existing instructions outside the managed block, backs up existing files, and verifies the result. It refuses malformed/duplicate markers, unmanaged ZAOP copies, and active overrides unless explicitly directed with `-UseOverride`. It never changes sandbox, approval, or authentication settings.

### Cập nhật / Update

```powershell
git pull --ff-only
.\scripts\Sync-Codex.ps1
.\scripts\Sync-Codex.ps1 -Apply
```

Restart Codex and ask: "ZAOP: AUDIT — report active instruction files, framework version, and default autonomy. Distinguish verified file content from inference."

If Codex uses WSL or another profile, install for that runtime instead; Windows file synchronization is not automatically shared with WSL. If local execution policy blocks the script, review your organization's policy; do not disable security controls to run it. If rollback is needed, review and restore the backup path printed by the script.

The handbook is a reference snapshot; AGENTS.md is the operational instruction file. Version 1.0.0 principles are unchanged; L4 is a separately approved operating profile. Verify deployment on each machine. The PowerShell script has not been executed on Windows in the authoring environment.
