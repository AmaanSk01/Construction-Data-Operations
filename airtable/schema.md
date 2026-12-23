# Airtable Base Blueprint — Relational Schema

> Build-ready blueprint with simulated/demo data. No live Airtable base is claimed; recreate these tables, fields and links in Airtable to implement it.

## Entity relationships
```text
Projects 1─* Tasks
Projects 1─* Budget Lines *─1 Vendors
Projects 1─* Procurement *─1 Vendors, *─1 Budget Lines
Projects 1─* Site Logs
Projects 1─* RFIs
Projects 1─* Approvals *─1 Budget Lines
Projects 1─* Documents
```

## Tables
### 1. Projects
Project Name (primary), Project Code, Country (India/USA/Argentina), City, Status, Start Date, Target Completion, Budget, Actual Spend (rollup), Earned Value, Planned Value, CPI (formula), SPI (formula), RAG Status (formula), Project Manager.

### 2. Tasks
Task Name, Project (link), Owner, Status, Priority, Start Date, Due Date, % Complete, Depends On (link to Tasks), Milestone (checkbox).

### 3. Budget Lines
Budget Line, Project (link), Category (Structure/Finishes/MEP/External/Labour), Planned Cost, Committed Cost, Actual Cost, Variance (formula), Vendor (link).

### 4. Procurement
PO Number, Project (link), Vendor (link), Budget Line (link), Item, Quantity, Unit Cost, Total (formula), Order Date, Required Date, Delivery Date, Lead Time Days, Status.

### 5. Site Logs
Log Date, Project (link), Site Engineer, Labour Count, Work Completed, Weather, Safety Incidents, Photos (attachments), Notes.

### 6. Vendors
Vendor Name, Trade, Country, Contact Email, Phone, Payment Terms, Rating (1-5), Active (checkbox).

### 7. RFIs
RFI Number, Project (link), Subject, Raised By, Date Raised, Due Date, Status, Priority, Age Days (formula), Response.

### 8. Approvals
Approval Title, Project (link), Budget Line (link), Type (Change Order/Payment/Design), Amount, Requested By, Approver, Status, Requested Date, Decision Date, Ageing Hours (formula).

### 9. Documents
Document Name, Project (link), Type (Drawing/Contract/Permit/Report), Version, Status, File (attachment), Uploaded By, Upload Date.

## Views and interfaces
- Executives: portfolio RAG, CPI/SPI, budget roll-up by country
- Project Managers: tasks due this week, open RFIs, pending approvals
- Site Engineers: today's site log form, task updates
- Procurement: POs by delivery date, lead-time risk
- Finance: budget lines by variance, committed vs actual

## Governance
Mandatory fields on creation, controlled status vocabularies, created/modified audit fields on every table, least-privilege interface access by role, weekly data-quality review (missing logs, stale RFIs, unlinked records).
