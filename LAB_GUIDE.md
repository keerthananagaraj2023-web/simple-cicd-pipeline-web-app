# CI/CD lab
Run `node --test test.cjs` locally: mocked responses, no server started. The starter uses Node core HTTP to minimize dependencies; Express can be added as a student extension. Create a repository containing these files at root and enable Actions only in your own lab.

Preconfigure VM with supported Node/Git/PM2, cloned repository at /home/ubuntu/student-app, read access to its origin, and `pm2 start app.js --name student-app`. Place reviewed student-app-deploy.sh outside the repository at /home/ubuntu/student-app-deploy.sh. Configure app environment (not committed) and HTTP access. Use a dedicated restricted deploy user/key; do not put keys in repo or copy them into images.

GitHub environment student-lab: use review protection if available. Secrets: HOST_DNS, USERNAME, EC2_SSH_KEY, SSH_KNOWN_HOSTS. Verify host fingerprint out of band before recording known_hosts; never disable host checking or trust an unverified ssh-keyscan automatically. Enable repository variable ENABLE_DEPLOY=true only when ready. Hosted-runner network reachability must be planned; do not open SSH globally to solve it—use an approved self-hosted runner/private management path or explicitly controlled firewall rules.

Workflow tests the exact commit, deploy job only after success; server fetches validated SHA from main, tests again, restarts only named app and health-checks with rollback. Requires secrets configured and reviewed host script. No 'pm2 restart all', unpinned third-party SSH action or production host is used. Node version on runner/VM must be recorded/aligned; runner defaults are not a version lock. Enhance release isolation and zero-downtime behaviour yourself; a restart is not a zero-downtime guarantee or a30-second SLA.

Final demo must show failed-test prevention, successful update and rollback evidence. Delete deploy key from environment/VM when retiring lab.
