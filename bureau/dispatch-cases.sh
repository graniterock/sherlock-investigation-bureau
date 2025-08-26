#!/bin/bash

# 🔍 Sherlock Holmes Investigation Bureau - Case Dispatch System
# Generates investigation cases from live GitHub issues using Claude command

set -e

SHERLOCK_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BASE_DIR="$(cd "$SHERLOCK_DIR/.." && pwd)"

# Victorian detective styling
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m'

print_header() {
    echo -e "${PURPLE}"
    echo "🔍 SHERLOCK HOLMES INVESTIGATION BUREAU 🔍"
    echo "═══════════════════════════════════════════"
    echo "         Case Dispatch Department"
    echo "    Live GitHub Issue Investigation System"
    echo "═══════════════════════════════════════════"
    echo -e "${NC}"
}

print_usage() {
    echo "Usage: $0 [options]"
    echo ""
    echo "Options:"
    echo "  --sync       Sync with existing cases and GitHub updates"
    echo "  --list       List all tracked cases and their status"
    echo "  --status     Show case status summary"
    echo "  --help       Show this help message"
    echo ""
    echo "Examples:"
    echo "  $0           # Full case dispatch from GitHub issues"
    echo "  $0 --sync    # Sync existing cases with GitHub updates"  
    echo "  $0 --list    # List all cases and their GitHub status"
    echo ""
    echo "This script uses the Claude command system to dispatch GitHub issues"
    echo "to the Sherlock investigation bureau with intelligent grouping and"
    echo "resolution strategy planning."
}

check_claude_command() {
    local claude_command="$BASE_DIR/.claude/commands/sherlock-dispatch.md"
    
    if [[ ! -f "$claude_command" ]]; then
        echo -e "${RED}❌ Claude command not found: $claude_command${NC}"
        echo -e "${YELLOW}💡 The Sherlock dispatch command should be available${NC}"
        exit 1
    fi
    
    echo -e "${GREEN}✅ Claude command found and ready${NC}"
}

run_claude_dispatch() {
    local mode="${1:-full}"
    
    echo -e "${BLUE}🤖 Invoking Claude dispatch command...${NC}"
    echo -e "${CYAN}Command: sherlock-dispatch.md${NC}"
    echo -e "${CYAN}Mode: $mode dispatch${NC}"
    echo ""
    
    # Change to base directory for Claude command execution
    cd "$BASE_DIR"
    
    case "$mode" in
        "sync")
            echo -e "${YELLOW}📄 Claude Task: Sync existing cases with GitHub updates${NC}"
            echo "Claude, please execute the sherlock-dispatch command with focus on:"
            echo "- Syncing existing cases with current GitHub issue status"
            echo "- Updating case files with new information"  
            echo "- Maintaining case continuity and progress"
            echo "- Updating resolution artifacts (PRs, tickets, status)"
            echo ""
            ;;
        "list")
            if [[ -f "$SHERLOCK_DIR/case-registry.json" ]]; then
                echo -e "${BLUE}📋 Case Registry Status${NC}"
                echo ""
                
                local last_sync=$(jq -r '.last_sync // "Never"' "$SHERLOCK_DIR/case-registry.json" 2>/dev/null || echo "Never")
                echo -e "${CYAN}Last GitHub Sync: $last_sync${NC}"
                echo ""
                
                echo -e "${YELLOW}Active Cases:${NC}"
                jq -r '.cases | to_entries[] | "\(.key): \(.value.priority) priority, \(.value.all_issue_numbers | length) issue(s)"' \
                    "$SHERLOCK_DIR/case-registry.json" 2>/dev/null | \
                    while IFS= read -r line; do
                        echo -e "${GREEN}  $line${NC}"
                    done || echo -e "${YELLOW}  No cases found${NC}"
                
                echo ""
                local total_cases=$(jq '.cases | length' "$SHERLOCK_DIR/case-registry.json" 2>/dev/null || echo "0")
                echo -e "${CYAN}Total Cases: $total_cases${NC}"
            else
                echo -e "${YELLOW}📋 No case registry found. Run dispatch first.${NC}"
            fi
            return 0
            ;;
        "status")
            if [[ -f "$SHERLOCK_DIR/case-registry.json" ]]; then
                echo -e "${BLUE}📊 Case Registry Status${NC}"
                
                local total=$(jq '.cases | length' "$SHERLOCK_DIR/case-registry.json" 2>/dev/null || echo "0")
                local active=$(jq '.cases | to_entries | map(select(.value.status == "active")) | length' "$SHERLOCK_DIR/case-registry.json" 2>/dev/null || echo "0")
                local resolved=$(jq '.cases | to_entries | map(select(.value.status == "resolved")) | length' "$SHERLOCK_DIR/case-registry.json" 2>/dev/null || echo "0")
                local last_sync=$(jq -r '.last_sync // "Never"' "$SHERLOCK_DIR/case-registry.json" 2>/dev/null || echo "Never")
                
                echo "Total Cases: $total"
                echo "Active Cases: $active"  
                echo "Resolved Cases: $resolved"
                echo "Last Sync: $last_sync"
            else
                echo -e "${YELLOW}No case registry found${NC}"
            fi
            return 0
            ;;
        *)
            echo -e "${YELLOW}📄 Claude Task: Full GitHub issue dispatch${NC}"
            echo "Claude, please execute the sherlock-dispatch command to:"
            echo "- Fetch all open GitHub issues from graniterock/dbt_cloud"
            echo "- Group related issues intelligently"
            echo "- Determine resolution strategies (PR vs source system fixes)"  
            echo "- Create/update Sherlock investigation cases"
            echo "- Generate comprehensive case registry and coordination hub"
            echo ""
            ;;
    esac
    
    echo -e "${PURPLE}═══════════════════════════════════════════${NC}"
    echo -e "${BLUE}🔍 CLAUDE: Please execute sherlock-dispatch command${NC}"
    echo -e "${PURPLE}═══════════════════════════════════════════${NC}"
    echo ""
    echo "The Claude command will handle:"
    echo "✓ GitHub MCP integration for issue fetching"
    echo "✓ Intelligent issue grouping and case creation"
    echo "✓ Resolution strategy analysis (PR vs system fixes)"
    echo "✓ Case file generation with comprehensive instructions"
    echo "✓ Registry tracking with full lifecycle management"
    echo ""
    echo -e "${YELLOW}🚀 After Claude completes the dispatch:${NC}"
    echo -e "${GREEN}   Next step: ./sherlock/bureau/deploy-detectives.sh${NC}"
    echo ""
}

# Main execution logic
case "${1:-}" in
    --sync)
        print_header
        check_claude_command
        run_claude_dispatch "sync"
        ;;
    --list)
        print_header
        run_claude_dispatch "list"
        ;;
    --status)
        print_header  
        run_claude_dispatch "status"
        ;;
    --help|-h)
        print_usage
        ;;
    "")
        print_header
        check_claude_command
        run_claude_dispatch "full"
        ;;
    *)
        echo -e "${RED}Unknown option: $1${NC}"
        print_usage
        exit 1
        ;;
esac