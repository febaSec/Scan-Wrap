#!/bin/bash
find_subdomains() {
	local target="$1"
	subfinder -d "$target" -silent
}

#find_subdomains "google.com"

check_status() {
    local subdomain="$1"

    httpx -u "$subdomain" \
        -follow-redirects -silent -json \
    | while read -r line; do

        [[ -z "$line" ]] && continue

        local url=$(echo "$line" | jq -r '.url // empty')
        local code=$(echo "$line" | jq -r '.status_code // "000"')
        local server=$(echo "$line" | jq -r '.webserver // "Unknown"')

        echo  "$code - ${url:-$subdomain} - $server"
    done
}
#check_status "google.com"

worker() {
	local sub="$1"
	check_status "$sub" >> "$TEMP_FILE"
}

create_report() {
	while IFS=" - " read -r code url server; do
		local timestamp=$(date '+%Y-%m-%d_%H:%M:%S')

		if [[ "$code" == "000" ]]; then
			echo -e "${GRAY}[DEAD] $url${NC}"
			continue
		fi

		if [[ "$code" == "200" ]]; then
			# check for server header
			if [[ "$server" == *"Apache"* || "$server" == *"api"* ]]; then
				echo -e "${RED}[CRITICAL]${NC} $url (Code: $code, Srv: $server)"
				echo "[LIVE] $url - [CRITICAL] Srv: $server - $timestamp" >> "${FILE_NAME:-scan_result.log}"
			else
				echo -e "${GREEN}[SAFE]${NC} ${url:-somelink} (Code: $code)"
				echo "[LIVE] $url - [SAFE] - $timestamp" >> "${FILE_NAME:-scan_result.log}"
			fi
		fi
	done
}
