FROM python:3.13-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    ANSIBLE_FORCE_COLOR=1

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl gnupg openssh-client git \
    && install -m 0755 -d /etc/apt/keyrings \
    && curl -fsSL https://download.docker.com/linux/debian/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg \
    && chmod a+r /etc/apt/keyrings/docker.gpg \
    && echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/debian $(. /etc/os-release && echo "$VERSION_CODENAME") stable" > /etc/apt/sources.list.d/docker.list \
    && apt-get update \
    && apt-get install -y --no-install-recommends docker-ce-cli \
    && rm -rf /var/lib/apt/lists/*

RUN python -m venv /opt/ansible-venv \
    && /opt/ansible-venv/bin/pip install --no-cache-dir --upgrade pip \
    && /opt/ansible-venv/bin/pip install --no-cache-dir \
        ansible-core==2.22.1 \
        ansible-lint

ENV PATH="/opt/ansible-venv/bin:${PATH}"

WORKDIR /workspace

COPY requirements.yml /tmp/requirements.yml
RUN ansible-galaxy collection install -r /tmp/requirements.yml -p /opt/ansible-collections \
    && rm -f /tmp/requirements.yml

ENV ANSIBLE_COLLECTIONS_PATH=/opt/ansible-collections

CMD ["bash"]