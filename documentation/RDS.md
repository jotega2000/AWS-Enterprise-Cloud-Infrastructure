# Secure Amazon RDS MySQL Deployment Using AWS CloudFormation



## 1. Project Overview



This project demonstrates the deployment, configuration and security validation of a private Amazon RDS MySQL database using AWS CloudFormation Infrastructure as Code (IaC).



It forms part of the Cloud Engineer Academy Modules 5 and 6 enterprise cloud infrastructure project, integrating networking, compute, storage, database services and cloud security.



The database was deployed within an AWS Free account plan, with an emphasis on security, automation, governance and cost optimization.



## 2. Project Objectives



- Deploy Amazon RDS using CloudFormation YAML.

- Establish a dedicated private database tier.

- Restrict database access using security group references.

- Implement encryption at rest and in transit.

- Verify database server certificates and hostname identity.

- Perform practical SQL database operations.

- Troubleshoot CloudFormation deployment failures.

- Minimize infrastructure costs without upgrading the AWS account.



## 3. Technology Stack



| Technology | Purpose |

|---|---|

| Amazon RDS | Managed relational database |

| MySQL 8.4.13 | Database engine |

| AWS CloudFormation | Infrastructure as Code |

| Amazon VPC | Network isolation |

| Amazon EC2 | Application and administrative connectivity |

| AWS CLI | Deployment and configuration validation |

| PowerShell | Infrastructure administration |

| Amazon Linux 2023 | Private application server |

| MariaDB Client | MySQL database connectivity |

| OpenSSL | Certificate inspection |

| Git and GitHub | Infrastructure version control |



## 4. Database Architecture



The database was deployed within an existing three-tier VPC architecture in the AWS Ohio region (us-east-2).



| Network component | CIDR | Availability Zone |

|---|---|---|

| Project VPC | 10.0.0.0/16 | Multiple |

| Public Subnet 1 | 10.0.0.0/20 | us-east-2a |

| Public Subnet 2 | 10.0.16.0/20 | us-east-2b |

| Private Application Subnet 1 | 10.0.128.0/20 | us-east-2a |

| Private Application Subnet 2 | 10.0.144.0/20 | us-east-2b |

| Private Database Subnet 1 | 10.0.160.0/20 | us-east-2a |

| Private Database Subnet 2 | 10.0.176.0/20 | us-east-2b |



The database subnet group spans two Availability Zones. However, the RDS instance itself was intentionally deployed in a Single-AZ configuration to minimize costs.



The database subnets use local-only route tables without direct internet routes.



## 5. CloudFormation Resources



The rds.yaml template provisions four AWS resources:



| Logical resource | CloudFormation resource type |

|---|---|

| DBSubnetGroup | AWS::RDS::DBSubnetGroup |

| RDSSecurityGroup | AWS::EC2::SecurityGroup |

| MySQLParameterGroup | AWS::RDS::DBParameterGroup |

| MySQLDBInstance | AWS::RDS::DBInstance |



All four resources successfully reached CREATE\_COMPLETE.



The template uses parameters to reference existing VPC, subnet and application security group resources.



## 6. Database Configuration



| Configuration | Value |

|---|---|

| Database identifier | project-mysql-db |

| Database name | projectdb |

| Engine | MySQL |

| Engine version | 8.4.13 |

| Instance class | db.t4g.micro |

| Allocated storage | 20 GiB |

| Storage type | gp3 |

| Storage encryption | Enabled |

| Public accessibility | Disabled |

| Multi-AZ deployment | Disabled |

| Deployment Availability Zone | us-east-2b |

| Database port | TCP 3306 |

| Backup retention | 1 day |

| Enhanced monitoring | Disabled |

| Mandatory secure transport | Enabled |



## 7. Network Security



The RDS security group permits inbound MySQL traffic on TCP port 3306 from three authorized security groups:



- Private Application Server 1 security group.

- Private Application Server 2 security group.

- EC2 Auto Scaling application security group.



No IPv4 CIDR, IPv6 CIDR or prefix-list-based inbound access was configured.



The Application Load Balancer and bastion host were not granted direct database access through their security groups.



Database connectivity was successfully tested from Private Application Server 1.



## 8. Encryption and Database Security



### Encryption at Rest



Amazon RDS storage encryption was enabled through CloudFormation and independently verified using the AWS CLI.



### Encryption in Transit



The MySQL parameter group was configured with:



`require\_secure\_transport = ON`



The established database session returned the following security results:



| Security control | Verified result |

|---|---|

| TLS protocol | TLSv1.3 |

| Encryption cipher | TLS\_AES\_256\_GCM\_SHA384 |

| Mandatory secure transport | ON |

| AWS CA certificate verification | Successful |

| Server hostname verification | Successful |



### Certificate and Hostname Verification



The official AWS RDS regional CA certificate bundle was downloaded to a Windows workstation and securely transferred to the private EC2 application server through the bastion host using SCP.



The certificate bundle contained:



- Amazon RDS us-east-2 Root CA RSA2048 G1.

- Amazon RDS us-east-2 Root CA RSA4096 G1.

- Amazon RDS us-east-2 Root CA ECC384 G1.



OpenSSL was used to inspect the certificate bundle.



The MariaDB client was configured with the following connection options:



`--ssl-ca="$HOME/us-east-2-bundle.pem" --ssl-verify-server-cert`



A successful authenticated connection demonstrated server certificate and hostname verification.



No NAT Gateway was required for certificate transfer.



## 9. Practical SQL Exercises



An infrastructure\_inventory table was created within the projectdb database.



The following SQL operations were successfully demonstrated:



- CREATE TABLE

- SHOW TABLES

- DESCRIBE

- INSERT

- SELECT

- COUNT

- GROUP BY

- UPDATE

- ORDER BY



Nine infrastructure records were inserted into the database.



| Infrastructure component | Deployment status |

|---|---|

| Project VPC | Implemented |

| IAM Resources | Partially Implemented |

| Bastion Host | Validated |

| Private Application Servers | Validated |

| Application Load Balancer | Validated |

| Auto Scaling Group | Validated |

| S3 Gateway Endpoint | Validated |

| Static Portfolio Website | Validated |

| Private MySQL Database | Validated |



### Inventory Results



- Total infrastructure records: 9

- Validated components: 7

- Implemented components: 1

- Partially implemented components: 1

- CloudFormation-based components: 8



The inventory was manually populated for demonstration purposes. It does not represent an automated AWS resource discovery system or an integrated web application database.



## 10. CloudFormation Troubleshooting



The initial RDS CloudFormation deployment failed because YAML folded scalar descriptions introduced trailing newline characters into resource description properties.



AWS rejected the descriptions for the DB subnet group and EC2 security group.



The remediation process included:



1\. Reviewing CloudFormation stack events.

2\. Identifying the invalid description properties.

3\. Replacing folded scalar descriptions with quoted strings.

4\. Validating the corrected CloudFormation template.

5\. Deleting the failed stack after rollback.

6\. Creating and reviewing a new CloudFormation change set.

7\. Executing the corrected deployment.

8\. Verifying all resources reached CREATE\_COMPLETE.



This exercise demonstrated practical infrastructure troubleshooting, rollback analysis and controlled redeployment.



## 11. Cost Optimization



The following decisions were made to minimize AWS resource consumption:



- Selected a db.t4g.micro database instance.

- Allocated 20 GiB of gp3 storage.

- Used Single-AZ deployment.

- Configured one-day backup retention.

- Disabled enhanced monitoring.

- Avoided unnecessary NAT Gateway deployment.

- Used existing VPC and application infrastructure.

- Retained the AWS Free account plan.



Resource cleanup is planned after preserving technical documentation and validation evidence.



## 12. Security and Governance Limitations



This project is an educational implementation rather than a production-ready database platform.



The following limitations are documented:



- The RDS instance uses Single-AZ deployment and does not provide automatic Multi-AZ database failover.

- The independent unencrypted connection rejection test returned an authentication error and was therefore inconclusive.

- Mandatory secure transport configuration was independently verified as enabled.

- Database connectivity from App Server 2 and Auto Scaling instances was authorized by security group configuration but not independently tested.

- Database administrator credentials were used for practical SQL exercises.

- Production applications should use dedicated least-privilege database accounts and managed secrets.

- The broader IAM deployment was partially restricted by AWS Organizations Service Control Policies.

- The static S3 portfolio website uses HTTP rather than HTTPS.



These limitations were documented rather than concealed or bypassed.



## 13. Production Recommendations



A production implementation should consider:



- Amazon RDS Multi-AZ deployment.

- AWS Secrets Manager integration.

- Dedicated least-privilege database users.

- Automated credential rotation.

- Longer backup retention and tested recovery procedures.

- Deletion protection.

- Database monitoring and alerting.

- Independent negative security testing.

- CloudFront with HTTPS and a private S3 origin.



## 14. Deployment Validation Results



| Validation | Result |

|---|---|

| CloudFormation stack deployment | Passed |

| Individual resource deployment | 4 of 4 successful |

| Private database connectivity | Passed |

| Database authentication | Passed |

| Storage encryption | Verified |

| TLS 1.3 encryption | Passed |

| AES-256-GCM cipher | Verified |

| Server certificate verification | Passed |

| Hostname verification | Passed |

| Mandatory secure transport configuration | Verified |

| SQL practical exercises | Passed |

| Independent unencrypted connection rejection | Inconclusive |

| S3 portfolio website update | Passed |



## 15. Resource Cleanup



The CloudFormation template uses deletion settings appropriate for a disposable educational database.



Before deleting the RDS stack, preserve:



- CloudFormation YAML template.

- SQL schema and demonstration records.

- Technical documentation.

- Sanitized deployment screenshots.

- Security validation evidence.



Database deletion is destructive. The database contents must be preserved before executing cleanup.



## 16. Skills Demonstrated



- AWS Cloud Engineering

- Infrastructure as Code

- CloudFormation troubleshooting

- Cloud Security Engineering

- Network segmentation

- Database security

- TLS and PKI

- SQL database administration

- AWS CLI automation

- Secure remote administration

- Cloud governance

- Cloud cost optimization

- Technical documentation



## 17. Conclusion



This project successfully demonstrated the deployment and security validation of a private Amazon RDS MySQL database using AWS CloudFormation.



The implementation combined infrastructure automation, network isolation, encryption, certificate verification, practical SQL operations and deployment troubleshooting.



It represents the database tier of a broader enterprise AWS cloud infrastructure portfolio developed through Cloud Engineer Academy Modules 5 and 6.



## Author



Julius Otega



Cloud Engineering | Cloud Security | Cybersecurity | Infrastructure as Code



GitHub: https://github.com/jotega2000



LinkedIn: https://www.linkedin.com/in/julius-otega-17632913/



## Acknowledgements



Cloud Engineer Academy and Soleyman Shahir for the structured cloud engineering training and practical infrastructure exercises.


