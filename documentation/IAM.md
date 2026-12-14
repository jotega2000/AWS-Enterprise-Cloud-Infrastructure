
# AWS CloudFormation – IAM User Provisioning

## Project Overview

This project demonstrates automated IAM user
provisioning using AWS CloudFormation and
Infrastructure as Code (IaC).

Completed as part of the Soleyman Cloud
Engineering Academy.

## Objectives

- Automate IAM user creation.
- Attach an AWS-managed read-only policy.
- Implement resource tagging and governance.
- Avoid provisioning long-lived access keys.
- Validate infrastructure using AWS CLI.
- Verify resources in the AWS Management Console.

## Technologies Used

- AWS CloudFormation
- AWS Identity and Access Management (IAM)
- AWS CLI
- YAML
- Visual Studio Code
- PowerShell
- Git and GitHub

## Architecture

    CloudFormation Template (iam.yaml)
                  |
                  v
           AWS CloudFormation
                  |
                  v
              IAM User
                  |
                  v
        AmazonS3ReadOnlyAccess

## Deployment Configuration

| Property | Value |
|---|---|
| Stack | my-iam-user-stack |
| IAM User | jotega-cloudformation-user |
| Region | us-east-2 |
| Policy | AmazonS3ReadOnlyAccess |
| Capability | CAPABILITY_NAMED_IAM |

## Template Validation

```powershell
aws cloudformation validate-template --template-body file://iam.yaml --region us-east-2
```

## Deployment

```powershell
aws cloudformation create-stack `
  --stack-name my-iam-user-stack `
  --template-body file://iam.yaml `
  --capabilities CAPABILITY_NAMED_IAM `
  --region us-east-2
```

## Verification

```powershell
aws cloudformation describe-stacks --stack-name my-iam-user-stack --region us-east-2 --query "Stacks[0].StackStatus" --output text

aws iam get-user --user-name jotega-cloudformation-user

aws iam list-attached-user-policies --user-name jotega-cloudformation-user

aws iam list-access-keys --user-name jotega-cloudformation-user
```

## Security Considerations

- Read-only permissions instead of administrative access.
- No long-lived access keys provisioned.
- No console password defined in the template.
- Explicit acknowledgment of named IAM resources.
- Resource tagging for governance.
- Production permissions should be restricted to
  specific resources.
- IAM roles and temporary credentials are preferred
  for production workloads.

## Deployment Results

- CloudFormation status: CREATE_COMPLETE
- IAM users provisioned: 1
- Managed policies attached: 1
- Access keys: 0
- API keys: 0
- Resource tags: 3

## Cleanup

To remove the resources created by this project:

```powershell
aws cloudformation delete-stack --stack-name my-iam-user-stack --region us-east-2
```

## Skills Demonstrated

- Identity and Access Management
- Infrastructure as Code
- Cloud Security Engineering
- IAM Policy Management
- Automated Identity Provisioning
- AWS Resource Governance
- Security Configuration Verification

## Author

Julius Otega

Cloud Engineering | Cybersecurity | IAM | DevSecOps

## Acknowledgment

Soleyman Cloud Engineering Academy

Completed: December 8, 2026
