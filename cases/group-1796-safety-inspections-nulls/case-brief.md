# Safety Inspections Massive Null Crisis 🔍

**Case Classification:** HIGH PRIORITY
**Case Number:** 20250825-002
**GitHub Issues:** #1796, #1731 (grouped: TRUE)
**Detective Type Required:** data-forensics
**Resolution Strategy:** SOURCE_SYSTEM_FIX
**Primary Issue URL:** https://github.com/graniterock/dbt_cloud/issues/1796
**Created:** 2025-08-12T14:30:14Z
**Last Updated:** 2025-08-23T14:30:17Z

## Grouped Issues Analysis

**Primary Issue:** #1796 - rpt_safety_inspections (13,531 null values across 5 tests)
**Related Issues:**
- #1731 - Same model (746 null values across 5 tests - earlier occurrence)

**Grouping Rationale:** Both issues affect the same `rpt_safety_inspections` model with massive null value failures across identical test columns. Issue #1796 shows **18x escalation** from 746 to 13,531 null values, indicating deteriorating data quality.

## Case Description

**MASSIVE NULL VALUE CRISIS:** The safety inspections report is experiencing **13,531 null values** across 5 critical business columns, representing a **1,800% increase** from previous 746 null values. This indicates severe degradation in source system data integration.

**Failing Tests (Current State):**
1. `not_null_rpt_safety_inspections_hj_job_id_guid` - 13,531 nulls
2. `not_null_rpt_safety_inspections_hj_master_job_id_guid` - 13,531 nulls  
3. `not_null_rpt_safety_inspections_inspection_business_unit_code` - 13,501 nulls
4. `not_null_rpt_safety_inspections_inspection_master_job_id_guid` - 13,501 nulls
5. `not_null_rpt_safety_inspections_inspection_recorder_id_guid` - 13,501 nulls

**Run Details:**
- **Run ID:** 421692048
- **Executed:** 2025-08-12T11:22:04Z
- **Run Link:** https://cloud.getdbt.com/deploy/2672/projects/4991/runs/421692048/

## Resolution Strategy Analysis

**Recommended Approach:** SOURCE_SYSTEM_FIX
**Reasoning:** The massive scale (13,531 records) and dramatic escalation (18x increase) indicates this is a source system integration failure, not a dbt transformation issue. The null values suggest broken joins or missing source data.

**If SOURCE_SYSTEM_FIX:**
- Upstream systems: Safety inspection systems (likely multiple sources being joined)
- Contact team: Safety Data Management / ERP Integration Team
- Freshservice category: Data Quality - Critical Safety System Integration

## GitHub Integration

- **Repository:** graniterock/dbt_cloud
- **Primary Issue:** #1796
- **All Issues:** 1796, 1731
- **Status Tracking:** Case resolved when all related issues are closed

## Investigation Objective

Investigate the catastrophic failure in safety inspection data integration causing massive null values in business-critical safety reporting. This impacts regulatory compliance and safety management - immediate escalation to safety data owners required.

## Expected Evidence

- [ ] Root cause analysis of safety system data integration failure
- [ ] Source system connectivity and data flow assessment
- [ ] Business impact analysis for safety compliance reporting
- [ ] Freshservice ticket created for urgent safety team coordination
- [ ] Safety data owners engaged for immediate remediation
- [ ] Regulatory compliance impact assessment

## Case Resolution Criteria

- [ ] Root cause in safety system integrations identified
- [ ] Freshservice ticket created with HIGH priority for safety systems
- [ ] Safety data management team actively engaged
- [ ] Source data integration restored
- [ ] All 5 not_null tests passing consistently
- [ ] GitHub issues updated and closed
- [ ] Safety compliance reporting validated
- [ ] Monitoring established to prevent future degradation

---
*"The game is afoot - and safety depends on it!" - S.H.*