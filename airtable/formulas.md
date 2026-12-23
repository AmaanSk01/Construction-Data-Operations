# Airtable Formulas and Automation Recipes

> Blueprint for a simulated/demo base. No live Airtable base is claimed.

## Formulas
```text
Projects.Budget Remaining = {Budget} - {Actual Spend}
Projects.Budget Used %    = IF({Budget}=0, BLANK(), {Actual Spend}/{Budget})
Projects.CPI              = IF({Actual Cost}=0, BLANK(), {Earned Value}/{Actual Cost})
Projects.SPI              = IF({Planned Value}=0, BLANK(), {Earned Value}/{Planned Value})
Projects.RAG Status       = IF(OR({CPI}<0.95,{SPI}<0.90),"Red",IF(OR({CPI}<1,{SPI}<1),"Amber","Green"))
Tasks.Overdue             = AND({Status}!="Done", {Due Date}<TODAY())
Budget Lines.Variance     = {Planned Cost} - {Actual Cost}
Budget Lines.Variance %   = IF({Planned Cost}=0, BLANK(), {Variance}/{Planned Cost})
Procurement.Total         = {Quantity} * {Unit Cost}
Procurement.Days To Deliver = DATETIME_DIFF({Delivery Date}, TODAY(), 'days')
RFIs.Age Days             = DATETIME_DIFF(TODAY(), {Date Raised}, 'days')
Approvals.Ageing Hours    = DATETIME_DIFF(NOW(), {Requested Date}, 'hours')
```

## Rollups and lookups
- Projects.Actual Spend: rollup of Budget Lines.Actual Cost (SUM)
- Projects.Open RFIs: rollup of RFIs where Status is not Closed (COUNT)
- Projects.Task Completion: rollup of Tasks.% Complete (AVERAGE)
- Procurement.Project Country: lookup from linked Project

## Automation recipes
| Trigger | Condition | Action |
|---|---|---|
| Record matches conditions | RFI Age Days > 7 and Status = Open | Notify project manager |
| Record matches conditions | RFI Age Days > 14 | Escalate into executive digest |
| Record matches conditions | Approval Ageing Hours > 48 and Status = Pending | Remind approver |
| At scheduled time (daily) | Procurement delivery within lead-time buffer | Alert procurement lead |
| At scheduled time (18:00) | No Site Log for today | Prompt site engineer |
| At scheduled time (Mon 08:00) | Always | Send executive summary: RAG changes, CPI/SPI, top risks |
| Record created | New Document uploaded | Notify project team, set version status |

## JavaScript sample (Airtable scripting / dashboard)
```javascript
const rag = (cpi, spi) => cpi < 0.95 || spi < 0.90 ? 'Red' : (cpi < 1 || spi < 1 ? 'Amber' : 'Green');
const delayCost = (days, dailyOverhead, escalation = 0) => days * dailyOverhead + escalation;
console.log(rag(0.91, 0.88), delayCost(30, 45000));
```
