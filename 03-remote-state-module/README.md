# Terraform Remote State and Reusable Module Lab

This lab integrates the practical concepts from chapter 3 of the Terraform course.

## Objectives

- Build a reusable Terraform network module.
- Create a simulated AWS VPC and subnet with LocalStack.
- Start with local Terraform State.
- Create an S3-compatible State bucket in LocalStack.
- Enable State locking and server-side encryption.
- Migrate local State to the remote backend.
- Verify that the infrastructure remains unchanged after migration.
- Keep Terraform State and local execution artifacts out of Git.

## Local architecture

```text
Terraform
├── Root module: dev
│   └── Child module: network
│       ├── VPC
│       └── Subnet
│
├── AWS provider
│   └── LocalStack EC2 API
│
└── S3 backend
    └── LocalStack S3
        └── dev/network/terraform.tfstate
```

## Environment

- Terraform
- Docker Desktop
- LocalStack Community 3.8.1
- Minikube
- Kubernetes
- PowerShell
- Git
- GitHub
- Visual Studio Code

> LocalStack simulates AWS services locally. This lab does not deploy resources to a real AWS account.

## Repository structure

```text
03-remote-state-module/
├── .gitignore
├── README.md
├── modules/
│   └── network/
│       ├── variables.tf
│       ├── main.tf
│       └── outputs.tf
└── dev/
    ├── versions.tf
    ├── provider.tf
    ├── main.tf
    ├── outputs.tf
    ├── backend.tf.example
    └── backend.tf
```

## Learning workflow

The lab is completed in two phases.

### Phase 1: Local State

1. Create a reusable Terraform network module.
2. Define module input variables.
3. Create a VPC and subnet in LocalStack.
4. Expose the VPC and subnet IDs as module outputs.
5. Call the module from the `dev` root module.
6. Run `terraform init`.
7. Run `terraform validate`.
8. Run `terraform plan`.
9. Run `terraform apply`.
10. Inspect the local State with `terraform state list`.

### Phase 2: Remote State

1. Create an S3-compatible bucket in LocalStack.
2. Enable bucket versioning.
3. Configure an S3 backend.
4. Enable native State locking.
5. Enable server-side encryption.
6. Migrate the local State with `terraform init -migrate-state`.
7. Confirm that the resources remain in the State.
8. Run a second `terraform plan`.
9. Verify that Terraform reports no infrastructure changes.
10. Confirm that the State object exists in LocalStack S3.

## Terraform concepts demonstrated

### Reusable module

The `modules/network` directory is a Terraform child module.

It receives the following input variables:

- `vpc_cidr`
- `subnet_cidr`
- `environment`

It creates:

- one simulated AWS VPC;
- one simulated AWS subnet.

It returns:

- `vpc_id`;
- `subnet_id`.

### Root module

The `dev` directory is the root module for the development environment.

It:

- configures the AWS provider;
- points AWS API calls to LocalStack;
- calls the reusable network module;
- provides environment-specific CIDR values;
- exposes selected child-module outputs;
- configures the remote backend.

### State migration

The infrastructure is initially created using local Terraform State.

After the LocalStack S3 bucket is available, the backend configuration is activated and the State is migrated using:

```powershell
terraform init -migrate-state
```

Terraform copies the existing State to the configured S3-compatible backend without recreating the infrastructure.

### State locking

The S3 backend uses:

```hcl
use_lockfile = true
```

This prevents two Terraform operations from modifying the same State simultaneously.

### State encryption

The backend uses:

```hcl
encrypt = true
```

This requests server-side encryption for the State stored in the S3-compatible backend.

### Git-safe State handling

The repository ignores:

- `.terraform/`;
- `terraform.tfstate`;
- State backup files;
- saved plan files;
- crash logs.

The provider lock file remains versioned:

```text
.terraform.lock.hcl
```

This records the exact provider versions selected during `terraform init`.

## Validation commands

The following commands are used to validate the project:

```powershell
terraform fmt -recursive
terraform validate
terraform plan
terraform state list
terraform output
```

After the State migration, the final plan should report:

```text
No changes. Your infrastructure matches the configuration.
```

## Verification checklist

- [x] Docker Desktop is running.
- [x] LocalStack is healthy.
- [x] Minikube is running.
- [x] Kubernetes node status is `Ready`.
- [x] `terraform fmt` succeeds.
- [x] `terraform validate` succeeds.
- [x] The VPC is created in LocalStack.
- [x] The subnet is created in LocalStack.
- [x] `terraform state list` shows both module resources.
- [x] The LocalStack State bucket exists.
- [x] Bucket versioning is enabled.
- [x] The backend uses State locking.
- [x] The backend uses encryption.
- [x] The local State is migrated successfully.
- [x] The remote State object exists in the bucket.
- [x] The final Terraform plan reports no changes.
- [x] No State file is tracked by Git.
- [x] `.terraform.lock.hcl` is tracked by Git.

## What I learned

- How Terraform root modules call reusable child modules.
- How input variables make infrastructure modules reusable.
- How resource references create implicit dependencies.
- How child-module outputs are consumed by a root module.
- How Terraform stores and uses State.
- How to migrate local State to an S3-compatible remote backend.
- Why State locking prevents concurrent modifications.
- Why Terraform State must not be committed to Git.
- How LocalStack can be used to practise AWS-oriented Terraform workflows locally.

## Portfolio relevance

This project demonstrates practical knowledge of:

- Infrastructure as Code;
- Terraform modules;
- input variables and outputs;
- provider configuration;
- LocalStack-based AWS simulation;
- local and remote Terraform State;
- State migration;
- State locking;
- server-side encryption;
- provider version pinning;
- Git-safe infrastructure workflows;
- idempotent infrastructure validation.

## Portfolio statement

> Built a local Terraform lab using Docker and LocalStack, including a reusable network module, an S3-compatible remote backend, native State locking, encryption, controlled State migration and Git-safe State handling.

## Limitations

- The lab uses LocalStack rather than a real AWS account.
- The project demonstrates Terraform architecture and workflow patterns locally.
- It does not represent production deployment experience in AWS.
- Minikube is part of the local sandbox but is not directly used by this chapter 3 exercise.