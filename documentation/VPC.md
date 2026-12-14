# AWS Multi-AZ VPC Deployment Using CloudFormation

![AWS](https://img.shields.io/badge/AWS-Cloud-orange)
![CloudFormation](https://img.shields.io/badge/Infrastructure-CloudFormation-orange)
![IaC](https://img.shields.io/badge/Infrastructure-as--Code-blue)
![Security](https://img.shields.io/badge/Cloud-Security-red)
![Architecture](https://img.shields.io/badge/Architecture-Multi--AZ-blue)
![Status](https://img.shields.io/badge/Deployment-Successful-green)

## Project Overview

This project demonstrates the automated provisioning and expansion of an Amazon Virtual Private Cloud (VPC) using AWS CloudFormation, YAML, AWS CLI, and Infrastructure as Code (IaC).

Developed as part of my hands-on learning at Cloud Engineer Academy, this project progressed from deploying a standalone VPC to establishing a multi-Availability Zone network foundation with six subnets distributed across two Availability Zones.

Coming from a cybersecurity background, I approached this project with an emphasis on network segmentation, infrastructure integrity, controlled change management, and security-conscious cloud architecture.

## Project Achievements

| Metric | Result |
|---|---|
| VPCs deployed | 1 |
| Availability Zones | 2 |
| Subnets deployed | 6 |
| Public subnets | 2 |
| Private application subnets | 2 |
| Private database subnets | 2 |
| CloudFormation-managed resources | 13 |
| Usable subnet IPv4 addresses | 1,506 |
| Failed resources | 0 |
| Existing VPC replacements | 0 |
| Final stack status | UPDATE_COMPLETE |

## Project Objectives

- Automate AWS infrastructure provisioning using CloudFormation.
- Establish a multi-AZ, three-tier network foundation.
- Implement non-overlapping CIDR blocks.
- Establish logical network segmentation.
- Reduce unintended public IP exposure.
- Review infrastructure changes before deployment.
- Preserve existing infrastructure during stack updates.
- Independently verify deployed resources.
- Maintain version-controlled infrastructure definitions.

## Technologies Used

| Technology | Purpose |
|---|---|
| AWS CloudFormation | Infrastructure as Code |
| Amazon VPC | Cloud networking |
| AWS Subnets | Network segmentation |
| AWS CLI | Deployment and verification |
| CloudFormation Change Sets | Infrastructure change management |
| YAML | Declarative infrastructure definition |
| Windows PowerShell | Command-line execution |
| Visual Studio Code | Infrastructure development |
| Git and GitHub | Version control |
| Mermaid | Architecture visualization |

## Architecture

```mermaid
flowchart TB
    subgraph AWS["AWS Region - us-east-2 (Ohio)"]
        subgraph VPC["Amazon VPC - 10.0.0.0/16"]
            direction LR

            subgraph AZ1["Availability Zone - us-east-2a"]
                direction TB
                P1["Public Subnet AZ1<br/>10.0.1.0/24"]
                A1["Private Application AZ1<br/>10.0.2.0/24"]
                D1["Private Database AZ1<br/>10.0.3.0/24"]
            end

            subgraph AZ2["Availability Zone - us-east-2b"]
                direction TB
                P2["Public Subnet AZ2<br/>10.0.4.0/24"]
                A2["Private Application AZ2<br/>10.0.5.0/24"]
                D2["Private Database AZ2<br/>10.0.6.0/24"]
            end
        end
    end

    classDef public fill:#dcfce7,stroke:#16a34a,color:#14532d
    classDef app fill:#dbeafe,stroke:#2563eb,color:#1e3a8a
    classDef database fill:#f3e8ff,stroke:#9333ea,color:#581c87

    class P1,P2 public
    class A1,A2 app
    class D1,D2 database
```

The two public subnets use a shared public route table with an active Internet Gateway route. The four private subnets implicitly use the main route table, which contains only the local VPC route. Workload connectivity testing and additional traffic filtering remain future enhancements.

## VPC Configuration

| Property | Configuration |
|---|---|
| VPC Name | jotega-cloudformation-vpc |
| Stack Name | vpc-stack |
| Logical Resource ID | MyVPC |
| AWS Region | us-east-2 - Ohio |
| IPv4 CIDR Block | 10.0.0.0/16 |
| Total IPv4 Address Space | 65,536 |
| DNS Support | Enabled |
| DNS Hostnames | Enabled |
| Instance Tenancy | Default |
| Default VPC | No |
| VPC State | Available |
| Stack Status | UPDATE_COMPLETE |

## Subnet Configuration

| Subnet | CIDR Block | Availability Zone | Auto Public IP | State |
|---|---|---|---|---|
| PublicSubnetAZ1 | 10.0.1.0/24 | us-east-2a | Enabled | Available |
| PrivateAppSubnetAZ1 | 10.0.2.0/24 | us-east-2a | Disabled | Available |
| PrivateDBSubnetAZ1 | 10.0.3.0/24 | us-east-2a | Disabled | Available |
| PublicSubnetAZ2 | 10.0.4.0/24 | us-east-2b | Enabled | Available |
| PrivateAppSubnetAZ2 | 10.0.5.0/24 | us-east-2b | Disabled | Available |
| PrivateDBSubnetAZ2 | 10.0.6.0/24 | us-east-2b | Disabled | Available |

Each /24 subnet contains 256 IPv4 addresses. AWS reserves five addresses per subnet, leaving 251 usable addresses.

The six subnets provide a combined capacity of 1,506 usable IPv4 addresses.

## CloudFormation Template

The complete infrastructure definition is available in:

[vpc.yaml](./vpc.yaml)

The template provisions:

- One Amazon Virtual Private Cloud.
- Two public-designated subnets.
- Two private application-designated subnets.
- Two private database-designated subnets.
- DNS support and DNS hostnames.
- Resource naming tags.
- Availability Zone selection.
- Automatic public IP assignment controls.

### CloudFormation Intrinsic Functions

| Function | Purpose |
|---|---|
| !Ref | References the VPC resource |
| !GetAZs | Retrieves Availability Zones |
| !Select | Selects a specific Availability Zone |

## Prerequisites

- An active AWS account.
- AWS CLI installed and configured.
- Appropriate IAM permissions.
- Git installed.
- Visual Studio Code or another text editor.

## Infrastructure Deployment Workflow

```mermaid
flowchart TD
    A[Develop CloudFormation Template] --> B[Validate Template]
    B --> C[Create Change Set]
    C --> D[Review Proposed Changes]
    D --> E[Execute Change Set]
    E --> F[Verify Stack Status]
    F --> G[Verify AWS Resources]
    G --> H[Document and Version Control]
```

## Phase 1: Initial VPC Deployment

The initial phase established a custom VPC with DNS support and DNS hostnames enabled.

### Validate CloudFormation Template

```powershell
aws cloudformation validate-template --template-body file://vpc.yaml --region us-east-2
```

### Create CloudFormation Stack

```powershell
aws cloudformation create-stack --stack-name vpc-stack --template-body file://vpc.yaml --region us-east-2
```

### Wait for Deployment Completion

```powershell
aws cloudformation wait stack-create-complete --stack-name vpc-stack --region us-east-2
```

The original VPC deployment returned:

```text
CREATE_COMPLETE
```

For a fresh deployment, the current expanded template provisions all 13 CloudFormation-managed resources together. The phased commands below document the historical deployment process.

## Phase 2: Multi-AZ Infrastructure Expansion

The existing CloudFormation template was extended to provision six subnets across two Availability Zones without replacing the original VPC.

### Validate Updated Template

```powershell
aws cloudformation validate-template --template-body file://vpc.yaml --region us-east-2
```

Template validation completed successfully.

### Create CloudFormation Change Set

```powershell
aws cloudformation create-change-set --stack-name vpc-stack --change-set-name add-six-subnets --change-set-type UPDATE --template-body file://vpc.yaml --region us-east-2
```

### Wait for Change Set

```powershell
aws cloudformation wait change-set-create-complete --stack-name vpc-stack --change-set-name add-six-subnets --region us-east-2
```

### Review Proposed Infrastructure Changes

```powershell
aws cloudformation describe-change-set --stack-name vpc-stack --change-set-name add-six-subnets --region us-east-2 --query "Changes[*].ResourceChange.[Action,LogicalResourceId,ResourceType,Replacement]" --output table
```

### Change Set Results

| Action | Resource | Resource Type |
|---|---|---|
| Add | PublicSubnetAZ1 | AWS::EC2::Subnet |
| Add | PrivateAppSubnetAZ1 | AWS::EC2::Subnet |
| Add | PrivateDBSubnetAZ1 | AWS::EC2::Subnet |
| Add | PublicSubnetAZ2 | AWS::EC2::Subnet |
| Add | PrivateAppSubnetAZ2 | AWS::EC2::Subnet |
| Add | PrivateDBSubnetAZ2 | AWS::EC2::Subnet |

The change set confirmed six resource additions with no existing resource deletions or replacements.

### Execute Change Set

```powershell
aws cloudformation execute-change-set --stack-name vpc-stack --change-set-name add-six-subnets --region us-east-2
```

### Wait for Stack Update

```powershell
aws cloudformation wait stack-update-complete --stack-name vpc-stack --region us-east-2
```

### Verify Stack Status

```powershell
aws cloudformation describe-stacks --stack-name vpc-stack --region us-east-2 --query "Stacks[0].StackStatus" --output text
```

Result:

```text
UPDATE_COMPLETE
```

## Infrastructure Verification

### Retrieve VPC ID

```powershell
$vpcId = aws cloudformation describe-stack-resource --stack-name vpc-stack --logical-resource-id MyVPC --region us-east-2 --query "StackResourceDetail.PhysicalResourceId" --output text
```

### Verify Deployed Subnets

```powershell
aws ec2 describe-subnets --filters "Name=vpc-id,Values=$vpcId" --region us-east-2 --query "Subnets[*].[Tags[?Key=='Name'].Value|[0],CidrBlock,AvailabilityZone,State,MapPublicIpOnLaunch]" --output table
```

Verification confirmed:

- All six subnets were available.
- Three subnets were deployed in us-east-2a.
- Three subnets were deployed in us-east-2b.
- All CIDR blocks were non-overlapping.
- Automatic public IP assignment was disabled for application and database subnets.

### Verify CloudFormation Resources

```powershell
aws cloudformation list-stack-resources --stack-name vpc-stack --region us-east-2 --query "StackResourceSummaries[*].[LogicalResourceId,ResourceType,ResourceStatus]" --output table
```

### Verified Deployment Results

| Logical Resource ID | Resource Type | Status |
|---|---|---|
| MyVPC | AWS::EC2::VPC | CREATE_COMPLETE |
| PublicSubnetAZ1 | AWS::EC2::Subnet | CREATE_COMPLETE |
| PrivateAppSubnetAZ1 | AWS::EC2::Subnet | CREATE_COMPLETE |
| PrivateDBSubnetAZ1 | AWS::EC2::Subnet | CREATE_COMPLETE |
| PublicSubnetAZ2 | AWS::EC2::Subnet | CREATE_COMPLETE |
| PrivateAppSubnetAZ2 | AWS::EC2::Subnet | CREATE_COMPLETE |
| PrivateDBSubnetAZ2 | AWS::EC2::Subnet | CREATE_COMPLETE |

All seven resources from the initial VPC and subnet deployment were successfully verified. Phase 3 subsequently expanded the stack to 13 managed resources.

### Verify DNS Configuration

```powershell
aws ec2 describe-vpc-attribute --vpc-id $vpcId --attribute enableDnsSupport --region us-east-2

aws ec2 describe-vpc-attribute --vpc-id $vpcId --attribute enableDnsHostnames --region us-east-2
```

Both DNS attributes returned true during the original VPC deployment.

The original VPC was also independently verified through the AWS Management Console.

## Cloud Security Considerations

### Network Segmentation

The VPC is divided into six non-overlapping subnets representing separate public-facing, application, and database tiers.

Public and private routing separation has been verified. Additional security groups and network ACL controls are required to enforce workload-level traffic isolation between tiers.

### Public IP Exposure Reduction

Automatic public IPv4 assignment is disabled for application and database subnets.

This reduces unintended public IP assignment but does not independently guarantee private connectivity.

### Infrastructure Integrity

CloudFormation provides a declarative infrastructure definition that supports consistent, repeatable, and reviewable deployments.

### Controlled Change Management

CloudFormation change sets were used to inspect proposed infrastructure modifications before execution.

This reduced the risk of unintended resource replacement and deletion.

### Least Privilege

Infrastructure provisioning should be performed using IAM identities with only the permissions required for the intended operation.

### Availability and Resilience

Distributing subnets across two Availability Zones establishes the network foundation for resilient workloads.

Workload redundancy, load balancing, and failover mechanisms are required to achieve operational high availability.

### Configuration Management

Git and GitHub provide infrastructure version control, change visibility, and operational accountability.

### Infrastructure Drift

CloudFormation drift detection can identify supported resources that have been modified outside the stack.

Automated drift detection remains a future enhancement.

### Security Validation

Template validation was performed before deployment, followed by change set review and independent resource verification.

Successful template validation alone does not guarantee infrastructure security.

## Security Validation Matrix

| Security Control | Status |
|---|---|
| Non-overlapping CIDR blocks | Verified |
| Multi-AZ subnet distribution | Verified |
| Application subnet auto public IP disabled | Verified |
| Database subnet auto public IP disabled | Verified |
| CloudFormation template validation | Passed |
| Infrastructure change set review | Completed |
| Existing VPC preservation | Verified |
| Resource deployment verification | Passed |
| Public and private routing separation | Verified |
| Security group hardening | Planned |
| Network ACL hardening | Planned |
| VPC Flow Logs | Planned |

## Troubleshooting

During the initial VPC deployment, I encountered several YAML formatting issues:

- Missing spaces after key-value separators.
- Incorrect property indentation.
- Missing AWS resource type declarations.
- Incorrect resource tag formatting.

I resolved these issues by correcting the YAML structure and validating the template before deployment.

During the multi-AZ expansion, I inspected the existing VPC and confirmed that no subnets had previously been deployed.

I also reviewed the CloudFormation change set to ensure that the proposed changes would not replace the existing VPC.

This reinforced the importance of understanding the current infrastructure state before implementing changes.

## Deployment Results

- [x] Initial VPC provisioned.
- [x] YAML formatting issues resolved.
- [x] DNS support and hostnames verified.
- [x] Six subnet definitions configured.
- [x] CloudFormation template validated.
- [x] CloudFormation change set reviewed.
- [x] Three AZ1 subnets deployed.
- [x] Three AZ2 subnets deployed.
- [x] UPDATE_COMPLETE status confirmed.
- [x] All six subnets verified.
- [x] All seven CloudFormation resources verified.
- [x] Existing VPC preserved.
- [x] Architecture documentation updated.

## Lessons Learned

This project strengthened my practical understanding of:

- AWS networking and CIDR planning.
- Multi-Availability Zone architecture.
- Infrastructure as Code.
- CloudFormation intrinsic functions.
- Infrastructure lifecycle management.
- Controlled infrastructure changes.
- Network segmentation.
- Cloud security fundamentals.
- Independent infrastructure verification.
- Technical documentation.

My biggest takeaway is that successful cloud infrastructure deployment is not simply about creating resources.

It is also about understanding the architecture, reviewing changes, reducing security risks, validating configurations, and ensuring that infrastructure remains maintainable.

## Practical Application

I intend to apply these skills when designing and managing cloud environments that require:

- Repeatable infrastructure provisioning.
- Security-conscious network architecture.
- Controlled infrastructure changes.
- Reduced configuration inconsistencies.
- Resilient application infrastructure.
- Auditable infrastructure definitions.
- DevSecOps practices.

## Future Enhancements

- [x] Internet Gateway provisioning.
- [x] Public route table configuration.
- [ ] Dedicated private route tables.
- [x] Public subnet route table associations.
- [ ] NAT Gateway configuration where required.
- [ ] Security Groups and Network ACL hardening.
- [ ] VPC Flow Logs.
- [ ] VPC endpoints.
- [ ] VPC Block Public Access evaluation.
- [ ] Automated infrastructure drift detection.
- [ ] Infrastructure security scanning.
- [ ] CI/CD integration.

Checked items have been implemented and verified. Unchecked items remain future enhancements.

## Cost Considerations

Amazon VPCs and subnets do not have additional hourly charges by themselves.

Future resources such as NAT Gateways, EC2 instances, public IPv4 addresses, and logging services may incur additional AWS charges.

## Resource Cleanup

Only execute these commands when the infrastructure is no longer required.

```powershell
aws cloudformation delete-stack --stack-name vpc-stack --region us-east-2
```

```powershell
aws cloudformation wait stack-delete-complete --stack-name vpc-stack --region us-east-2
```

Remove dependent resources before deleting the stack.

## Project Structure

```text
AWS-CloudFormation-VPC/
|-- README.md
|-- vpc.yaml
|-- aws-vpc-routing-resource-map.png
```

## Conclusion

This project demonstrates the successful expansion of an AWS VPC into a multi-AZ network foundation using CloudFormation and Infrastructure as Code.

It combines practical cloud networking, infrastructure automation, controlled change management, resource verification, and security-conscious engineering.

The project establishes the foundation for building secure, scalable, and resilient AWS workloads.

## Acknowledgments

Cloud Engineer Academy - Practical Cloud Engineering and Infrastructure as Code learning.

## Author

**Julius Otega**

Cybersecurity | Cloud Engineering | Cloud Security | DevSecOps

GitHub: https://github.com/jotega2000

---

Building secure, scalable, and resilient cloud infrastructure through automation and security-first engineering.


## Phase 3: Internet Gateway and Network Routing Deployment

### Overview

The existing multi-AZ VPC architecture was extended with
Internet Gateway and public routing infrastructure using
AWS CloudFormation.

The deployment preserved the existing VPC and all six
subnets while introducing controlled public internet routing.

### Deployment Achievements

| Metric | Result |
|---|---|
| CloudFormation-managed resources | 13 |
| New resources deployed | 6 |
| Existing resource modifications | 0 |
| Existing resource replacements | 0 |
| Resource deletions | 0 |
| Internet Gateways | 1 |
| Total VPC route tables | 2 |
| Explicit public subnet associations | 2 |
| Private subnets with local-only routing | 4 |
| Failed resources | 0 |
| Final stack status | UPDATE_COMPLETE |

### AWS Console Resource Map

The following screenshot provides visual evidence of the
deployed AWS network architecture.

![AWS VPC Routing Resource Map](./aws-vpc-routing-resource-map.png)

### Network Routing Architecture

```mermaid
flowchart TB
    Internet((Internet))

    subgraph VPC["AWS VPC - 10.0.0.0/16"]
        IGW["Internet Gateway"]
        PRT["Public Route Table"]
        MRT["Main Route Table - Local Only"]

        subgraph AZ1["us-east-2a"]
            P1["Public - 10.0.1.0/24"]
            A1["Private App - 10.0.2.0/24"]
            D1["Private DB - 10.0.3.0/24"]
        end

        subgraph AZ2["us-east-2b"]
            P2["Public - 10.0.4.0/24"]
            A2["Private App - 10.0.5.0/24"]
            D2["Private DB - 10.0.6.0/24"]
        end

        P1 --- PRT
        P2 --- PRT
        PRT --> IGW
        A1 --- MRT
        D1 --- MRT
        A2 --- MRT
        D2 --- MRT
    end

    IGW --- Internet

    classDef public fill:#dcfce7,stroke:#16a34a,color:#14532d
    classDef private fill:#dbeafe,stroke:#2563eb,color:#1e3a8a
    classDef routing fill:#f3e8ff,stroke:#9333ea,color:#581c87

    class P1,P2 public
    class A1,A2,D1,D2 private
    class IGW,PRT,MRT routing
```

### CloudFormation Resources Added

| Logical Resource ID | AWS Resource Type | Status |
|---|---|---|
| MyInternetGateway | AWS::EC2::InternetGateway | CREATE_COMPLETE |
| AttachInternetGateway | AWS::EC2::VPCGatewayAttachment | CREATE_COMPLETE |
| PublicRouteTable | AWS::EC2::RouteTable | CREATE_COMPLETE |
| PublicDefaultRoute | AWS::EC2::Route | CREATE_COMPLETE |
| PublicSubnetAZ1Association | AWS::EC2::SubnetRouteTableAssociation | CREATE_COMPLETE |
| PublicSubnetAZ2Association | AWS::EC2::SubnetRouteTableAssociation | CREATE_COMPLETE |

### Routing Configuration

#### Public Route Table

| Destination | Target | State |
|---|---|---|
| 10.0.0.0/16 | local | active |
| 0.0.0.0/0 | Internet Gateway | active |

Both public subnets are explicitly associated with this
shared route table.

#### Main Route Table

| Destination | Target | State |
|---|---|---|
| 10.0.0.0/16 | local | active |

The four private subnets implicitly use the main route table.

No direct Internet Gateway route or NAT Gateway route
is configured for these private subnets.

### Subnet Routing Verification

| Subnet | Route Table | Direct Internet Route |
|---|---|---|
| PublicSubnetAZ1 | Public | Yes |
| PublicSubnetAZ2 | Public | Yes |
| PrivateAppSubnetAZ1 | Main | No |
| PrivateAppSubnetAZ2 | Main | No |
| PrivateDBSubnetAZ1 | Main | No |
| PrivateDBSubnetAZ2 | Main | No |

### Controlled Infrastructure Deployment

The routing infrastructure was deployed using a CloudFormation
Change Set rather than applying unreviewed infrastructure changes.

#### Validate Template

```powershell
aws cloudformation validate-template --template-body file://vpc.yaml --region us-east-2
```

#### Create Change Set

```powershell
aws cloudformation create-change-set --stack-name vpc-stack --change-set-name add-igw-and-routing --change-set-type UPDATE --template-body file://vpc.yaml --region us-east-2
```

#### Wait for Change Set

```powershell
aws cloudformation wait change-set-create-complete --stack-name vpc-stack --change-set-name add-igw-and-routing --region us-east-2
```

#### Review Proposed Changes

```powershell
aws cloudformation describe-change-set --stack-name vpc-stack --change-set-name add-igw-and-routing --region us-east-2 --query "Changes[*].ResourceChange.[Action,LogicalResourceId,ResourceType,Replacement]" --output table --no-cli-pager
```

The Change Set confirmed six additions with zero modifications,
deletions or replacements of existing resources.

#### Execute Change Set

```powershell
aws cloudformation execute-change-set --stack-name vpc-stack --change-set-name add-igw-and-routing --region us-east-2
```

#### Wait for Deployment

```powershell
aws cloudformation wait stack-update-complete --stack-name vpc-stack --region us-east-2
```

#### Verify Stack Status

```powershell
aws cloudformation describe-stacks --stack-name vpc-stack --region us-east-2 --query "Stacks[0].StackStatus" --output text
```

Result:

```text
UPDATE_COMPLETE
```

### Independent Infrastructure Verification

```powershell
$vpcId = aws cloudformation describe-stack-resource --stack-name vpc-stack --logical-resource-id MyVPC --region us-east-2 --query "StackResourceDetail.PhysicalResourceId" --output text
```

#### Verify All CloudFormation Resources

```powershell
aws cloudformation list-stack-resources --stack-name vpc-stack --region us-east-2 --query "StackResourceSummaries[*].[LogicalResourceId,ResourceType,ResourceStatus]" --output table --no-cli-pager
```

All 13 CloudFormation-managed resources returned CREATE_COMPLETE.

#### Verify Internet Gateway Attachment

```powershell
aws ec2 describe-internet-gateways --filters "Name=attachment.vpc-id,Values=$vpcId" --region us-east-2 --output json --no-cli-pager
```

#### Verify Route Tables and Subnet Associations

```powershell
aws ec2 describe-route-tables --filters "Name=vpc-id,Values=$vpcId" --region us-east-2 --output json --no-cli-pager
```

Verification confirmed:

- Internet Gateway attached to the intended VPC.
- Public route table configured with an active default route.
- Both public subnets explicitly associated.
- Main route table contains only the local VPC route.
- Four private subnets have no direct internet route.
- Existing VPC and six subnets preserved.
- Architecture visually inspected in the AWS Console.

### Security Considerations

The deployment establishes routing separation between public
and private network tiers.

However, routing separation does not independently guarantee
complete workload isolation or secure internet connectivity.

Additional security controls include:

- Least-privilege security groups.
- Network ACL configuration.
- Controlled outbound connectivity.
- VPC Flow Logs and monitoring.
- Infrastructure security scanning.
- Automated configuration and drift detection.

No NAT Gateways or workload-specific security controls
were deployed during this phase.

Live workload connectivity testing remains a future enhancement.

### Technical Lessons Learned

This deployment strengthened my understanding of:

- Internet Gateway provisioning and attachment.
- AWS route table configuration.
- Explicit and implicit subnet associations.
- Default IPv4 routing.
- CloudFormation resource dependencies using DependsOn.
- Infrastructure change management using Change Sets.
- Independent verification using AWS CLI.
- Public and private network routing separation.

My key takeaway is that successful infrastructure deployment
does not automatically guarantee correct network configuration.

Infrastructure must be reviewed, deployed, independently
verified and tested against its intended security requirements.

### Phase 3 Completion Checklist

- [x] Back up existing infrastructure template.
- [x] Define Internet Gateway resources.
- [x] Configure public route table.
- [x] Configure default internet route.
- [x] Associate both public subnets.
- [x] Validate CloudFormation template.
- [x] Review CloudFormation Change Set.
- [x] Deploy routing infrastructure.
- [x] Confirm UPDATE_COMPLETE.
- [x] Verify all 13 managed resources.
- [x] Verify Internet Gateway attachment.
- [x] Verify public and private routing.
- [x] Inspect AWS Console resource map.
- [x] Capture deployment evidence.
- [ ] Implement additional workload security controls.
- [ ] Perform live connectivity testing.
