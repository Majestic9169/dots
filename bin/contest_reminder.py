#!/bin/python3

import requests
import subprocess
from datetime import datetime, timedelta, timezone

# --- CONFIGURATION ---
USERNAME = "subzcuber"
API_KEY = "bf200a08b96855c8ce00036193f81fdc119d866a"

# Platforms to monitor
RESOURCES = ["codeforces.com", "atcoder.jp", "codechef.com", "usaco.org", "leetcode.com", "cses.fi", "projecteuler.net"]
LOOKAHEAD_HOURS = 24 * 2

def send_notification(title, message):
    # -u critical ensures it stays on screen until dismissed (optional)
    # -t 10000 sets a 10-second timeout
    subprocess.run(['notify-send', "-u", "critical", title, message])

def fetch_contests():
    # Define IST Offset (UTC + 5:30)
    IST = timezone(timedelta(hours=5, minutes=30))
    
    now_utc = datetime.now(timezone.utc)
    limit_utc = now_utc + timedelta(hours=LOOKAHEAD_HOURS)
    
    url = "https://clist.by/api/v4/contest/"
    params = {
        "username": USERNAME,
        "api_key": API_KEY,
        "resource__in": ",".join(RESOURCES),
        "start__gte": now_utc.isoformat(),
        "start__lte": limit_utc.isoformat(),
        "order_by": "start"
    }

    try:
        response = requests.get(url, params=params)
        response.raise_for_status()
        data = response.json()
        
        contests = data.get('objects', [])
        
        if not contests:
            print("No upcoming contests found.")
            return

        for contest in contests:
            event_name = contest.get('event')
            resource_host = contest.get('resource')
            start_raw = contest.get('start') # Always UTC from CList

            naive_dt = datetime.fromisoformat(start_raw)

            utc_dt = naive_dt.replace(tzinfo=timezone.utc)
            ist_dt = utc_dt.astimezone(IST)

            
            # Format: 05 Mar, 08:30 PM
            formatted_ist = ist_dt.strftime('%d %b, %I:%M %p')

            title = f"[+] {resource_host.split('.')[0].upper()}"
            body = f"{event_name}\nStarts: {formatted_ist} (IST)"
            
            send_notification(title, body)

    except Exception as e:
        print(f"Error: {e}")

if __name__ == "__main__":
    fetch_contests()
