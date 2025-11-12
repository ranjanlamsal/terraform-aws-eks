# AWS EKS Terraform Module

This Terraform module creates an Amazon EKS (Elastic Kubernetes Service) cluster with managed node groups.

## Features

- EKS Cluster with configurable Kubernetes version
- Managed Node Groups with auto-scaling
- IAM Roles for Service Accounts (IRSA) support
- Configurable public/private API endpoint access
- CloudWatch logging for control plane
- Customizable instance types and capacity settings

## Usage

```hcl
module "eks" {
  source = "github.com/YOUR_USERNAME/terraform-aws-eks"

  cluster_name       = "my-eks-cluster"
  kubernetes_version = "1.28"
  subnet_ids         = ["subnet-12345", "subnet-67890"]

  desired_size = 2
  max_size     = 4
  min_size     = 1

  instance_types = ["t3.medium"]

  tags = {
    Environment = "production"
    Project     = "multi-cloud-demo"
  }
}
```

## Prerequisites

- AWS CLI configured with appropriate credentials
- Terraform >= 1.3.0
- Existing VPC with subnets (public and/or private)

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| cluster_name | Name of the EKS cluster | `string` | n/a | yes |
| subnet_ids | List of subnet IDs for the EKS cluster and node groups | `list(string)` | n/a | yes |
| kubernetes_version | Kubernetes version to use for the EKS cluster | `string` | `"1.28"` | no |
| endpoint_private_access | Enable private API server endpoint | `bool` | `true` | no |
| endpoint_public_access | Enable public API server endpoint | `bool` | `true` | no |
| public_access_cidrs | List of CIDR blocks that can access the public API server endpoint | `list(string)` | `["0.0.0.0/0"]` | no |
| desired_size | Desired number of worker nodes | `number` | `2` | no |
| max_size | Maximum number of worker nodes | `number` | `4` | no |
| min_size | Minimum number of worker nodes | `number` | `1` | no |
| instance_types | List of instance types for the node group | `list(string)` | `["t3.medium"]` | no |
| capacity_type | Type of capacity associated with the EKS Node Group (ON_DEMAND, SPOT) | `string` | `"ON_DEMAND"` | no |
| disk_size | Disk size in GiB for worker nodes | `number` | `20` | no |
| enable_irsa | Enable IAM Roles for Service Accounts (IRSA) | `bool` | `true` | no |
| tags | A map of tags to add to all resources | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| cluster_id | The name/id of the EKS cluster |
| cluster_arn | The Amazon Resource Name (ARN) of the cluster |
| cluster_endpoint | Endpoint for your Kubernetes API server |
| cluster_version | The Kubernetes server version for the cluster |
| cluster_certificate_authority_data | Base64 encoded certificate data required to communicate with the cluster |
| cluster_oidc_issuer_url | The URL on the EKS cluster OIDC Issuer |
| oidc_provider_arn | ARN of the OIDC Provider for EKS |
| node_group_id | EKS node group ID |
| cluster_iam_role_arn | IAM role ARN of the EKS cluster |
| node_iam_role_arn | IAM role ARN of the EKS node group |

## Connecting to the Cluster

After the cluster is created, configure kubectl:

```bash
aws eks update-kubeconfig --region <region> --name <cluster-name>
```

## Examples

See the `examples/` directory for complete examples.

## License

MIT
