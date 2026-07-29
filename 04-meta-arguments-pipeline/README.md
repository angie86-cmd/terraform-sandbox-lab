# Terraform Meta-Arguments and Multi-Environment Lab

## Overview

This laboratory demonstrates how Terraform can manage multiple isolated environments by combining:

- reusable Child Modules;
- Root Modules for `dev`, `staging`, and `prod`;
- `for_each` with stable Map keys;
- dynamic nested blocks;
- lifecycle protection;
- remote State;
- State locking and versioning;
- environment-specific variables;
- saved and reviewed Terraform plans;
- idempotence validation.

The infrastructure is executed against **LocalStack**, which simulates AWS services locally.

> This project demonstrates Terraform architecture and workflow concepts in a local sandbox. It does not represent production AWS experience.

---

## Learning context

This laboratory was created as the practical exercise for Chapter 4 of the VelpTEC Terraform Exkurs.

The chapter introduced advanced Terraform configuration concepts such as:

- meta-arguments;
- stable resource identities;
- lifecycle behavior;
- reusable modules;
- environment isolation;
- dynamic blocks;
- deployment pipelines.

A separate Make automation exercise may later extend this repository. That future automation is not part of the original Terraform exercise documented here.

---

## Architecture

```text
04-meta-arguments-pipeline/
├── README.md
│
├── modules/
│   └── web-environment/
│       ├── main.tf
│       ├── outputs.tf
│       └── variables.tf
│
├── environments/
│   ├── dev/
│   │   ├── backend.tf
│   │   ├── main.tf
│   │   ├── outputs.tf
│   │   ├── provider.tf
│   │   ├── terraform.tfvars
│   │   ├── variables.tf
│   │   ├── versions.tf
│   │   └── .terraform.lock.hcl
│   │
│   ├── staging/
│   │   ├── backend.tf
│   │   ├── main.tf
│   │   ├── outputs.tf
│   │   ├── provider.tf
│   │   ├── terraform.tfvars
│   │   ├── variables.tf
│   │   ├── versions.tf
│   │   └── .terraform.lock.hcl
│   │
│   └── prod/
│       ├── backend.tf
│       ├── main.tf
│       ├── outputs.tf
│       ├── provider.tf
│       ├── terraform.tfvars
│       ├── variables.tf
│       ├── versions.tf
│       └── .terraform.lock.hcl
│
└── automation/
    └── Reserved for a future Make integration
```

---

## Module and environment responsibilities

### Child Module

The shared module is located at:

```text
modules/web-environment
```

It defines the reusable infrastructure architecture:

- one VPC;
- one public subnet;
- one web security group;
- dynamic ingress rules;
- multiple compute instances;
- shared tags;
- lifecycle protection;
- outputs using stable Map keys.

The module acts as a reusable infrastructure blueprint.

### Root Modules

The following directories are executable Root Modules:

```text
environments/dev
environments/staging
environments/prod
```

Each Root Module:

- configures the provider;
- configures an independent backend;
- supplies environment-specific values;
- calls the shared Child Module;
- exposes the module outputs.

The Root Modules reuse the same architecture while maintaining separate configurations and States.

---

## Dependency flow

```text
terraform.tfvars
        ↓
Root Module variables
        ↓
Root Module calls the Child Module
        ↓
Child Module creates the resources
        ↓
AWS provider sends API operations to LocalStack
        ↓
Terraform stores resource identities in remote State
        ↓
Module outputs are exposed by the Root Module
```

Terraform derives dependencies from references.

For example:

```hcl
vpc_id = aws_vpc.this.id
```

establishes the following dependency:

```text
VPC
 ↓
Subnet
```

Terraform builds a dependency graph rather than executing the files sequentially like an imperative program.

---

## Stable resource identities with `for_each`

The compute instances are supplied as a Map:

```hcl
instances = {
  "web-01"    = "t3.micro"
  "web-02"    = "t3.micro"
  "worker-01" = "t3.small"
}
```

The module uses:

```hcl
resource "aws_instance" "web" {
  for_each = var.instances
}
```

Terraform therefore creates stable addresses such as:

```text
module.web_environment.aws_instance.web["web-01"]
module.web_environment.aws_instance.web["web-02"]
module.web_environment.aws_instance.web["worker-01"]
```

The Map key identifies the resource instance.

Adding a new key:

```hcl
"web-03" = "t3.micro"
```

produced the following plan:

```text
Plan: 1 to add, 0 to change, 0 to destroy.
```

The existing instances were not replaced or renumbered.

---

## Dynamic ingress blocks

The security group receives a List of ports:

```hcl
ingress_ports = [
  80,
  443,
  8080
]
```

The module converts the List to a Set:

```hcl
dynamic "ingress" {
  for_each = toset(var.ingress_ports)
}
```

This creates one nested ingress block for every distinct port.

Using `toset()`:

- removes duplicate values;
- removes positional identity;
- allows each port value to drive one generated block.

These generated ingress blocks belong to the security group. They are not independent Terraform Resources.

---

## Lifecycle protection

The compute instances use:

```hcl
lifecycle {
  create_before_destroy = true
  prevent_destroy       = true
}
```

### `create_before_destroy`

Terraform should create a replacement before deleting the existing instance when replacement is required.

### `prevent_destroy`

Terraform rejects a plan that would destroy a protected instance.

This behavior was tested by temporarily removing the `web-03` Map key.

Terraform detected that:

```text
module.web_environment.aws_instance.web["web-03"]
```

would have to be destroyed, but the operation was blocked by `prevent_destroy`.

After restoring the Map key, the plan returned to:

```text
No changes. Your infrastructure matches the configuration.
```

---

## Environment isolation

Each environment uses:

- its own Root Module;
- its own network range;
- its own variables;
- its own remote State key;
- its own provider lock file.

### Development

```text
Environment: dev
VPC:         10.40.0.0/16
Subnet:      10.40.1.0/24
```

Instances:

```text
web-01      t3.micro
web-02      t3.micro
web-03      t3.micro
worker-01   t3.small
```

Ingress ports:

```text
80
443
8080
```

State key:

```text
chapter-04/dev/web-environment/terraform.tfstate
```

Status:

```text
Initialized
Validated
Applied
Remote State verified
Stable-key expansion tested
prevent_destroy tested
Idempotence verified
```

### Staging

```text
Environment: staging
VPC:         10.50.0.0/16
Subnet:      10.50.1.0/24
```

Instances:

```text
web-01      t3.small
web-02      t3.small
worker-01   t3.small
```

Ingress ports:

```text
80
443
8080
```

State key:

```text
chapter-04/staging/web-environment/terraform.tfstate
```

Status:

```text
Initialized
Validated
Plan reviewed
Not applied
```

The reviewed plan contained:

```text
Plan: 6 to add, 0 to change, 0 to destroy.
```

### Production

```text
Environment: prod
VPC:         10.60.0.0/16
Subnet:      10.60.1.0/24
```

Instances:

```text
web-01      t3.medium
web-02      t3.medium
worker-01   t3.medium
```

Ingress ports:

```text
80
443
```

State key:

```text
chapter-04/prod/web-environment/terraform.tfstate
```

Status:

```text
Initialized
Validated
Plan reviewed
Applied in LocalStack
Remote State verified
Idempotence verified
```

The production label represents the logical environment inside this sandbox. It is not a deployment to a real AWS production account.

---

## Remote State

Terraform State is stored in the LocalStack S3-compatible bucket:

```text
velptec-terraform-state
```

The backend configuration uses:

```hcl
use_lockfile = true
encrypt      = true
```

Bucket versioning was also enabled.

The independent State keys prevent one environment from modifying the resources managed by another environment.

```text
chapter-04/dev/web-environment/terraform.tfstate
chapter-04/staging/web-environment/terraform.tfstate
chapter-04/prod/web-environment/terraform.tfstate
```

The State bucket is part of the LocalStack simulation. Its persistence depends on the LocalStack container configuration.

---

## Safe Terraform workflow

The laboratory followed this workflow:

```text
terraform fmt
        ↓
terraform init
        ↓
terraform validate
        ↓
terraform plan -out "<environment>.tfplan"
        ↓
review the saved plan
        ↓
terraform apply "<environment>.tfplan"
        ↓
terraform state list
        ↓
terraform output
        ↓
terraform plan
        ↓
No changes
```

Applying the saved binary plan ensures that Terraform executes the same changes that were previously reviewed.

Temporary `.tfplan` files are deleted after use and are excluded from Git.

---

## Commands

### Start LocalStack

```powershell
docker start localstack
```

### Configure LocalStack credentials

```powershell
$env:AWS_ACCESS_KEY_ID = "test"
$env:AWS_SECRET_ACCESS_KEY = "test"
$env:AWS_DEFAULT_REGION = "eu-central-1"
```

### Initialize an environment

```powershell
Set-Location environments\dev
terraform init -reconfigure
```

### Validate

```powershell
terraform validate
```

### Create a saved plan

```powershell
terraform plan -out "dev.tfplan"
```

### Review the saved plan

```powershell
terraform show "dev.tfplan"
```

### Apply the reviewed plan

```powershell
terraform apply "dev.tfplan"
```

### Inspect managed resources

```powershell
terraform state list
```

### Inspect outputs

```powershell
terraform output
```

### Verify idempotence

```powershell
terraform plan
```

Expected result:

```text
No changes. Your infrastructure matches the configuration.
```

---

## Git hygiene

The repository excludes:

```text
.terraform/
*.tfstate
*.tfstate.*
*.tfplan
```

The following files remain versioned:

```text
.terraform.lock.hcl
```

Downloaded provider binaries must never be committed.

---

## Validation summary

The following behavior was successfully demonstrated:

- reusable Child Module;
- independent Root Modules;
- environment-specific variables;
- independent State keys;
- remote State storage;
- State locking;
- State versioning;
- `for_each` with stable Map keys;
- Map-based outputs;
- dynamic ingress blocks;
- List-to-Set conversion with `toset()`;
- `create_before_destroy`;
- `prevent_destroy`;
- plan review before apply;
- LocalStack-based deployment;
- idempotent Terraform execution;
- Git version control.

---

## Future extension

A separate exercise will later connect this Terraform laboratory with Make.

The planned extension may include:

```text
Make
→ receive an infrastructure request
→ validate environment and input data
→ create or update a GitHub request
→ trigger Terraform formatting, validation, and planning
→ communicate the plan result
→ require human approval before apply
```

This automation is intentionally separated from the completed Terraform Chapter 4 exercise.

---

## Portfolio statement

> Designed and validated a reusable multi-environment Terraform architecture using Child and Root Modules, stable `for_each` resource identities, dynamic security rules, lifecycle protection, isolated remote State, saved-plan review, and LocalStack-based deployment testing.