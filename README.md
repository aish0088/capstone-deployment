\# Capstone: Production-Shaped Deployment



A small web application deployed on AWS, fully defined as code with Terraform and handed over the way an operations team would expect.



\## What this deploys



\- 1 EC2 server (Amazon Linux 2023) running nginx

\- Security group: HTTP open to all, SSH restricted to admin\_cidr

\- Encrypted 8 GB disk

\- Daily backups: EBS snapshots at 03:00 UTC, last 7 kept (AWS DLM)

\- Monitoring: detailed CloudWatch monitoring on the instance

\- Alerts: CloudWatch alarms for high CPU and failed status checks, sent by email through SNS



\## Architecture



!\[Architecture](docs/architecture.png)



\## Files



\- main.tf: all infrastructure (server, network rules, backups, alarms)

\- variables.tf: settings you can change (region, size, email)

\- outputs.tf: values printed after deploy (IP, website URL)

\- RUNBOOK.md: fix steps for the two most likely failures

\- docs/architecture.png: architecture diagram



\## How to run



Requirements: Terraform 1.x, an AWS account, AWS CLI configured (aws configure).



Commands:



&#x20;   terraform init

&#x20;   terraform plan -var="alert\_email=you@example.com"

&#x20;   terraform apply -var="alert\_email=you@example.com"



After apply, open the website\_url output in a browser. Confirm the subscription email from AWS so alerts reach you.



To remove everything:



&#x20;   terraform destroy



\## Decisions I made



\- Single small instance (t3.micro): simplest version that covers every requirement. A load balancer and auto scaling would be the next improvement.

\- DLM for backups: automatic, tag-based, no scripts to maintain.

\- Two alarms only: high CPU and failed status checks, the two failures covered in the runbook.

\- SSH locked to admin\_cidr: set it to your own IP in real use. The default is open only so the template works out of the box.

\- Region ap-south-1 (Mumbai): changeable in variables.tf.



\## Limitations



\- Not deployed live; the code is a full specification.

\- Single server, so no high availability.

\- Disk-full alarm needs the CloudWatch agent (future improvement).

