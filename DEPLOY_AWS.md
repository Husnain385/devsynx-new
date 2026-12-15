# AWS deployment

## GitHub Actions OIDC

The `build-and-deploy` workflow assumes the
`GitHubDevSynxDeployRole` IAM role using GitHub's OIDC provider. The role's
trust relationship must allow this repository's `main` branch to assume it.
For the AWS account containing the role, configure the following trust policy
(replace `<AWS_ACCOUNT_ID>` with the account ID used in the role ARN in
`.github/workflows/deploy.yml`):

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": {
        "Federated": "arn:aws:iam::<AWS_ACCOUNT_ID>:oidc-provider/token.actions.githubusercontent.com"
      },
      "Action": "sts:AssumeRoleWithWebIdentity",
      "Condition": {
        "StringEquals": {
          "token.actions.githubusercontent.com:aud": "sts.amazonaws.com"
        },
        "StringLike": {
          "token.actions.githubusercontent.com:sub": "repo:Husnain385/devsynx-new:ref:refs/heads/main"
        }
      }
    }
  ]
}
```

The role must also have permission to send and inspect SSM commands for the
deployment instance. If credential configuration fails with
`Not authorized to perform sts:AssumeRoleWithWebIdentity`, verify this trust
relationship in AWS IAM; changing workflow permissions alone cannot grant
the role permission to trust the GitHub OIDC identity.

## EC2 with MySQL or RDS

1. Install Node.js, Python 3, and MySQL client support on the EC2 instance.
2. Upload this project and run `npm install --prefix backend`.
3. Create `backend/.env` from `backend/.env.example`.
4. Set `DB_HOST`, `DB_PORT`, `DB_USER`, `DB_PASSWORD`, `DB_NAME`, and `PORT=5000`.
5. Import the project database into local MySQL or Amazon RDS.
6. Start the application with `npm start --prefix backend`.
7. Open TCP port 5000 in the EC2 security group, or put a port-80/443 load balancer or reverse proxy in front of it.
8. For a public HTTPS domain, configure Nginx with a reverse proxy to `127.0.0.1:5000` and install a certificate.

For production process supervision:

```bash
npm install --global pm2
pm2 start backend/server.js --name devsynx
pm2 startup
pm2 save
```

Local development remains supported:

```bash
npm install --prefix backend
npm start --prefix backend
```

Then open `http://localhost:5000`. The frontend and API use the same server origin, so no AWS URL needs to be hard-coded.
