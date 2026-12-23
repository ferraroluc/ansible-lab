# Ansible lab

Creates disposable Ubuntu containers with SSH, to practice Ansible against several hosts without virtual machines.

```sh
./lab.sh up
export ANSIBLE_HOST_KEY_CHECKING=False # the containers get new host keys when the image is rebuilt
ansible -i inventory.ini lab -m ping
./lab.sh down
```

- `NODES=5 ./lab.sh up` changes the number of hosts.
- `SSH_KEY=~/.ssh/id_rsa.pub ./lab.sh up` uses another public key.
- The container IPs are reachable directly from Linux. With Docker Desktop they are not.
- The containers run SSH as root, so use them only for local tests.
