#!/usr/bin/env python3
"""Python runner and input validator for pro-goal-execution-12week-year."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "485",
  "slug": "pro-goal-execution-12week-year",
  "title": "Breaking Annual Goals into High-Accountability 12-Week Year Sprints",
  "description": "Transforms vague annual resolutions into focused 12-Week Year execution sprints with clear lag/lead indicators, weekly tactical plans, and objective weekly execution scoring.",
  "category": "Career, Productivity & Creator",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "1-3 Priority Outcomes",
      "detail": "The top 1 to 3 concrete goals to achieve in the next 12 weeks and why they matter."
    },
    {
      "field": "Weekly Time Capacity",
      "detail": "Realistic hours per week available for sprint tactics outside baseline obligations."
    },
    {
      "field": "Current Baseline Metrics",
      "detail": "Starting point for each goal (e.g., current subscribers, revenue, portfolio projects, fitness baseline)."
    },
    {
      "field": "Accountability Setup",
      "detail": "Solo review, accountability partner, or weekly peer check-in group."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Define Vision and Lock 1-3 Sprint Goals",
      "actions": [
        "Write a concise 3-year and 12-week aspiration statement to anchor emotional motivation.",
        "Convert each goal into a measurable 12-week Lag Indicator (e.g., 'Publish 12 technical articles' or 'Close 3 freelance clients')."
      ]
    },
    {
      "stepTitle": "Translate Goals into Weekly Lead Tactics",
      "actions": [
        "Break each goal into 2-4 repeatable weekly Lead Tactics with exact quantities and target days (e.g., 'Send 15 tailored pitches every Mon/Wed').",
        "Audit total tactic hours against weekly time capacity and cut low-leverage tasks."
      ]
    },
    {
      "stepTitle": "Build the 12-Week Tactical Plan & Scorecard",
      "actions": [
        "Map tactics across Weeks 1-12, accounting for any known travel or holidays.",
        "Set up a simple Weekly Execution Score table: (Completed Tactics / Planned Tactics) * 100%."
      ]
    },
    {
      "stepTitle": "Install Weekly Accountability & Block Time",
      "actions": [
        "Assign every weekly tactic to a specific Performance Block on the calendar.",
        "Create a 15-minute Monday/Sunday Weekly Accountability Meeting (WAM) agenda."
      ]
    },
    {
      "stepTitle": "Plan Week 13 Review & Celebration",
      "actions": [
        "Reserve Week 13 as a buffer/retrospective week to score overall sprint results, extract lessons, and design the next 12-week cycle.",
        "Schedule a meaningful reward or celebration for hitting >=85% execution regardless of external variance."
      ]
    }
  ],
  "rules": [
    "Weekly Execution Score = (Number of Weekly Tactics Completed / Total Weekly Tactics Planned) * 100%.",
    "85% Threshold Rule: Consistent 85%+ execution predicts goal success; <65% signals overcommitment or unclear tactics.",
    "3-Goal Ceiling: Never run more than 3 goals in a single 12-week sprint (2 is often optimal)."
  ],
  "pitfalls": [
    "Setting 7 simultaneous 12-week goals and scoring 30% across all of them.",
    "Writing vague tactics ('Work on book') instead of countable actions ('Write 1,500 words on Tue/Thu/Sat mornings').",
    "Quitting in Week 5 after one bad week instead of resetting and aiming for 85% in Week 6.",
    "Skipping the Week 13 buffer and burning out across back-to-back sprints."
  ],
  "checklist": [
    "1-to-3 Goal 12-Week Blueprint with Lag and Lead indicators.",
    "Week-by-week tactical execution matrix (Weeks 1-12).",
    "Automated/printable Weekly Execution Scorecard targeting >=85%.",
    "Weekly Accountability Meeting (WAM) agenda and Week 13 retrospective template."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
