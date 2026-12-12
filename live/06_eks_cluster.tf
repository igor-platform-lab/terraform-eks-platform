module "eks_cluster" {
  source             = "git::https://github.com/igor-platform-lab/terraform-modules.git//modules/eks_cluster?ref=8c44247c31923a04726ee537d6141bb2a5e98d13"
  name               = "lab_cluster"
  kubernetes_version = "1.37"
  subnet_ids       = [module.subnet-private-a.subnet_id, module.subnet-private-b.subnet_id]

}

module "eks_access" {
    source             = "git::https://github.com/igor-platform-lab/terraform-modules.git//modules/eks_access?ref=b35b7ab26e1b4fcf8d53e7b0bd24c32f1d71497f"
    cluster_name = module.eks_cluster.cluster_name
} 