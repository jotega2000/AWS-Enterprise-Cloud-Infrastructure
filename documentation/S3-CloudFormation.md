**AWS CloudFormation – S3 Bucket Deployment**



**Project Overview**



This project demonstrates automated AWS infrastructure provisioning using Infrastructure as Code (IaC), AWS CloudFormation, YAML, and the AWS CLI.



Technologies Used



- AWS CloudFormation

- Amazon S3

- AWS CLI

- YAML

- Windows PowerShell

- Git and GitHub



**Project Objectives**



- Automate AWS infrastructure provisioning.

- Create and validate CloudFormation templates.

- Deploy and update an Amazon S3 bucket.

- Investigate and resolve infrastructure deployment failures.

- Manage CloudFormation resource ownership and replacement.



**Architecture**



Cloud Engineer → YAML Template → AWS CLI → AWS CloudFormation → Amazon S3



Final Deployment Configuration



| Component | Configuration |

|---|---|

| CloudFormation Stack | s3-bucket-stack |

| S3 Bucket | jotega-s3-bucket-yaml |

| AWS Region | us-east-2 (Ohio) |

| Resource Type | AWS::S3::Bucket |

| Final Stack Status | UPDATE\_COMPLETE |



**Troubleshooting and Root Cause Analysis**



Challenge 1: S3 Bucket Naming Conflict



The initial deployment failed with a ROLLBACK\_COMPLETE status due to an existing S3 bucket with the same name.



**Resolution**:



- Investigated CloudFormation deployment events.

- Identified NAME\_CONFLICT\_VALIDATION as the root cause.

- Deleted the failed stack.

- Implemented dynamic bucket naming using the !Sub intrinsic function and AWS pseudo parameters.

- Successfully redeployed the infrastructure.



**Challenge 2: CloudFormation Resource Ownership Conflict**



An attempt to replace the dynamically named bucket with the preferred bucket name resulted in UPDATE\_ROLLBACK\_COMPLETE.



The investigation revealed that the original bucket remained associated with an older CloudFormation stack, despite having been manually deleted.



**Resolution**:



- Analyzed CloudFormation stack events.

- Identified the conflicting CloudFormation stack.

- Inspected the old stack resources.

- Deleted the obsolete stack.

- Updated the active CloudFormation stack.

- Successfully replaced the S3 bucket.



**Final Results**



- CloudFormation template validation: Successful

- Infrastructure deployment: Successful

- Bucket naming conflict: Resolved

- Resource ownership conflict: Resolved

- Resource replacement: Successful

- Final stack status: UPDATE\_COMPLETE

- S3 bucket creation: Verified using AWS CLI



**Skills Demonstrated**



- Infrastructure as Code (IaC)

- Cloud infrastructure automation

- AWS resource provisioning

- CloudFormation stack lifecycle management

- YAML template development

- Root cause analysis

- Infrastructure troubleshooting

- Dynamic resource naming

- Infrastructure drift awareness

- Resource replacement and dependency management



**Key Lessons Learned**



- Amazon S3 bucket names must be globally unique within an AWS partition.

- CloudFormation-managed resources should be managed through their associated stacks.

- Manually deleting managed resources can introduce infrastructure drift.

- CloudFormation events provide valuable information for troubleshooting deployment failures.

- Changing an S3 bucket name through CloudFormation requires resource replacement.



**Author**



Julius Otega



Cloud Engineering | Cybersecurity | DevSecOps

