#!/bin/bash

# test_dashboard.sh - Generate system load to test Netdata dashboard

echo "Starting system load test..."

# CPU stress: 4 threads for 60 seconds
echo "Generating CPU load..."
for i in $(seq 1 4); do
    yes > /dev/null &
done

# Memory load: Allocate ~500MB
echo "Generating memory load..."
dd if=/dev/zero of=/tmp/memtest bs=1M count=500 &

# Disk I/O load: Write and read 200MB file
echo "Generating disk I/O load..."
dd if=/dev/zero of=/tmp/diskload bs=1M count=200 oflag=direct &
dd if=/tmp/diskload of=/dev/null bs=1M count=200 iflag=direct &

# Wait 60 seconds
echo "Load running for 60 seconds..."
sleep 60

# Kill CPU stress processes
echo "Stopping CPU load..."
pkill yes
rm -f /tmp/memtest /tmp/diskload

echo "System load test completed. Check Netdata dashboard at http://<your-server-ip>:19999"
