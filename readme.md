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

---

# Ansible & Docker

_Module 15: Configuration Management with Ansible_

## Technologies Used

Ansible, AWS, Docker, Terraform, Linux

## Project Description

- Create AWS EC2 instances with Terraform
- Write an Ansible playbook that installs the necessary technologies like Docker and Docker Compose, copies the docker-compose file to the server and starts the Docker containers configured inside the docker-compose file

Terraform: [main.tf](main.tf), [providers.tf](providers.tf)

Playbook: [deploy-docker-ec2-user.yaml](deploy-docker-ec2-user.yaml)

## Screenshots

![EC2 instances created by Terraform](images/ec2-instances-terraform.png)

_`terraform apply` created two `t3.micro` instances, `dev-server-1` and `dev-server-2`, in `eu-central-1a`. Both are running with all status checks passed._

![Playbook starting the containers](images/containers%20started.png)

_Running `ansible-playbook deploy-docker-ec2-user.yaml`: the docker-compose file is downloaded from GitHub, the playbook logs in to Docker Hub and starts the containers with Docker Compose._

![Containers running on the EC2 instance](images/containers%20running.png)

_`docker ps` on the EC2 instance: the Java app (`simonknudsen7/demo-app:java-maven-2.0`), MySQL and phpMyAdmin containers are up, on ports 8080, 3306 and 8083._

---

# Ansible Integration in Terraform

_Module 15: Configuration Management with Ansible_

## Technologies Used

Ansible, Terraform, AWS, Docker, Linux

## Project Description

- Create an Ansible playbook for Terraform integration
- Adjust the Terraform configuration to run the Ansible playbook automatically, so once Terraform provisions a server, it runs an Ansible playbook that configures the server

Terraform: [main.tf](main.tf) (`local-exec` provisioner on `aws_instance.myapp-server`)

Playbook: [docker-docker-new-user.yaml](docker-docker-new-user.yaml)

## Screenshots

![Terraform running the Ansible playbook](images/terraform_ansible_connection.png)

_`terraform apply` creates `myapp-server`, and the `local-exec` provisioner runs the Ansible playbook against its public IP as soon as the instance is up. Terraform then prints the AMI ID and the server's public IP._

![All containers running on the new server](images/all_containers_docker_compose.png)

_SSH into the new server and run `sudo docker ps`: the Java app (`simonknudsen7/demo-app:java-maven-2.0`), MySQL and phpMyAdmin containers were all started by the playbook with Docker Compose, without any manual steps._

---

# Configure Dynamic Inventory

_Module 15: Configuration Management with Ansible_

## Technologies Used

Ansible, Terraform, AWS

## Project Description

- Create EC2 instances with Terraform
- Write an Ansible AWS EC2 plugin configuration that dynamically sets the inventory of EC2 servers Ansible should manage, instead of hard-coding server addresses in an Ansible inventory file

Terraform: [main.tf](main.tf)

Inventory: [inventory_aws_ec2.yaml](inventory_aws_ec2.yaml) (`aws_ec2` plugin, region `eu-central-1`)

Playbook: [deploy-docker-ec2-user.yaml](deploy-docker-ec2-user.yaml) (all plays target the `aws_ec2` group)

## Screenshots

![EC2 servers found by the aws_ec2 plugin](images/servers_in_aws_boto3.png)

_Running `ansible-inventory -i inventory_aws_ec2.yaml --list`: the `aws_ec2` plugin uses boto3 to query AWS and puts the three running EC2 instances into the `aws_ec2` group, with no server addresses written in any file._

![All servers configured by the playbook](images/all%20servers%20configured.png)

_Running `ansible-playbook -i inventory_aws_ec2.yaml deploy-docker-ec2-user.yaml`: the play recap shows all three dynamically discovered servers configured with `ok=14`, `changed=8` and no failures._

---

# Automate Kubernetes Deployment

_Module 15: Configuration Management with Ansible_

## Technologies Used

Ansible, Terraform, Kubernetes, AWS EKS, Python, Linux

## Project Description

- Create an EKS cluster with Terraform
- Write an Ansible play to deploy an application in a new Kubernetes namespace

Terraform: [eks-cluster.tf](eks-cluster.tf), [vpc.tf](vpc.tf), [providers.tf](providers.tf)

Playbook: [deploy-to-k8s.yaml](deploy-to-k8s.yaml) (uses the `kubernetes.core.k8s` module)

Kubernetes manifest: [nginx-config.yaml](nginx-config.yaml) (nginx Deployment and LoadBalancer Service)

## Screenshots

![Ansible creating the namespace](images/ansible-k8s-namespace.png)

_Running `ansible-playbook deploy-to-k8s.yaml`: the play runs on `localhost` and creates the `my-app` namespace in the EKS cluster through the kubeconfig file._

![my-app namespace in the cluster](images/namespace-created.png)

_`kubectl get ns` with `KUBECONFIG` pointing at the EKS cluster: the new `my-app` namespace is `Active` next to the default namespaces._

![Ansible deploying the nginx app](images/deployed-nginx-app.png)

_Second task added: "Deploy nginx app" applies `nginx-config.yaml` to the `my-app` namespace._

![nginx pod and LoadBalancer service running](images/pod-and-loadbalancer-running.png)

_`kubectl get pod` and `kubectl get svc` in `my-app`: the nginx pod is `Running`, and the `LoadBalancer` service has an AWS ELB address as its external IP, so nginx can be reached from the internet._

---

# Structure Playbooks with Ansible Roles

_Module 15: Configuration Management with Ansible_

## Technologies Used

Ansible, Docker, AWS, Linux

## Project Description

- Break up large Ansible playbooks into smaller, manageable files using Ansible roles

Playbook: [deploy-docker-with-roles.yaml](deploy-docker-with-roles.yaml) (all plays target the `aws_ec2` group from the dynamic inventory)

Roles:

- [roles/create_user](roles/create_user): creates the `simon` Linux user and adds it to the `adm` and `docker` groups
- [roles/start_containers](roles/start_containers): copies the docker-compose file to the server, logs in to the Docker registry and starts the containers
  - [files/docker-compose.yaml](roles/start_containers/files/docker-compose.yaml): the compose file the role copies to the server
  - [vars/main.yaml](roles/start_containers/vars/main.yaml) and [defaults/main.yaml](roles/start_containers/defaults/main.yaml): the registry URL and login details

## Screenshots

![Playbook run with roles](images/playbook-with-roles.png)

_Running `ansible-playbook deploy-docker-with-roles.yaml -i inventory_aws_ec2.yaml`: the play recap shows both EC2 instances found by the dynamic inventory with `ok=13` and no failures._

![Container started by the role](images/dummy-container-running.png)

_`docker ps` on the EC2 instance: the `dummy-web` nginx container started by the `start_containers` role is up, with port 8080 mapped to port 80._
