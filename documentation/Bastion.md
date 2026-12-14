# Secure AWS Bastion Host Deployment Using CloudFormation

## Project Overview

This project demonstrates the deployment, configuration, security hardening, and verification of an AWS EC2 Bastion host using Infrastructure as Code (IaC) with AWS CloudFormation.

The objective was to establish a controlled administrative access point within an existing AWS Virtual Private Cloud (VPC) while implementing and validating essential cloud security controls.

This project was completed as part of my hands-on training at Cloud Engineering Academy.

## Project Objectives

- Automate Bastion host deployment using CloudFormation.

- Implement least-privilege network access.

- Establish secure SSH connectivity.

- Verify SSH host identity using cryptographic fingerprints.

- Enforce IMDSv2.

- Implement EBS encryption at rest.

- Validate deployed security controls using the AWS CLI.

- Apply secure Linux file permissions.

## Architecture

```mermaid

flowchart TD

    A[Local Windows Workstation] -->|SSH TCP 22 - Trusted IP /32| B[Internet Gateway]

    subgraph VPC["AWS VPC - 10.0.0.0/16"]

        B --> C

        subgraph Public["Public Subnet - us-east-2a"]

            C[Bastion Security Group] --> D[EC2 Bastion Host]

            D --> E[Encrypted gp3 EBS Volume]

        end

    end

    F[AWS KMS] -.-> E

    G[AWS CloudFormation] -.-> C

    G -.-> D

```

## Technologies Used

| Technology | Purpose |

|---|---|

| AWS CloudFormation | Infrastructure automation |

| Amazon EC2 | Bastion host deployment |

| Amazon VPC | Network isolation |

| AWS Security Groups | Network access control |

| Amazon EBS | Persistent storage |

| AWS KMS | Encryption key management |

| Amazon Linux 2023 | Server operating system |

| AWS CLI | Deployment and security verification |

| SSH and SCP | Secure remote access and file transfer |

| YAML | Infrastructure definition |

| Git and GitHub | Version control and documentation |

## Infrastructure Configuration

| Component | Configuration |

|---|---|

| AWS Region | us-east-2 |

| Availability Zone | us-east-2a |

| VPC CIDR | 10.0.0.0/16 |

| Public Subnet CIDR | 10.0.0.0/20 |

| EC2 Instance Type | t3.micro |

| Operating System | Amazon Linux 2023 |

| Storage | 8 GB gp3 |

| EBS Encryption | Enabled |

| IMDSv2 | Required |

| SSH Port | TCP 22 |

| SSH Source | Trusted public IPv4 address /32 |

## Security Controls Implemented

### 1. Least-Privilege Network Access

Inbound SSH access is restricted to a single trusted public IPv4 address using a /32 CIDR block.

No unrestricted inbound SSH access is permitted.

### 2. IMDSv2 Enforcement

The EC2 instance requires session-based metadata authentication through IMDSv2, helping mitigate certain server-side request forgery (SSRF) attacks.

### 3. Encryption at Rest

The EC2 root EBS volume is encrypted using AWS KMS, providing protection for data stored on the underlying volume.

### 4. SSH Authentication

RSA key-based authentication was used to establish administrative access to the Bastion host.

### 5. SSH Host Identity Verification

The ED25519 host fingerprint presented during the SSH connection was independently compared against the AWS EC2 system log.

The fingerprints matched successfully.

### 6. Linux File Permissions

During the controlled academy SCP exercise, private key permissions were restricted using:

```bash

chmod 400 bastion.pem

```

This prevents group members and other ordinary users from accessing the private key through standard file permissions.

### 7. Source Code Security

A .gitignore file was implemented to reduce the risk of accidentally committing private keys, credentials, local deployment parameters, and sensitive logs.

## Deployment Instructions

### Prerequisites

- AWS account

- Configured AWS CLI

- Existing VPC and public subnet

- Internet Gateway and appropriate routing

- Existing EC2 key pair

- Appropriate AWS IAM permissions

### Validate the CloudFormation Template

```powershell

aws cloudformation validate-template `

  --template-body file://bastion.yaml

```

### Configure Deployment Parameters

```powershell

$VpcId = "YOUR_VPC_ID"

$SubnetId = "YOUR_PUBLIC_SUBNET_ID"

$KeyName = "bastion"

$MyIP = (Invoke-RestMethod -Uri "https://checkip.amazonaws.com").Trim()

$SSHCidr = "$MyIP/32"

```

### Deploy the CloudFormation Stack

```powershell

aws cloudformation create-stack `

  --stack-name bastion-stack `

  --template-body file://bastion.yaml `

  --parameters `

    "ParameterKey=VpcId,ParameterValue=$VpcId" `

    "ParameterKey=PublicSubnetId,ParameterValue=$SubnetId" `

    "ParameterKey=KeyName,ParameterValue=$KeyName" `

    "ParameterKey=SSHCidr,ParameterValue=$SSHCidr" `

  --region us-east-2

```

### Verify Deployment

```powershell

aws cloudformation describe-stacks `

  --stack-name bastion-stack `

  --query "Stacks[0].StackStatus" `

  --output text

```

Expected result:

```text

CREATE_COMPLETE

```

### Retrieve the Bastion Public IP

```powershell

$BastionIP = aws cloudformation describe-stacks `

  --stack-name bastion-stack `

  --query "Stacks[0].Outputs[?OutputKey=='BastionPublicIP'].OutputValue | [0]" `

  --output text

```

### Test Network Connectivity

```powershell

Test-NetConnection -ComputerName $BastionIP -Port 22

```

Expected result:

```text

TcpTestSucceeded : True

```

### Establish SSH Connectivity

```powershell

ssh -i "$HOME\Downloads\bastion.pem" "ec2-user@$BastionIP"

```

Verify the SSH host fingerprint against the EC2 system log before accepting the connection.

## Security Verification Results

All 13 planned deployment and security verification checks passed.

| Verification | Result |

|---|---|

| CloudFormation deployment | Passed |

| Public subnet configuration | Passed |

| Internet Gateway connectivity | Passed |

| TCP port 22 connectivity | Passed |

| SSH authentication | Passed |

| SSH host fingerprint verification | Passed |

| SCP file transfer | Passed |

| Linux private key permissions | Passed |

| Least-privilege inbound access | Passed |

| IMDSv2 enforcement | Passed |

| EBS encryption | Passed |

| AWS KMS integration | Passed |

| CloudFormation resource ownership | Passed |

## Security Limitations and Future Improvements

This project is a controlled cloud engineering lab rather than a fully production-hardened environment.

Future improvements include:

- Implementing restrictive outbound security group rules.

- Configuring AWS Systems Manager Session Manager.

- Replacing private key copying with SSH ProxyJump.

- Enabling VPC Flow Logs and centralized monitoring.

- Implementing automated CloudFormation security scanning.

- Integrating infrastructure deployment with CI/CD pipelines.

- Implementing automated configuration compliance checks.

Private keys should not be stored on Bastion hosts in production. The remote private key copy used during the academy exercise should be removed when no longer required.

## Lessons Learned

This project reinforced the importance of integrating security into infrastructure deployment from the beginning rather than treating it as an additional step after provisioning.

I also learned that successfully deploying infrastructure does not automatically mean it is securely configured. Security controls must be independently verified against the actual deployed environment.

Using CloudFormation and the AWS CLI allowed me to build repeatable infrastructure while developing practical cloud security auditing skills.

## Resource Cleanup

After completing the lab and any dependent exercises, delete the CloudFormation stack to avoid unnecessary AWS charges.

```powershell

aws cloudformation delete-stack `

  --stack-name bastion-stack `

  --region us-east-2

```

## Skills Demonstrated

- Cloud Security Engineering

- Infrastructure as Code

- AWS Infrastructure Automation

- Network Security

- Least-Privilege Access

- Linux Administration

- Cryptographic Host Verification

- Cloud Security Auditing

- Data Encryption

- Infrastructure Troubleshooting

- Technical Documentation

## Author

Julius Otega

Cloud Engineering | Cybersecurity | Infrastructure as Code

## Acknowledgments

Cloud Engineering Academy — Soleyman Shahir

Hands-on cloud engineering and infrastructure security training.
