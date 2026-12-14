

\# AWS Enterprise Cloud Infrastructure Architecture



\## Logical Architecture



```mermaid

flowchart TB

&#x20;   Users((Internet Users))

&#x20;   Admin((Administrator))



&#x20;   subgraph AWS\["AWS Cloud - us-east-2 Ohio"]



&#x20;       IAM\["IAM and Organizations<br/>SCP Restrictions"]

&#x20;       S3\["Amazon S3<br/>Static Portfolio Website"]



&#x20;       subgraph VPC\["Project VPC - 10.0.0.0/16"]

&#x20;           IGW\["Internet Gateway"]

&#x20;           ALB\["Application Load Balancer<br/>HTTP 80"]



&#x20;           subgraph AZ1\["Availability Zone 1 - us-east-2a"]

&#x20;               subgraph PUB1\["Public Subnet - 10.0.0.0/20"]

&#x20;                   Bastion\["Bastion Host<br/>Restricted SSH"]

&#x20;               end



&#x20;               subgraph APP1\["Private App Subnet - 10.0.128.0/20"]

&#x20;                   EC21\["EC2 Application Server 1"]

&#x20;               end



&#x20;               subgraph DB1\["Private DB Subnet - 10.0.160.0/20"]

&#x20;                   DBSubnet1\["DB Subnet Group Member"]

&#x20;               end

&#x20;           end



&#x20;           subgraph AZ2\["Availability Zone 2 - us-east-2b"]

&#x20;               subgraph PUB2\["Public Subnet - 10.0.16.0/20"]

&#x20;                   Public2\["ALB Network Placement"]

&#x20;               end



&#x20;               subgraph APP2\["Private App Subnet - 10.0.144.0/20"]

&#x20;                   EC22\["EC2 Application Server 2"]

&#x20;               end



&#x20;               subgraph DB2\["Private DB Subnet - 10.0.176.0/20"]

&#x20;                   RDS\["RDS MySQL 8.4.13<br/>Single-AZ - Decommissioned"]

&#x20;               end

&#x20;           end



&#x20;           ASG\["Auto Scaling Group<br/>Min 1 - Max 2<br/>CPU Target 70%"]

&#x20;           LT\["EC2 Launch Template"]

&#x20;           VPCE\["S3 Gateway Endpoint"]

&#x20;           CW\["Amazon CloudWatch"]

&#x20;       end



&#x20;       Repos\["Amazon Linux Package Repositories"]

&#x20;       CF\["AWS CloudFormation<br/>7 Validated Templates"]

&#x20;   end



&#x20;   GitHub\["GitHub Enterprise Portfolio"]



&#x20;   Users --> IGW

&#x20;   Users --> S3

&#x20;   IGW --> ALB

&#x20;   Admin -->|SSH 22| Bastion



&#x20;   ALB -->|HTTP 80| EC21

&#x20;   ALB -->|HTTP 80| EC22

&#x20;   ALB -->|HTTP 80| ASG



&#x20;   Bastion -->|SSH 22| EC21

&#x20;   Bastion -->|SSH 22| EC22

&#x20;   Bastion -->|SSH 22| ASG



&#x20;   LT --> ASG

&#x20;   CW -->|Target Tracking| ASG



&#x20;   ASG -.-> APP1

&#x20;   ASG -.-> APP2



&#x20;   EC21 --> VPCE

&#x20;   EC22 --> VPCE

&#x20;   ASG --> VPCE

&#x20;   VPCE --> Repos



&#x20;   EC21 -.->|MySQL TLS 3306 - Tested| RDS

&#x20;   EC22 -.->|Permitted - Not Tested| RDS

&#x20;   ASG -.->|Permitted - Not Tested| RDS

&#x20;   DBSubnet1 -.-> RDS



&#x20;   IAM -.->|Governance| CF

&#x20;   GitHub -->|IaC Templates| CF



&#x20;   classDef compute fill:#FF9900,stroke:#B36B00,color:#000

&#x20;   classDef storage fill:#3F8624,stroke:#286318,color:#fff

&#x20;   classDef database fill:#527FFF,stroke:#3454AA,color:#fff

&#x20;   classDef network fill:#8C4FFF,stroke:#6134B3,color:#fff

&#x20;   classDef security fill:#DD344C,stroke:#A92336,color:#fff

&#x20;   classDef automation fill:#475569,stroke:#334155,color:#fff



&#x20;   class EC21,EC22,Bastion,ASG,LT compute

&#x20;   class S3,Repos storage

&#x20;   class RDS,DBSubnet1 database

&#x20;   class IGW,ALB,VPCE network

&#x20;   class IAM security

&#x20;   class CF,CW,GitHub automation

```



\## Architecture Notes



\- The Project VPC was manually provisioned across two Availability Zones.

\- The separate VPC and development VPC templates represent independent networking exercises.

\- The Application Load Balancer spans both public subnets.

\- Private EC2 application servers have no public IP addresses.

\- The Auto Scaling Group spans both private application subnets.

\- Auto Scaling uses a 70% CPU utilization target.

\- The S3 Gateway Endpoint provides access to approved Amazon Linux package repositories.

\- The static S3 website is independent of the EC2 application tier.

\- RDS was deployed privately using encrypted storage and mandatory TLS.

\- Database connectivity was validated from Application Server 1.

\- RDS was intentionally decommissioned after successful testing.

\- IAM group creation was restricted by an organizational Service Control Policy.

\- All seven CloudFormation templates passed AWS template validation.



\## Production Considerations



This architecture is an educational implementation rather than a production-ready deployment.



Recommended improvements include HTTPS, AWS WAF, AWS Secrets Manager, Systems Manager Session Manager, Multi-AZ RDS, centralized logging and automated CI/CD security scanning.



