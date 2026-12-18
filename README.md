# Breaking Annual Goals into High-Accountability 12-Week Year Sprints (Chia nhỏ mục tiêu năm thành các Sprint thực thi 12-Week Year)

> **Category / Danh mục:** Career, Productivity & Creator | **Repository:** `vbc-official/pro-goal-execution-12week-year` | **License:** MIT

- **EN:** Transforms vague annual resolutions into focused 12-Week Year execution sprints with clear lag/lead indicators, weekly tactical plans, and objective weekly execution scoring.
- **VI:** **Chia nhỏ mục tiêu năm thành các Sprint thực thi 12-Week Year** - Chuyển hóa mục tiêu năm mơ hồ thành các chu kỳ thực thi 12 tuần tập trung với chỉ số dẫn dắt-kết quả rõ ràng, kế hoạch hành động tuần và chấm điểm kỷ luật hàng tuần.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Breaking Annual Goals into High-Accountability 12-Week Year Sprints** (**Chia nhỏ mục tiêu năm thành các Sprint thực thi 12-Week Year**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Replacing overwhelming 12-month goal lists that lose momentum by February.
- Driving a focused 90-day sprint for a product launch, job search, fitness milestone, or revenue target.
- Establishing objective weekly accountability using lead-indicator execution scores instead of willpower.
- Running a structured 13th-week retrospective and reset.

**Sample Prompts (EN / VI):**
- *"Use `pro-goal-execution-12week-year` to execute Breaking Annual Goals into High-Accountability 12-Week Year Sprints for my current project."*
- *"Áp dụng skill `pro-goal-execution-12week-year` (Chia nhỏ mục tiêu năm thành các Sprint thực thi 12-Week Year) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Breaking Annual Goals into High-Accountability 12-Week Year Sprints."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Annualized Thinking Breeds Complacency: A 12-week horizon eliminates the illusion that 'there is plenty of time left this year'.
- Focus on 1-3 Goals Max: More than three concurrent 12-week goals dilutes execution below critical mass.
- Lead Indicators Over Lag Indicators: You cannot directly control revenue or weight today; you control daily outreach calls or workouts.
- 85% Weekly Execution Rule: Hitting 85%+ of planned weekly tactics reliably produces goal attainment without requiring perfection.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **1-3 Priority Outcomes** | The top 1 to 3 concrete goals to achieve in the next 12 weeks and why they matter. |
| **Weekly Time Capacity** | Realistic hours per week available for sprint tactics outside baseline obligations. |
| **Current Baseline Metrics** | Starting point for each goal (e.g., current subscribers, revenue, portfolio projects, fitness baseline). |
| **Accountability Setup** | Solo review, accountability partner, or weekly peer check-in group. |

**Sample JSON Payload (`input.json`):**
```json
{
  "1-3 Priority Outcomes": "<The top 1 to 3 concrete goals to achieve in the >",
  "Weekly Time Capacity": "<Realistic hours per week available for sprint ta>",
  "Current Baseline Metrics": "<Starting point for each goal (e.g., current subs>",
  "Accountability Setup": "<Solo review, accountability partner, or weekly p>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Define Vision and Lock 1-3 Sprint Goals
  - Write a concise 3-year and 12-week aspiration statement to anchor emotional motivation.
  - Convert each goal into a measurable 12-week Lag Indicator (e.g., 'Publish 12 technical articles' or 'Close 3 freelance clients').

### Step 2: Translate Goals into Weekly Lead Tactics
  - Break each goal into 2-4 repeatable weekly Lead Tactics with exact quantities and target days (e.g., 'Send 15 tailored pitches every Mon/Wed').
  - Audit total tactic hours against weekly time capacity and cut low-leverage tasks.

### Step 3: Build the 12-Week Tactical Plan & Scorecard
  - Map tactics across Weeks 1-12, accounting for any known travel or holidays.
  - Set up a simple Weekly Execution Score table: (Completed Tactics / Planned Tactics) * 100%.

### Step 4: Install Weekly Accountability & Block Time
  - Assign every weekly tactic to a specific Performance Block on the calendar.
  - Create a 15-minute Monday/Sunday Weekly Accountability Meeting (WAM) agenda.

### Step 5: Plan Week 13 Review & Celebration
  - Reserve Week 13 as a buffer/retrospective week to score overall sprint results, extract lessons, and design the next 12-week cycle.
  - Schedule a meaningful reward or celebration for hitting >=85% execution regardless of external variance.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Weekly Execution Score = (Number of Weekly Tactics Completed / Total Weekly Tactics Planned) * 100%.
- 85% Threshold Rule: Consistent 85%+ execution predicts goal success; <65% signals overcommitment or unclear tactics.
- 3-Goal Ceiling: Never run more than 3 goals in a single 12-week sprint (2 is often optimal).

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Setting 7 simultaneous 12-week goals and scoring 30% across all of them.
- [!] Writing vague tactics ('Work on book') instead of countable actions ('Write 1,500 words on Tue/Thu/Sat mornings').
- [!] Quitting in Week 5 after one bad week instead of resetting and aiming for 85% in Week 6.
- [!] Skipping the Week 13 buffer and burning out across back-to-back sprints.

### Verification Checklist
- [ ] 1-to-3 Goal 12-Week Blueprint with Lag and Lead indicators.
- [ ] Week-by-week tactical execution matrix (Weeks 1-12).
- [ ] Automated/printable Weekly Execution Scorecard targeting >=85%.
- [ ] Weekly Accountability Meeting (WAM) agenda and Week 13 retrospective template.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/pro-goal-execution-12week-year.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\pro-goal-execution-12week-year` (Windows) or `~/.gemini/config/plugins/pro-goal-execution-12week-year` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/pro-goal-execution-12week-year/` into `.agents/skills/pro-goal-execution-12week-year` or `.claude/skills/pro-goal-execution-12week-year`.

### Repository Layout / Cấu trúc tệp
```text
pro-goal-execution-12week-year/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/pro-goal-execution-12week-year/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
