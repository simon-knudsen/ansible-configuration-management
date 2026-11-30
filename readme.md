# Automate Node.js Application Deployment

## Technologies Used

Ansible, Node.js, DigitalOcean, Linux

## Project Description

- Create a server on DigitalOcean
- Write an Ansible playbook that installs the necessary technologies, creates a Linux user for the application and deploys a Node.js application with that user

## Screenshots

![Ansible playbook run](images/ansible%20changes.png)

_Running `ansible-playbook -i hosts deploy-node.yaml`: Node.js and npm are installed, and the app archive is copied to the server and unpacked._

![Unpacked app archive on the server](images/tar-file-on-server.png)

_The app archive (`app-1.0.0.tgz`) and the unpacked `package` folder on the DigitalOcean droplet._

![Install dependencies task](images/dependencies-installed.png)

_The playbook installs the app's npm dependencies and then starts the application._

![node_modules on the server](images/npm%20install%20on%20server.png)

_`node_modules` and `package-lock.json` created on the server by the npm install task._

![Node server process running](images/node%20server%20running.png)

_Checking on the server with `ps aux | grep node`: the `node server` process is running._

![Debug output from the playbook](images/task%20debud%20-%20print%20out.png)

_The "Ensure app is running" task and a `debug` task print the running node process straight from the playbook output._

![Node server running as the simon user](images/noderserver_simon_user.png)

_Final run: the app now runs as the dedicated Linux user `simon` instead of `root`._

---

# Automate Nexus Deployment

_Module 15: Configuration Management with Ansible_

## Technologies Used

Ansible, Nexus, DigitalOcean, Java, Linux

## Project Description

- Create a server on DigitalOcean
- Write an Ansible playbook that creates a Linux user for Nexus, configures the server, installs and deploys Nexus, and verifies that it is running successfully

Playbook: [deploy-nexus.yaml](deploy-nexus.yaml)

## Screenshots

![Nexus playbook run](images/playbook-executed.png)

_Running `ansible-playbook -i hosts deploy-nexus.yaml`: net-tools is installed, and the Nexus installer is downloaded, unpacked and its folder renamed to `/opt/nexus`._

![Nexus folders on the server](images/nexus%20folder.png)

_`ls /opt/` on the DigitalOcean droplet: the downloaded archive, the `nexus` install folder and the `sonatype-work` data folder._

![Nexus user play skipped](images/nexus%20user.png)

_First attempt at the "Create nexus user to own nexus folder" play: it was skipped with "no hosts matched" because the inventory had no `nexus_server` group. Adding the group to `hosts` fixed it._

![Nexus folders owned by the nexus user](images/nexus%20group%20change.png)

_After the fix, `/opt/nexus` and `/opt/sonatype-work` are owned by the `nexus` user and group._

![netstat output from the playbook](images/netstat%20output.png)

_The verify play prints `netstat -plnt` through a `debug` task to show which ports are listening on the server._
