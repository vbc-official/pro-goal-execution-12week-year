import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
