# BuildCore — Construction Data Operations Project

**By Amaan Shaikh** · Airtable-ready construction data operations blueprint and executive dashboard, tailored to a Data Systems Engineer — Construction Operations role.

> **Simulated demo data.** All projects, budgets, vendors and metrics in this repository are fictional and created for portfolio demonstration. No real employer or client data is used, and no live Airtable base is claimed — this is a build-ready blueprint that can be recreated in Airtable.

## Overview
BuildCore shows how a construction firm can replace scattered spreadsheets with one linked operational system: an executive dashboard for budget, schedule, CPI/SPI and RAG health across **6 simulated luxury projects in India, the USA and Argentina**, backed by a relational Airtable base, automations, role-based interfaces and a roadmap to a custom platform.

## Executive dashboard (simulated)
| Project | Country | Budget | Spent | Progress | CPI | SPI | RAG |
|---|---|---:|---:|---:|---:|---:|---|
| Azure Bay Villas | India | ₹420 Cr | ₹268 Cr | 64% | 1.04 | 0.97 | Amber |
| Meridian Heights | India | ₹310 Cr | ₹171 Cr | 55% | 1.08 | 1.02 | Green |
| Palm Crown Residences | USA | $185M | $121M | 63% | 0.96 | 0.92 | Amber |
| Hudson Sky Penthouses | USA | $240M | $118M | 49% | 1.01 | 1.05 | Green |
| Recoleta Grand Suites | Argentina | $92M | $64M | 66% | 0.91 | 0.88 | Red |
| Puerto Madero Towers | Argentina | $130M | $57M | 44% | 1.06 | 0.99 | Green |

CPI = Earned Value / Actual Cost · SPI = Earned Value / Planned Value · RAG combines CPI, SPI, overdue RFIs and approval ageing.

## Features
- Executive dashboard: budget vs actual, schedule variance, CPI/SPI, RAG, country roll-ups
- 9 linked Airtable tables with lookups, rollups and formulas (see `airtable/schema.md`)
- Automation recipes: overdue RFI alerts, approval reminders, procurement lead-time warnings, weekly executive digest
- Role interfaces for Executives, Project Managers, Site Engineers, Procurement and Finance
- Delay-cost simulator (Python) and SQL analytics samples
- Data governance: naming standards, required fields, audit fields, access control
- Roadmap from Airtable MVP to a custom platform, plus a 30-60-90 day plan

## Airtable base blueprint — 9 linked tables
| Table | Purpose | Key links |
|---|---|---|
| Projects | Master record, budget, dates, RAG | Tasks, Budget Lines, Site Logs |
| Tasks | Schedule, owner, dependencies, % complete | Projects |
| Budget Lines | Planned vs committed vs actual cost | Projects, Vendors |
| Procurement | Purchase orders, lead times, delivery status | Projects, Vendors, Budget Lines |
| Site Logs | Daily progress, labour, weather, safety | Projects |
| Vendors | Supplier master, ratings, payment terms | Procurement, Budget Lines |
| RFIs | Requests for information, ageing, priority | Projects |
| Approvals | Change orders and sign-off workflow | Projects, Budget Lines |
| Documents | Drawings, contracts, permits, versions | Projects |

## Example Airtable formulas
```text
Budget Remaining = {Budget} - {Actual Spend}
CPI = IF({Actual Cost}=0, BLANK(), {Earned Value}/{Actual Cost})
RAG Status = IF(OR({CPI}<0.95,{SPI}<0.90),"Red",IF(OR({CPI}<1,{SPI}<1),"Amber","Green"))
RFI Age (days) = DATETIME_DIFF(TODAY(), {Date Raised}, 'days')
```
Full set in `airtable/formulas.md`.

## Automation recipes
1. RFI open > 7 days → notify project manager; > 14 days → escalate to executive digest.
2. Approval pending > 48 hours → reminder to approver with link to record.
3. Procurement delivery date within lead-time buffer → alert procurement lead.
4. Site log missing by 18:00 → prompt site engineer.
5. Every Monday 08:00 → executive summary (RAG changes, CPI/SPI, top risks).

## Repository structure
```text
dashboard/index.html                  Executive dashboard summary (static demo)
airtable/schema.md                    Relational schema for the 9 tables
airtable/formulas.md                  Airtable formulas and automations
sql/construction_operations.sql       SQL schema and analytics queries
python/construction_operations.py     CPI/SPI, RAG and delay-cost simulator
```

## Tech stack
Airtable (blueprint) · HTML/CSS/JavaScript · Python · SQL · GitHub

## 30-60-90 plan
- **Days 1-30:** Audit current spreadsheets, agree data standards, build Airtable MVP with the 9 tables.
- **Days 31-60:** Automations, role interfaces, executive dashboard, team training and data-quality checks.
- **Days 61-90:** KPI refinement, integrations (accounting, document storage), custom-platform roadmap and business case.

## Roadmap: Airtable to custom platform
Phase 1 Airtable MVP → Phase 2 API integrations and BI reporting → Phase 3 custom web app (PostgreSQL + API + role-based UI) once volume, permissions or offline site capture outgrow Airtable.

## Data governance
Single source of truth per entity, mandatory fields, controlled vocabularies (status/RAG), created/modified audit fields, least-privilege access by role, weekly data-quality review.

---
*Portfolio project by Amaan Shaikh. Simulated data only.*
