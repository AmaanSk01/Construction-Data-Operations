-- BuildCore: Construction Data Operations (simulated demo data)
-- SQL mirror of the Airtable blueprint for a future custom platform.

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  name VARCHAR(160) NOT NULL,
  country VARCHAR(60) NOT NULL,
  budget NUMERIC(16,2) NOT NULL,
  earned_value NUMERIC(16,2) DEFAULT 0,
  planned_value NUMERIC(16,2) DEFAULT 0,
  actual_cost NUMERIC(16,2) DEFAULT 0,
  target_completion DATE
);

CREATE TABLE budget_lines (
  budget_line_id SERIAL PRIMARY KEY,
  project_id INT REFERENCES projects(project_id),
  category VARCHAR(80),
  planned_cost NUMERIC(16,2),
  actual_cost NUMERIC(16,2)
);

CREATE TABLE rfis (
  rfi_id SERIAL PRIMARY KEY,
  project_id INT REFERENCES projects(project_id),
  subject VARCHAR(240),
  status VARCHAR(30),
  date_raised DATE
);

-- Executive dashboard: CPI, SPI and RAG per project
SELECT name, country, budget,
  ROUND(earned_value / NULLIF(actual_cost,0), 2) AS cpi,
  ROUND(earned_value / NULLIF(planned_value,0), 2) AS spi,
  CASE
    WHEN earned_value / NULLIF(actual_cost,0) < 0.95
      OR earned_value / NULLIF(planned_value,0) < 0.90 THEN 'Red'
    WHEN earned_value / NULLIF(actual_cost,0) < 1
      OR earned_value / NULLIF(planned_value,0) < 1 THEN 'Amber'
    ELSE 'Green'
  END AS rag_status
FROM projects
ORDER BY country, name;

-- Budget variance by project
SELECT p.name, SUM(b.planned_cost) AS planned,
       SUM(b.actual_cost) AS actual,
       SUM(b.planned_cost - b.actual_cost) AS variance
FROM projects p
JOIN budget_lines b ON b.project_id = p.project_id
GROUP BY p.name
ORDER BY variance;

-- Overdue RFIs (open more than 7 days)
SELECT r.rfi_id, p.name, r.subject, CURRENT_DATE - r.date_raised AS age_days
FROM rfis r
JOIN projects p ON p.project_id = r.project_id
WHERE r.status <> 'Closed' AND CURRENT_DATE - r.date_raised > 7
ORDER BY age_days DESC;
