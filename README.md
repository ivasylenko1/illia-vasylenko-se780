# Catshop
So this is the project I worked with for the SE780 - CI/CD basics course. Catshop is a simple Pyton app with PostgreSQL as a database. The pipeline I created builds it, and then deploys on the server we use for our course.

## Where things are

`.github/workflows/lab-05.yml` - main pipeline.

`lab-05/app` - the app with metrics and logs.

`lab-05/edge`  - nginx.

`lab-05/modules/stack` - one environment, then `lab-05/envs` uses it for integration and prod.

`lab-06/QUERIES.md` questions and numerical answers to them regarding the app.

labs 1 to 4 have their PR and are not merged to main.

## Secrets and state

The passwords are in GitHub Environments, env was never pushed, Terraform state is on our course server

Integration: https://grizik.tech/ivasylenko1/integration/cats

Prod: https://grizik.tech/ivasylenko1/prod/cats

NOTE: (The server removes the containers after 48 hours without activity. To bring them back, run the lab 5 workflow from main and approve prod.)

## How a change gets to prod

1. A pull request builds the image and shows the Terraform plan, nothing is deployed yet.
2. After pr is merge into main the image is built once and pushed to GHCR.
3. The pipeline finds the digest of the image and deploys it to integration.
4. Only after my approval it is deployed into prod.