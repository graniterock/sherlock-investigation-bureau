#!/bin/bash

# 🕵️ Sherlock Holmes Investigation Bureau
# Detective Squad Deployment System
# 
# Deploys multiple Claude instances as specialized detectives
# Each detective opens in a new terminal with case-specific context

set -e

SHERLOCK_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CASES_DIR="$SHERLOCK_DIR/cases"
DRY_RUN=false

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
NC='\033[0m' # No Color

print_header() {
    echo -e "${BLUE}🔍 Sherlock Holmes Investigation Bureau${NC}"
    echo -e "${BLUE}Detective Squad Deployment System${NC}"
    echo ""
}

print_usage() {
    echo "Usage: $0 [options]"
    echo ""
    echo "Options:"
    echo "  --dry-run    Preview deployment without launching terminals"
    echo "  --help       Show this help message"
    echo ""
    echo "Example:"
    echo "  $0                    # Deploy all detectives"
    echo "  $0 --dry-run          # Preview deployment"
}

check_cases() {
    if [[ ! -d "$CASES_DIR" ]]; then
        echo -e "${RED}❌ Cases directory not found: $CASES_DIR${NC}"
        echo -e "${YELLOW}💡 Run './sherlock/bureau/dispatch-cases.sh' first${NC}"
        exit 1
    fi

    local case_count=$(find "$CASES_DIR" -name "case-brief.md" | wc -l | tr -d ' ')
    if [[ $case_count -eq 0 ]]; then
        echo -e "${RED}❌ No investigation cases found${NC}"
        echo -e "${YELLOW}💡 Run './sherlock/bureau/dispatch-cases.sh' first${NC}"
        exit 1
    fi

    echo -e "${GREEN}✅ Found $case_count investigation cases${NC}"
}

get_detective_type() {
    local case_dir="$1"
    local case_brief="$case_dir/case-brief.md"
    
    if [[ -f "$case_brief" ]]; then
        grep "Detective Type Required:" "$case_brief" | sed 's/.*Detective Type Required:\*\* *//' || echo "data-forensics"
    else
        echo "data-forensics"
    fi
}

get_case_priority() {
    local case_dir="$1"
    local case_brief="$case_dir/case-brief.md"
    
    if [[ -f "$case_brief" ]]; then
        grep "Case Classification:" "$case_brief" | sed 's/.*Case Classification:\*\* *//' | sed 's/ PRIORITY//' || echo "MEDIUM"
    else
        echo "MEDIUM"
    fi
}

get_case_title() {
    local case_dir="$1"
    local case_brief="$case_dir/case-brief.md"
    
    if [[ -f "$case_brief" ]]; then
        grep "Case:" "$case_brief" | sed 's/.*Case: *//' || basename "$case_dir"
    else
        basename "$case_dir"
    fi
}

launch_detective() {
    local case_dir="$1"
    local case_name=$(basename "$case_dir")
    local case_title=$(get_case_title "$case_dir")
    local detective_type=$(get_detective_type "$case_dir")
    local priority=$(get_case_priority "$case_dir")
    
    if [[ $DRY_RUN == true ]]; then
        echo -e "${PURPLE}🕵️  Would deploy: $case_title${NC}"
        echo -e "   Directory: $case_dir"
        echo -e "   Detective Type: $detective_type"
        echo -e "   Priority: $priority"
        echo ""
        return
    fi

    # Create deployment script for this case
    local deploy_script="/tmp/deploy-detective-$case_name.sh"
    
    cat > "$deploy_script" << EOF
#!/bin/bash

# Set working directory to case
cd "$case_dir"

# Clear screen and show case brief
clear
echo "🔍 Sherlock Holmes Investigation Bureau"
echo "Detective Deployment: $case_title"
echo "Priority: $priority | Type: $detective_type"
echo "========================================"
echo ""

# Show case brief
if [[ -f "case-brief.md" ]]; then
    echo "📋 CASE BRIEF:"
    cat case-brief.md
    echo ""
fi

# Show detective instructions
if [[ -f "detective-instructions.md" ]]; then
    echo "🕵️ DETECTIVE INSTRUCTIONS:"
    cat detective-instructions.md
    echo ""
fi

echo "🚀 Starting Claude investigation..."
echo "Working directory: $case_dir"
echo ""

# Launch Claude with case context
claude code
EOF

    chmod +x "$deploy_script"

    # Launch in new terminal window
    if [[ "$OSTYPE" == "darwin"* ]]; then
        # macOS
        osascript << EOF
tell application "Terminal"
    do script "bash '$deploy_script'; rm '$deploy_script'"
    set name of front window to "🕵️ Detective: $case_title"
end tell
EOF
    elif command -v gnome-terminal &> /dev/null; then
        # Linux with GNOME Terminal
        gnome-terminal --title="🕵️ Detective: $case_title" -- bash -c "bash '$deploy_script'; rm '$deploy_script'; bash"
    elif command -v xterm &> /dev/null; then
        # Linux with xterm
        xterm -title "🕵️ Detective: $case_title" -e "bash '$deploy_script'; rm '$deploy_script'; bash" &
    else
        echo -e "${YELLOW}⚠️  Cannot auto-launch terminal for $case_title${NC}"
        echo -e "   Manual deployment: cd '$case_dir' && claude code"
        rm "$deploy_script"
        return
    fi

    echo -e "${GREEN}🚀 Deployed detective for: $case_title${NC}"
}

deploy_squad() {
    echo -e "${BLUE}🕵️ Deploying Detective Squad...${NC}"
    echo ""
    
    local deployed=0
    local priority_order=("HIGH" "MEDIUM" "LOW")
    
    # Deploy in priority order
    for priority in "${priority_order[@]}"; do
        echo -e "${YELLOW}📋 Deploying $priority Priority Cases${NC}"
        
        for case_dir in "$CASES_DIR"/*/; do
            if [[ -d "$case_dir" && -f "$case_dir/case-brief.md" ]]; then
                local case_priority=$(get_case_priority "$case_dir")
                
                if [[ "$case_priority" == "$priority" ]]; then
                    launch_detective "$case_dir"
                    ((deployed++))
                    
                    # Small delay between deployments
                    if [[ $DRY_RUN == false ]]; then
                        sleep 2
                    fi
                fi
            fi
        done
        
        echo ""
    done
    
    if [[ $DRY_RUN == true ]]; then
        echo -e "${BLUE}📊 Deployment Preview Complete${NC}"
        echo -e "Would deploy: $deployed detectives"
    else
        echo -e "${GREEN}✅ Detective Squad Deployed${NC}"
        echo -e "Deployed: $deployed detectives"
        echo ""
        echo -e "${PURPLE}🔍 Investigation Status:${NC}"
        echo -e "   Monitor progress: ./sherlock/bureau/check-investigations.sh"
        echo -e "   Compile evidence: ./sherlock/bureau/compile-evidence.sh"
    fi
}

main() {
    # Parse command line arguments
    while [[ $# -gt 0 ]]; do
        case $1 in
            --dry-run)
                DRY_RUN=true
                shift
                ;;
            --help)
                print_usage
                exit 0
                ;;
            *)
                echo -e "${RED}Unknown option: $1${NC}"
                print_usage
                exit 1
                ;;
        esac
    done
    
    print_header
    check_cases
    deploy_squad
}

main "$@"