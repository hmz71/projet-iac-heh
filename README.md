# projet-iac-heh
## Pipelines dynamiques (fiche 5)

Un seul workflow CI (`ci.yml`) et un seul workflow CD (`cd.yml`). Un job de détection
(`detect-components.yml`) liste les fichiers modifiés et garde les composants
`terraform/environments/<env>/<composant>/` qui contiennent des `.tf`. Le résultat (JSON)
alimente une matrice : network d'abord, puis application, environnements indépendants.
Ajouter un environnement = ajouter ses dossiers, sans toucher aux workflows.
Prod (`environments/prod`) demande une approbation manuelle (trstringer/manual-approval).

Source d'inspiration, adaptée à AWS et à ce projet : « The only Terraform pipeline you will
ever need: GitHub Actions for multi-environment deployments », Zencore (Medium).
https://medium.com/zencore/the-only-terraform-pipeline-you-will-ever-need-github-actions-for-multi-environment-deployments-a2cb25d72473
