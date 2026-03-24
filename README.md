# DOOM Inc — Salesforce GTM Operations Build

A Salesforce DX portfolio project simulating the revenue operations infrastructure of a fictional B2B cybersecurity company. Built to demonstrate GTM systems design: custom data modeling, lead routing automation, SLA enforcement, and operational reporting.

---

## What This Is

DOOM Inc (Defensive Operations & Monitoring) is a mock Series B security SaaS targeting enterprise, mid-market, and strategic accounts. This repo contains the full Salesforce metadata for their GTM stack — the kind of system a RevOps or GTM Engineering hire would own on day one.

The goal wasn't to learn Salesforce. The goal was to build something that reflects how outbound sales orgs actually break — and fix it in code.

---

## What's Built

### Custom Lead Object Schema

Seven custom fields extending the standard Lead object to support segmentation, scoring, and SLA enforcement:

| Field | Type | Purpose |
|---|---|---|
| `GTM_Segment__c` | Picklist | Enterprise / Mid-Market / Strategic |
| `Persona__c` | Picklist | CISO, VP of Security, IT Director, Security Engineer, Other |
| `ICP_Fit__c` | Picklist | Strong / Moderate / Weak / Unqualified |
| `SLA_Tier__c` | Picklist | Tier 1 (1hr) / Tier 2 (4hr) / Tier 3 (24hr) |
| `Lead_Score__c` | Number | 0–100 composite score |
| `Outbound_Sequence__c` | Text | Active sequence identifier |
| `Last_Touched_By__c` | Text | Rep who last engaged the lead |

### Lead Assignment Rules

Six-rule routing chain that routes incoming leads to the right rep or queue based on segment + persona:

- Enterprise + CISO → Sarah Chen (Enterprise AE)
- Enterprise + VP of Security → Sarah Chen (Enterprise AE)
- Enterprise + any other persona → Marcus Webb (Enterprise SDR)
- Mid-Market → Mid_Market_Leads queue
- Strategic → Strategic_Leads queue
- Default catch-all → Unassigned_Leads queue

### SLA Breach Flow

Record-triggered Flow on Lead create. When a new Lead arrives with `SLA_Tier__c = Tier 1`, the flow immediately creates a high-priority Task assigned to the lead owner:

- **Subject:** `SLA BREACH — Tier 1 Lead Uncontacted`
- **Priority:** High
- **Due date:** Today + 1 day
- **Trigger:** After save, create only, Tier 1 filter

This simulates the SLA alerting logic that prevents Tier 1 leads from going cold.

### Post-Conversion Trigger

Apex trigger (`LeadTrigger` + `LeadTriggerHandler`) that fires on Lead update. When a lead is converted, it creates a follow-up Task on the resulting Contact:

- **Subject:** `Post-Conversion Follow-Up — Schedule Discovery Call`
- **Priority:** High
- **Due date:** Today + 3 days

Keeps the rep accountable through conversion, not just up to it.

### Reports (4)

All reports feed the GTM Operations dashboard:

| Report | Description |
|---|---|
| `Leads_By_Segment` | Lead count and avg score grouped by GTM Segment |
| `Leads_By_ICP_Fit` | Distribution of leads by ICP Fit rating |
| `Queue_Depth_By_Owner` | Open lead count per rep/queue |
| `SLA_Breach_Tasks` | Open SLA breach tasks by owner |

### Dashboard

Four-component GTM Operations dashboard surfacing pipeline health at a glance:

- Pipeline by GTM Segment (bar)
- ICP Fit Breakdown (donut)
- Open Lead Queue Depth (bar)
- SLA Breach Alerts (bar)

### Permission Set

`DOOM_Sales_Rep` — read access to Leads, scoped to prevent reps from deleting or modifying records outside their workflow.

---

## Project Structure

```
force-app/main/default/
├── objects/Lead/fields/     # 7 custom fields
├── assignmentRules/         # Lead routing (6 rules)
├── flows/                   # SLA Tier 1 breach alert
├── triggers/                # Post-conversion follow-up
├── classes/                 # LeadTriggerHandler + test class
├── queues/                  # Mid-Market, Strategic, Unassigned
├── reports/DOOM_Inc_Reports/ # 4 operational reports
├── dashboards/DOOM_Inc_GTM_Ops/ # GTM Operations dashboard
└── permissionsets/          # DOOM_Sales_Rep
scripts/apex/
└── seed_leads.apex          # 20 dummy leads covering all routing paths
```

---

## Why I Built This

I've spent 5+ years working inside GTM motions — Cloudflare BDR, Pave SDR. I know where these systems break because I've felt it firsthand: leads routed to the wrong rep, Tier 1 inbounds sitting cold for 6 hours, no visibility into queue depth, conversion with zero handoff.

This project is my attempt to build the thing I always wished existed. It's not a tutorial follow-along — it reflects actual decisions I'd make standing up a Salesforce org for a real Series B security SaaS.

---

## How to Deploy

Prerequisites: [Salesforce CLI](https://developer.salesforce.com/tools/salesforcecli) + a Developer Edition org.

```bash
# Authenticate
sf org login web --alias devorg

# Deploy all metadata
sf project deploy start --source-dir force-app --target-org devorg

# Seed dummy leads (runs anonymous Apex)
sf apex run --file scripts/apex/seed_leads.apex --target-org devorg
```

After deploy, activate the **DOOM Inc Lead Routing** assignment rule in Setup → Lead Assignment Rules.

---

## Stack

- **Salesforce DX** (SFDX project structure)
- **Apex** (trigger + handler + test class)
- **Flow Builder** (record-triggered automation)
- **SOQL** (report data)
- **VS Code** + Salesforce Extensions

---

*Built by [Henry Marble](https://linkedin.com/in/henry-marble) as part of a portfolio targeting GTM Engineering / Revenue Operations roles.*
