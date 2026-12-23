FROM ubuntu:24.04

# python3 is required by the Ansible modules
RUN apt-get update \
    && apt-get install -y --no-install-recommends openssh-server python3 \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /run/sshd \
    && install -d -m 700 /root/.ssh

ARG SSH_PUBLIC_KEY
RUN test -n "$SSH_PUBLIC_KEY" \
    && echo "$SSH_PUBLIC_KEY" > /root/.ssh/authorized_keys \
    && chmod 600 /root/.ssh/authorized_keys

EXPOSE 22
CMD ["/usr/sbin/sshd", "-D", "-e"]
