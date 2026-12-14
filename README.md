

# AWS Enterprise Cloud Infrastructure



## Secure, Scalable and Highly Available Application Architecture Using AWS CloudFormation



![AWS](https://img.shields.io/badge/AWS-Cloud-FF9900)

![CloudFormation](https://img.shields.io/badge/Infrastructure-CloudFormation-orange)

![PowerShell](https://img.shields.io/badge/Automation-PowerShell-blue)

![Validation](https://img.shields.io/badge/Templates-7%2F7%20Passed-brightgreen)

![Security](https://img.shields.io/badge/Architecture-Security%20Focused-red)

![Region](https://img.shields.io/badge/Region-us--east--2-blue)



## 1. Project Overview



This project demonstrates the design, implementation, security, automation and validation of a multi-tier AWS cloud infrastructure using Infrastructure as Code (IaC).



Developed as part of Modules 5 and 6 of the Cloud Engineer Academy, the project consolidates multiple hands-on AWS engineering exercises into a comprehensive cloud infrastructure portfolio.



The architecture integrates networking, identity and access management, private compute infrastructure, load balancing, automatic scaling, object storage and relational database services.



The primary objective is to demonstrate practical cloud engineering skills while incorporating security, operational resilience, infrastructure automation and cost-conscious architectural decisions.



## 2. Project Achievements



| Metric | Verified Result |

|---|---|

| CloudFormation templates validated | 7 of 7 |

| Template validation success rate | 100% |

| AWS Region | us-east-2 (Ohio) |

| Availability Zones | 2 |

| Project VPC subnets | 6 |

| Static application servers | 2 |

| Auto Scaling minimum capacity | 1 |

| Auto Scaling maximum capacity | 2 |

| CPU utilization target | 70% |

| Healthy ALB targets during scale-out | 4 of 4 |

| Healthy ALB targets after scale-in | 3 of 3 |

| Database engine | MySQL 8.4.13 |

| Database transport encryption | TLS 1.3 |

| Database cipher | TLS_AES_256_GCM_SHA384 |

| SQL infrastructure inventory records | 9 |

| Automated validation exit code | 0 |



These metrics represent historical deployment and validation results, not live infrastructure monitoring.



## 3. Architecture



The project implements a three-tier network architecture distributed across two Availability Zones.



- Public tier: Internet-facing Application Load Balancer and bastion host.

- Private application tier: EC2 application servers and Auto Scaling instances.

- Private database tier: Isolated database subnets and Amazon RDS MySQL.

- Storage tier: Amazon S3 static website hosting.

- Governance layer: AWS IAM and AWS Organizations.

- Automation layer: AWS CloudFormation and PowerShell.



[View the complete AWS architecture diagram](architecture/AWS-Architecture.md)



### Architecture Principles



- Network isolation and segmentation.

- Restricted administrative access.

- Private application and database connectivity.

- Application-tier availability across multiple Availability Zones.

- Automated infrastructure provisioning.

- Elastic capacity and instance replacement.

- Encryption at rest and in transit where implemented.

- Cost-conscious resource management.



## 4. Technologies Used



| Category | Technologies |

|---|---|

| Cloud platform | Amazon Web Services |

| Infrastructure as Code | AWS CloudFormation, YAML |

| Networking | Amazon VPC, Subnets, Route Tables, Internet Gateway |

| Compute | Amazon EC2, Amazon Linux 2023 |

| Administrative access | Bastion Host, SSH, ProxyCommand |

| Load balancing | Application Load Balancer |

| Elasticity | EC2 Auto Scaling, Launch Templates |

| Monitoring | Amazon CloudWatch |

| Identity and governance | AWS IAM, AWS Organizations, SCPs |

| Storage | Amazon S3, S3 Gateway Endpoint |

| Database | Amazon RDS, MySQL |

| Database security | TLS 1.3, AWS CA Certificates |

| Automation | PowerShell, AWS CLI, Bash |

| Version control | Git, GitHub |

| Architecture documentation | Mermaid, Markdown |

| Web development | HTML, CSS |



## 5. Virtual Private Cloud and Networking



The primary application infrastructure was deployed within an existing Project VPC using the 10.0.0.0/16 CIDR block.



### Project VPC Subnet Architecture



| Subnet | Availability Zone | CIDR |

|---|---|---|

| Public Subnet 1 | us-east-2a | 10.0.0.0/20 |

| Public Subnet 2 | us-east-2b | 10.0.16.0/20 |

| Private Application Subnet 1 | us-east-2a | 10.0.128.0/20 |

| Private Application Subnet 2 | us-east-2b | 10.0.144.0/20 |

| Private Database Subnet 1 | us-east-2a | 10.0.160.0/20 |

| Private Database Subnet 2 | us-east-2b | 10.0.176.0/20 |



### Networking Implementation



- Public subnet routing through an Internet Gateway.

- Private application subnet routing through an S3 Gateway Endpoint for approved repository access.

- Local-only database subnet routing.

- Security group-based traffic segmentation.

- No public IP addresses on application servers.

- No NAT Gateway in the tested application architecture.



The Project VPC was provisioned separately using the AWS Console.



The repository also contains independent CloudFormation exercises for a multi-AZ VPC and a development VPC. These templates do not directly recreate the existing Project VPC.



## 6. Identity and Access Management



The IAM CloudFormation template defines:



- IAM user.

- IAM group.

- Customer-managed IAM policy.

- EC2 service role.

- IAM user-to-group membership.

- AWS-managed S3 read-only policy attachment.



### Governance and Troubleshooting



The initial IAM user deployment succeeded.



A subsequent CloudFormation update attempting to introduce additional IAM resources encountered organizational Service Control Policy restrictions.



The stack transitioned to UPDATE_ROLLBACK_COMPLETE.



Troubleshooting included:



- AWS CloudFormation stack event analysis.

- AWS CLI identity verification.

- IAM permission investigation.

- AWS Organizations governance review.

- Explicit deny and Service Control Policy analysis.

- CloudFormation rollback verification.



The account was intentionally retained under its existing project-based governance model rather than activating advanced account features.



The complete IAM template passed validation, but the additional IAM resources were not successfully deployed.



This exercise demonstrates the distinction between template validity, identity permissions and organization-level authorization.



## 7. Secure Bastion Host



A bastion host was deployed in a public subnet to provide controlled administrative access to private EC2 instances.



Security controls included:



- SSH access restricted to an approved source CIDR.

- Amazon Linux 2023.

- IMDSv2 enforcement.

- Encrypted gp3 EBS storage.

- SSH key-based authentication.

- Security group-referenced access to private instances.



Private application server access was validated using SSH ProxyCommand.



## 8. Private EC2 Application Infrastructure



Two static application servers were deployed across separate Availability Zones.



The compute architecture included:



- Private EC2 instances.

- Amazon Linux 2023.

- Encrypted EBS volumes.

- IMDSv2 enforcement.

- Security group segmentation.

- Bastion-based administrative access.

- Apache HTTP Server.

- Controlled access to Amazon Linux package repositories.



Application server connectivity and HTTP responses were successfully validated.



The static application servers required manual application configuration during the exercise.



Automated application bootstrapping was implemented separately through the EC2 Launch Template used by Auto Scaling.



## 9. Application Load Balancer



An internet-facing Application Load Balancer was deployed across two public subnets.



The load balancer distributed HTTP traffic to private EC2 application instances.



Implementation included:



- HTTP listener on port 80.

- Instance-based target group.

- Automated health checks.

- Round-robin traffic distribution.

- Security group-restricted backend access.

- Invalid HTTP header filtering.

- Dynamic Auto Scaling target registration.



Repeated HTTP requests returned successful HTTP 200 responses from different application servers.



The tested load balancer used HTTP for educational purposes. Production deployments should use HTTPS with AWS Certificate Manager.



## 10. Auto Scaling and Self-Healing



An EC2 Launch Template and Auto Scaling Group were integrated with the existing Application Load Balancer.



### Auto Scaling Configuration



| Parameter | Configuration |

|---|---|

| Minimum capacity | 1 |

| Initial desired capacity | 1 |

| Maximum capacity | 2 |

| Scaling policy | Target tracking |

| CPU utilization target | 70% |

| Health check type | ELB |

| Health check grace period | 300 seconds |

| Instance warm-up | 300 seconds |

| Application provisioning | EC2 User Data |



### Self-Healing Validation



An Auto Scaling-managed instance was intentionally terminated without reducing desired capacity.



The Auto Scaling Group automatically launched a replacement instance in another Availability Zone.



The replacement instance successfully completed application provisioning and passed load balancer health checks.



### Scale-Out Validation



A controlled CPU workload was generated on an Auto Scaling-managed instance.



CloudWatch detected elevated CPU utilization and triggered the target-tracking scaling policy.



The Auto Scaling Group increased desired capacity from one to two instances.



All four application targets, including the two static servers, became healthy.



### Scale-In Validation



After removing the CPU workload, CloudWatch detected reduced utilization.



The Auto Scaling Group automatically reduced desired capacity from two to one.



Three application targets remained healthy following scale-in.



These tests demonstrate instance replacement and dynamic capacity management. They do not constitute a full Availability Zone outage test or a production availability guarantee.



## 11. Amazon S3 Gateway Endpoint



An S3 Gateway Endpoint was deployed to support private application subnet access to approved Amazon Linux package repositories.



The endpoint was associated with both private application route tables.



Benefits included:



- Private access to supported S3 resources.

- No NAT Gateway requirement for the tested package repository access.

- Restricted endpoint policy.

- Automated package installation during instance initialization.

- Reduced networking complexity and potential cost.



The endpoint does not provide unrestricted internet connectivity.



## 12. Amazon S3 Static Website Hosting



A static cloud engineering portfolio website was deployed using Amazon S3 and CloudFormation.



The website includes:



- Project architecture overview.

- AWS service implementation summaries.

- Security controls.

- Historical validation metrics.

- Infrastructure governance findings.

- Custom error page.



### S3 Security Configuration



- SSE-S3 encryption using AES-256.

- Bucket owner enforced object ownership.

- Public ACL blocking.

- Public ACL ignoring.

- Restricted public read policy for index.html and error.html.

- No anonymous bucket listing permission.



The website returned HTTP 200 during testing.



Anonymous bucket listing returned AccessDenied.



The public website endpoint uses HTTP. A production implementation should use CloudFront, HTTPS and a private S3 origin with Origin Access Control.



## 13. Amazon RDS MySQL



A private Amazon RDS MySQL database was deployed using CloudFormation.



### Database Configuration



| Parameter | Configuration |

|---|---|

| Engine | MySQL |

| Engine version | 8.4.13 |

| Instance class | db.t4g.micro |

| Storage | 20 GiB gp3 |

| Deployment | Single-AZ |

| Database subnet group | Two Availability Zones |

| Public accessibility | Disabled |

| Storage encryption | Enabled |

| Secure transport | Required |

| Backup retention | 1 day |

| Database port | TCP 3306 |



### Database Security Validation



Database connectivity was successfully established from private Application Server 1.



Validation included:



- Private DNS resolution.

- TCP connectivity on port 3306.

- MySQL authentication.

- TLS 1.3 encrypted database sessions.

- AES-256-GCM authenticated encryption.

- AWS regional CA certificate trust.

- Database server identity verification.

- Mandatory secure transport configuration.



The database security group permitted MySQL traffic from approved application security groups.



Connectivity from Application Server 2 and Auto Scaling instances was permitted by configuration but was not independently tested.



### SQL Infrastructure Inventory



A relational database table was created to document nine infrastructure components and their implementation status.



The inventory was exported using mariadb-dump and securely transferred through the bastion host.



SHA-256 checksum verification confirmed that the exported SQL file retained its integrity during transfer and repository consolidation.



[View the SQL infrastructure inventory](sql/infrastructure_inventory.sql)



The SQL inventory was an independent database exercise and was not integrated into the web application.



### Database Decommissioning



Following successful testing, the RDS CloudFormation stack was intentionally deleted to reduce ongoing cloud expenditure.



AWS CLI verification confirmed that no RDS database instances remained in the project region at the time of cleanup.



The SQL export and CloudFormation template were preserved for future reference.



No final RDS snapshot was retained. SQL restoration has not yet been independently tested.



## 14. Security Architecture



Security controls implemented throughout the project include:



| Security Control | Implementation |

|---|---|

| Network segmentation | Public, private application and database subnets |

| Administrative access | Restricted bastion-based SSH |

| Instance metadata protection | IMDSv2 |

| Compute storage encryption | Encrypted gp3 EBS |

| Object storage encryption | SSE-S3 AES-256 |

| Database storage encryption | Amazon RDS encryption |

| Database transport encryption | TLS 1.3 |

| Database server authentication | AWS CA and hostname verification |

| Database isolation | Private subnets and restricted security groups |

| Identity governance | IAM and organizational SCP analysis |

| Repository protection | Git ignore rules and preliminary secret scanning |

| Infrastructure validation | Automated CloudFormation validation |



The project incorporates security-focused design principles but is not a fully hardened or production-certified environment.



## 15. CloudFormation Templates



| Template | Purpose |

|---|---|

| [vpc.yaml](cloudformation/vpc.yaml) | Independent multi-AZ VPC exercise |

| [dev-vpc.yaml](cloudformation/dev-vpc.yaml) | Development VPC exercise |

| [iam.yaml](cloudformation/iam.yaml) | IAM users, groups, policies and roles |

| [bastion.yaml](cloudformation/bastion.yaml) | Secure bastion host |

| [ec2.yaml](cloudformation/ec2.yaml) | Private EC2, ALB, S3 endpoint and Auto Scaling |

| [s3-bucket.yaml](cloudformation/s3-bucket.yaml) | S3 static website infrastructure |

| [rds.yaml](cloudformation/rds.yaml) | Private encrypted MySQL database |



All seven templates passed AWS CloudFormation template validation.



## 16. Automated Infrastructure Validation



The repository includes a reusable PowerShell validation script.



[View the validation script](scripts/Validate-Templates.ps1)



The script provides:



- Automatic CloudFormation template discovery.

- Configurable AWS region.

- AWS CLI availability checking.

- Individual template validation.

- Pass and fail counters.

- Validation success percentage.

- Automation-compatible exit codes.



### Execute Validation



```powershell

powershell.exe -NoProfile -File .\\scripts\\Validate-Templates.ps1

```



### Verified Results



```text

========================================

VALIDATION SUMMARY

========================================

Total templates: 7

Passed: 7

Failed: 0

Success rate: 100%

Exit code: 0

```



CloudFormation template validation does not guarantee successful resource deployment, sufficient permissions or production security.



## 17. Repository Structure



```text

AWS-Enterprise-Cloud-Infrastructure/

|

|-- application/

|   |-- index.html

|   |-- error.html

|

|-- architecture/

|   |-- AWS-Architecture.md

|

|-- cloudformation/

|   |-- bastion.yaml

|   |-- dev-vpc.yaml

|   |-- ec2.yaml

|   |-- iam.yaml

|   |-- rds.yaml

|   |-- s3-bucket.yaml

|   |-- vpc.yaml

|

|-- documentation/

|   |-- Bastion.md

|   |-- EC2.md

|   |-- IAM.md

|   |-- RDS.md

|   |-- S3-CloudFormation.md

|   |-- VPC.md

|

|-- scripts/

|   |-- Validate-Templates.ps1

|

|-- sql/

|   |-- infrastructure_inventory.sql

|

|-- .gitignore

|-- README.md

```



## 18. Deployment Prerequisites



Before deploying the infrastructure, ensure that the following requirements are satisfied:



- AWS account with appropriate service permissions.

- AWS CLI installed and configured.

- PowerShell.

- Git.

- Existing EC2 SSH key pair.

- Compatible Amazon Linux 2023 AMI.

- Appropriate VPC and subnet configuration.

- Explicit private application route tables.

- Appropriate organizational permissions.

- Globally unique S3 bucket name.

- Secure database credentials.

- AWS budget and cost monitoring.



Review all CloudFormation parameters before deployment.



Never commit private keys, AWS credentials or database passwords to GitHub.



## 19. Deployment Dependencies



The tested application infrastructure follows this dependency sequence:



```mermaid

flowchart TD

&#x20;   A[Existing Project VPC] --> B[Bastion Stack]

&#x20;   B --> C[EC2 Application Stack]

&#x20;   C --> D[Private RDS Stack]

&#x20;   E[S3 Website Stack]

&#x20;   F[IAM Stack]

&#x20;   G[Independent VPC Exercise]

&#x20;   H[Independent Development VPC Exercise]

```



The EC2 application stack contains the Application Load Balancer, Launch Template, Auto Scaling Group and S3 Gateway Endpoint.



The IAM, S3 and independent VPC exercises have separate deployment requirements.



The repository is a consolidated collection of infrastructure exercises rather than a fully integrated one-command deployment system.



## 20. Cost Management and Resource Cleanup



The project emphasizes responsible cloud resource management.



Cost-conscious decisions included:



- Small EC2 instance types.

- Small RDS instance class.

- Single-AZ database deployment.

- Limited Auto Scaling capacity.

- S3 Gateway Endpoint instead of a NAT Gateway for supported traffic.

- RDS decommissioning after successful testing.



Resources such as EC2 instances, Application Load Balancers, public IPv4 addresses, EBS volumes and S3 storage may continue to incur charges.



Review AWS Billing and Cost Management before and after deployment.



Delete resources when they are no longer required, following the reverse dependency order.



## 21. Technical Documentation



Detailed documentation for individual exercises is available below:



- [VPC Deployment](documentation/VPC.md)

- [IAM Provisioning](documentation/IAM.md)

- [Secure Bastion Deployment](documentation/Bastion.md)

- [EC2 Application Infrastructure](documentation/EC2.md)

- [Amazon S3 Deployment](documentation/S3-CloudFormation.md)

- [Amazon RDS MySQL Deployment](documentation/RDS.md)



These documents preserve historical implementation details from the individual exercises.



The master README reflects the consolidated project outcomes and final validation results.



## 22. Production Recommendations



Potential improvements for a production implementation include:



- HTTPS using AWS Certificate Manager.

- AWS WAF integration.

- CloudFront with a private S3 origin.

- AWS Systems Manager Session Manager.

- AWS Secrets Manager and credential rotation.

- Multi-AZ RDS deployment.

- Automated database backup and restoration testing.

- Centralized logging and monitoring.

- VPC Flow Logs.

- AWS Config and Security Hub.

- Least-privilege IAM policies.

- Automated infrastructure security scanning.

- GitHub Actions CI/CD pipelines.

- Fully automated application deployment.

- CloudFormation cross-stack references.

- Disaster recovery and availability testing.



## 23. Skills Demonstrated



- AWS Cloud Engineering.

- Cloud Security Engineering.

- Infrastructure as Code.

- Cloud Networking.

- Identity and Access Management.

- Infrastructure Troubleshooting.

- Cloud Governance.

- Application Load Balancing.

- Auto Scaling and Self-Healing.

- Database Security.

- Infrastructure Automation.

- Cloud Cost Management.

- Technical Documentation.

- Git and GitHub Version Control.



## 24. Conclusion



This project demonstrates the practical implementation of a security-focused, scalable AWS application infrastructure through hands-on cloud engineering exercises.



The implementation combines infrastructure provisioning, network segmentation, identity governance, automated scaling, private database connectivity, encryption and infrastructure validation.



Real-world deployment challenges, including organizational IAM restrictions and CloudFormation rollback events, provided additional opportunities to investigate cloud governance and operational troubleshooting.



The consolidated repository serves as a foundation for further development in Cloud Engineering, Cloud Security, DevOps and Infrastructure Automation.



## 25. Author



**Julius Otega**



Cloud Engineering | Cybersecurity | Infrastructure as Code | Identity and Access Management



- Bachelor of Science in Cybersecurity and Information Assurance

- Microsoft Certified: Identity and Access Administrator Associate



[GitHub](https://github.com/jotega2000)



[LinkedIn](https://www.linkedin.com/in/julius-otega-17632913/)



## 26. Acknowledgements



Special thanks to Soleyman Shahir and the Cloud Engineer Academy community for the technical instruction, practical exercises and collaborative learning environment that supported the development of this project.



This repository represents the consolidated practical implementation of Modules 5 and 6 of the Cloud Engineer Academy.



---



Built through hands-on experimentation, infrastructure automation, security-focused engineering and continuous learning.



