#!/usr/bin/env bash
TEMP_FILE=$(mktemp)
# SECURITY CHECKS
set -eou pipefail
trap 'echo "Error in the line $LINENO"' ERR
trap 'rm -f "$TEMP_FILE" 2>/dev/null' EXIT

# CONNECT SOURCES
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "${SCRIPT_DIR}/src/colors.sh"
source "${SCRIPT_DIR}/lib/domain_utils.sh"
source "${SCRIPT_DIR}/src/dependencies.sh"

# DEPENDENCIES
dependencies

# GETOPS
while getopts "t:p:o:h"	 opt; do
	case "${opt}" in
	   t) scan_target="${OPTARG}" ;;
	   p) readonly MAX_THREADS="${OPTARG}" ;;
	   o) readonly FILE_NAME="${OPTARG}" ;;
	   h) echo -e "Usage: $0 -t <domain.name> [-p] [-o]"; echo -e "\nOPTIONS:\n[-t]      input domain name.\
		\n[-p]      input threads count (by default: 3)\n[-o]      specify output file (by default: scaner_wrap_result.log)"; exit 0 ;;
	   *) echo -e "Unknown option. Use -h for help."; exit 1 ;;
	esac
done
[[ "${scan_target:-none}" == "none" ]] && { echo -e "Error: Missing required argument -t.";\
echo -e "Use $0 -h for instruction"; exit 1; }
if [[ ! "${MAX_THREADS:-3}" =~ ^[0-9]+$ ]]; then
	echo -e "Error: Argument -p must be a number."
	exit 2
fi

# MAIN
> "$TEMP_FILE"
while read -r sub || [[ -n "$sub" ]]; do
	[[ -z "$sub" ]] && continue
	worker "$sub" &
	if (( $(jobs -pr | wc -l) >= $MAX_THREADS )); then
		wait -n
	fi
done < <(find_subdomains "${scan_target}")
wait

create_report < "$TEMP_FILE"









