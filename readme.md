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
