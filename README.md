## DevOps Assessment - Canary Deployment on AWS EKS Fargate

A production-ready canary deployment system built with Kubernetes, Terraform, and GitHub Actions.


This project demonstrates a **canary deployment strategy** on AWS EKS. When you push new code, it automatically:
- Deploys to 10% of users first (canary)
- Waits for the approval
- Rolls out to everyone (100%)

If something breaks, you can rollback in under 30 seconds.

 ## Technologies

- **App**: FastAPI (Python web framework)
- **Container**: Docker
- **Orchestration**: Kubernetes on AWS EKS with Fargate
- **Infrastructure**: Terraform 
- **CI/CD**: GitHub Actions with OIDC auth
- **Load Balancer**: AWS ALB 

## Project Structure

```
├── app/                    
├── k8s/                    
│   ├── deployment-stable.yaml
│   ├── deployment-canary.yaml
│   ├── service.yaml
│   └── ingress.yaml
├── terraform_files/        
│   └── modules/            
└── .github/workflows/      
```

## How It Works

### Network Architecture

```
Internet → ALB → 90% to Stable Pods (v1.0)
              → 10% to Canary Pods (v1.1)
```

All pods run in **private subnets** across **2 availability zones** for high availability.

### Deployment Flow

1. **Push code** to main branch
2. **GitHub Actions builds** Docker image and pushes to ECR
3. **Canary deployment** goes live with 10% traffic
4. **Test and monitor** the canary version
5. **Manual approval** required to proceed
6. **Full rollout** updates all pods to new version


