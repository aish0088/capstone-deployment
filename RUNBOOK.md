\# Runbook: Capstone Deployment



Two most likely failures and how to fix them.

All commands run from the repo folder. Region: ap-south-1.



\---



\## Failure 1: Website is down (server not responding)



\*\*Symptom\*\*

\- Browser shows "site can't be reached" or timeout.

\- Email alert: `capstone-status-check-failed`.



\*\*Check\*\*

1\. Get the server IP: `terraform output public\_ip`

2\. AWS Console > EC2 > Instances > capstone-web. Is the state "running"?

3\. Look at "Status checks". Do both show 2/2 passed?

4\. Is the security group allowing port 80?



\*\*Fix\*\*

1\. If the instance is stopped: select it > Instance state > Start.

2\. If status checks failed: Instance state > Reboot.

3\. If the instance is running but nginx is dead, connect (EC2 Instance Connect) and run:

&#x20;  `sudo systemctl restart nginx`

4\. If the instance is broken or terminated: rebuild it with

&#x20;  `terraform apply`

&#x20;  Then restore data from the latest snapshot (EC2 > Snapshots > Create volume).



\*\*Verify\*\*

\- Open `http://<public\_ip>` and see the Capstone Deployment page.



\---



\## Failure 2: High CPU or disk full



\*\*Symptom\*\*

\- Email alert: `capstone-cpu-high` (CPU above 80% for 10 minutes).

\- Site is slow.



\*\*Check\*\*

1\. AWS Console > CloudWatch > Alarms > capstone-cpu-high.

2\. Connect to the server (EC2 Instance Connect) and run:

&#x20;  - `top` (what is using CPU?)

&#x20;  - `df -h` (is the disk above 90%?)



\*\*Fix\*\*

1\. Heavy process: `sudo kill <PID>` or `sudo systemctl restart nginx`.

2\. Disk full: clear logs with

&#x20;  `sudo journalctl --vacuum-size=100M`

&#x20;  and `sudo dnf clean all`.

3\. Still too small or too slow: change `instance\_type` (for example

&#x20;  to `t3.small`) or `volume\_size` in the Terraform files, then run

&#x20;  `terraform apply`.



\*\*Verify\*\*

\- Alarm returns to OK state in CloudWatch.

\- `df -h` shows below 80% used.



\---



\## Backups

\- Daily snapshot at 03:00 UTC, last 7 kept (AWS DLM).

\- Restore: EC2 > Snapshots > select latest > Create volume from snapshot.



\## Alerts

\- Alarm emails go to the address set in `alert\_email`.

\- Confirm the subscription email from AWS after the first `terraform apply`.

