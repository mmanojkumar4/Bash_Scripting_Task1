# Bash_Scripting_Task1

Description
A simple Bash script to log system health details — uptime, CPU load, memory, disk usage, and running services — into healthlog.txt.

Features
Logs date & time
Checks uptime, CPU load, memory, and disk usage
Lists top 5 memory-consuming processes
Verifies service status (e.g., ssh, nginx)

How to Use
chmod +x healthcheck.sh     # Make executable  
./healthcheck.sh            # Run the script  
cat healthlog.txt           # View report

LOGFILE="healthlog_$(date '+%Y-%m-%d_%H-%M-%S').txt
