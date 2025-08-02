# terraform-aws-eks-ebs-csi-driver
Terraform module to provision and manage the Amazon EBS CSI Driver as an EKS addon, enabling dynamic provisioning of EBS volumes for Kubernetes workloads.


![Amazon EBS](eks-csi.png)

*More Information*: https://docs.aws.amazon.com/eks/latest/userguide/ebs-csi.html


---
## Pre-Installation
1. Successfully deployed EKS cluster on AWS.
2. OIDC provider for the your EKS cluster. (To enable authentication b/w k8s and AWS ebs)

---
## Inputs


| Name                       | Description                                      | Type   | Default  | Required |
|---------------------------|--------------------------------------------------|---------|----------|-----------|
| `cluster_name`            | The EKS cluster name                             | string | n/a      | ✅ Yes   |
| `region`                  | AWS region where the EKS cluster is deployed     | string | n/a      | ✅ Yes   |

---
## Example Usage

```hcl
module "ebs_csi_driver" { 
    source = "github.com/wedaa-tech/terraform-aws-eks-ebs-csi-driver" 
    cluster_name = "<% eks_cluster_name %>"
    region = "<% eks_cluster_deployed_region %>"
}
```

## Providers

| Name         | Purpose                                              | Source              | Version    |
|---------------|------------------------------------------------------|---------------------|-------------|
| `aws`       | Manage IAM resources and EKS cluster data.          | `hashicorp/aws`     | `~> 5`   |

---
## Semantic Pull Requests

Pull Requests or Commits must follow conventional specs below:

- `ci:` Changes to our CI configuration files and scripts (example scopes: GitHub Actions)
- `docs:` Documentation only changes
- `feat:` A new feature
- `fix:` A bug fix
- `refactor:` A code change that neither fixes a bug nor adds a feature
- `style:` Changes that do not affect the meaning of the code (white-space, formatting, missing semi-colons, etc)
- `test:` Adding missing tests or correcting existing tests

---
## License

[![License](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](https://opensource.org/licenses/Apache-2.0)

See [LICENSE](LICENSE) for full details.

    Licensed to the Apache Software Foundation (ASF) under one
    or more contributor license agreements.  See the NOTICE file
    distributed with this work for additional information
    regarding copyright ownership.  The ASF licenses this file
    to you under the Apache License, Version 2.0 (the
    "License"); you may not use this file except in compliance
    with the License.  You may obtain a copy of the License at

      https://www.apache.org/licenses/LICENSE-2.0

    Unless required by applicable law or agreed to in writing,
    software distributed under the License is distributed on an
    "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
    KIND, either express or implied.  See the License for the
    specific language governing permissions and limitations
    under the License.
