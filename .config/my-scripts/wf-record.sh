#!/usr/bin/env bash

# 1. Check if gpu-screen-recorder is already running
PID=$(pidof gpu-screen-recorder)

if [ -n "$PID" ]; then
    # If it is running, send the Interrupt signal (SIGINT) to save and exit
    kill -15 "$PID"
    
    # Wait until the process is actually gone (finalizing the mp4 header)
    while kill -0 "$PID" 2>/dev/null; do 
        sleep 0.2
    done
    
    notify-send -h string:gpu-screen-recorder:record -t 2000 "Recording Saved" "The video has been finalized and saved."
    exit 0
fi

# 2. If not running, start the countdown
# Using a loop to keep the code dry
for i in {3..1}; do
    notify-send -h string:gpu-screen-recorder:record -t 800 "Recording in:" "<span color='#90a4f4' font='26px'><i><b>$i</b></i></span>"
    sleep 1
done

# 3. Setup filename and start
# Replaced colons with dashes/underscores (colons can be messy in filenames)
dateTime=$(date +%m-%d-%Y_%H-%M-%S)

# Ensure the Videos folder exists just in case
mkdir -p "$HOME/Videos"

# Start the recorder
# Added 'exec' so the script hands over control to the recorder
gpu-screen-recorder -w screen -o "$HOME/Videos/rec_$dateTime.mp4"
