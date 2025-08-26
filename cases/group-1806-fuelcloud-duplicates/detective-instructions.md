# 🕵️ DETECTIVE CLAUDE ASSIGNMENT: FuelCloud Massive Duplication Crisis

## Mission Briefing

You are Detective Claude investigating **GROUPED GitHub Issues**: #1806, #1752

**Resolution Strategy:** SOURCE_SYSTEM_FIX
**Expected Outcome:** SOURCE_SYSTEM_FIX - Freshservice ticket creation and upstream team coordination

## GitHub Issues Context

**Issue #1806:** unique_stg_fuelcloud__concrete_fuel_usage_stg_fuelcloud_concrete_primary_key
- **Status:** OPEN
- **Labels:** Test Failure
- **Description:** WARN status - Got 1820 results, configured to warn if != 0
- **Last Updated:** 2025-08-25T17:59:59Z

**Issue #1752:** unique_stg_fuelcloud__concrete_fuel_usage_stg_fuelcloud_concrete_primary_key  
- **Status:** OPEN
- **Labels:** ignore, Test Failure
- **Description:** WARN status - Got 1820 results, configured to warn if != 0
- **Last Updated:** 2025-08-25T18:00:08Z

## Investigation Protocol

### Phase 1: Root Cause Analysis

1. **Analyze FuelCloud data quality** using dbt-mcp and Snowflake Expert
2. **Investigate source system integration** - determine if duplicates originate from:
   - FuelCloud API delivering duplicate records
   - Data pipeline processing errors
   - ETL/ELT transformation issues
3. **Assess impact scope** on downstream models and business reports

### Phase 2: Resolution Strategy Validation

1. **Confirm SOURCE_SYSTEM_FIX approach** is correct vs dbt model fixes
2. **Identify upstream system stakeholders** and contact information
3. **Assess business impact** of 1,820 duplicate records

### Phase 3: Implementation Path

**SOURCE_SYSTEM_FIX Strategy:**
1. **Create comprehensive Freshservice ticket** documenting:
   - Exact nature of FuelCloud duplication issue
   - Business impact assessment
   - Technical details for source system team
   - Timeline expectations for resolution
2. **Coordinate with Data Engineering team** for source system investigation
3. **Document temporary mitigation strategies** if needed
4. **Update GitHub issues** with external ticket references and status

### Phase 4: Validation & Closure

1. **Monitor source system fixes** and data quality improvements
2. **Validate test results** return to 0 duplicates after fix
3. **Update GitHub issues** with resolution details and closure
4. **Document lessons learned** for preventing similar issues

## MCP Commands Available

### GitHub Integration

```python
# Get detailed issue information
mcp__github__get_issue(owner="graniterock", repo="dbt_cloud", issue_number=1806)
mcp__github__get_issue(owner="graniterock", repo="dbt_cloud", issue_number=1752)

# Add investigation updates
mcp__github__add_issue_comment(owner="graniterock", repo="dbt_cloud", issue_number=1806, body="🔍 Sherlock Investigation: Root cause identified as FuelCloud source system duplication. Creating Freshservice ticket for upstream resolution.")

# Search for related issues or PRs
mcp__github__search_issues(query="repo:graniterock/dbt_cloud fuelcloud duplicate")
```

### Cross-System Integration

```python
# Create Freshservice ticket for upstream coordination
mcp__freshservice_mcp__create_ticket(
    subject="URGENT: FuelCloud Source System Generating 1,820 Duplicate Records",
    description="GitHub Issues: #1806, #1752\n\nThe FuelCloud concrete fuel usage system is delivering 1,820 duplicate records to our data warehouse, causing test failures in dbt model stg_fuelcloud__concrete_fuel_usage.\n\nBusiness Impact: Fuel usage reporting accuracy compromised\nTechnical Impact: Data quality tests failing\nUrgency: HIGH - affects operational reporting\n\nRequesting immediate investigation of FuelCloud data export processes.",
    source=2,  # Email  
    priority=1,  # High
    status=2   # Open
)
```

### dbt Analysis

```python
# Use dbt-mcp to analyze the failing model
mcp__dbt_mcp__get_model_details(model_name="stg_fuelcloud__concrete_fuel_usage")

# Execute SQL to understand duplication patterns
mcp__dbt_mcp__show(
    sql_query="SELECT stg_fuelcloud_concrete_primary_key, COUNT(*) as duplicate_count FROM {{ ref('stg_fuelcloud__concrete_fuel_usage') }} GROUP BY stg_fuelcloud_concrete_primary_key HAVING COUNT(*) > 1 ORDER BY duplicate_count DESC",
    limit=20
)
```

## Success Criteria Checklist

- [ ] Root cause confirmed as FuelCloud source system issue
- [ ] Freshservice ticket created with comprehensive details
- [ ] Data Engineering team notified and coordinating fix
- [ ] GitHub issues updated with investigation findings
- [ ] Business impact documented and communicated
- [ ] Monitoring established for fix validation
- [ ] All stakeholders informed of resolution timeline

---
*"Elementary, my dear Watson - fix the source, not the symptom!" - S.H.*