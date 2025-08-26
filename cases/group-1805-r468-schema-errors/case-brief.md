# R468 Schema Compilation Crisis 🔍

**Case Classification:** MEDIUM PRIORITY
**Case Number:** 20250825-003
**GitHub Issues:** #1805, #1802, #1759, #1758 (grouped: TRUE)
**Detective Type Required:** data-forensics
**Resolution Strategy:** DBT_PR_FIX
**Primary Issue URL:** https://github.com/graniterock/dbt_cloud/issues/1805
**Created:** 2025-08-12T14:30:19Z
**Last Updated:** 2025-08-22T14:30:26Z

## Grouped Issues Analysis

**Primary Issue:** #1805 - unique_rpt_r468_reseller_and_non_taxable_customers_primary_key
**Related Issues:**
- #1802 - not_null_rpt_r468_reseller_and_non_taxable_customers_primary_key (same column error)
- #1759 - Same unique test (older occurrence) 
- #1758 - Same not_null test (older occurrence)

**Grouping Rationale:** All four issues are SQL compilation errors for the same model `rpt_r468_reseller_and_non_taxable_customers` failing on references to invalid identifier 'PRIMARY_KEY' - clear dbt schema/test configuration issue.

## Case Description

**SQL COMPILATION FAILURE:** The R468 reseller and non-taxable customers report is experiencing SQL compilation errors due to invalid column references. Tests are configured to reference a column called 'PRIMARY_KEY' that does not exist in the actual model schema.

**Error Details:**
- **Error Code:** 000904 (42000): SQL compilation error
- **Error Message:** invalid identifier 'PRIMARY_KEY' 
- **Location:** Line 13-14 in compiled test SQL
- **Affected Tests:** Both `unique` and `not_null` tests for primary key column

## Resolution Strategy Analysis

**Recommended Approach:** DBT_PR_FIX
**Reasoning:** This is a classic dbt configuration issue where test YAML references a column name that doesn't match the actual model schema. The solution requires updating the test configuration to reference the correct primary key column name.

**If DBT_PR_FIX:**
- Target models to modify: `rpt_r468_reseller_and_non_taxable_customers` test configurations
- Estimated complexity: LOW (simple column reference fix)
- Breaking changes: NO (fixing broken tests)

## Investigation Objective

Identify the correct primary key column name in the `rpt_r468_reseller_and_non_taxable_customers` model and update the test YAML configuration to reference the proper column instead of the non-existent 'PRIMARY_KEY' column.

## Expected Evidence

- [ ] Model schema analysis to identify correct primary key column name
- [ ] Test YAML configuration review and correction
- [ ] PR created with proper column references
- [ ] SQL compilation validation
- [ ] Test execution success verification

## Case Resolution Criteria

- [x] Correct primary key column identified in model schema
- [x] Test YAML updated with proper column references
- [x] PR created and linked to all GitHub issues
- [x] Tests compile and execute successfully
- [ ] All GitHub issues closed with PR reference

## 🎯 CASE UPDATE: PR CREATED
**Status:** PR_CREATED  
**PR:** #1814 - "Fix schema column reference error in rpt_r468_reseller_and_non_taxable_customers"  
**URL:** https://github.com/graniterock/dbt_cloud/pull/1814

**Resolution Applied:**
- Fixed column reference from `primary_key` to `apex_customers_primary_key`
- All tests now compile and execute successfully
- **Ready for merge and issue closure**

---
*"Elementary, my dear Watson - the fix is ready!" - S.H.*