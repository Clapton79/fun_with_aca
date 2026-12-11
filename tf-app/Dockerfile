FROM hashicorp/terraform:latest

RUN apk add --no-cache python3 py3-pip \
    && apk add --no-cache --virtual .build gcc musl-dev python3-dev libffi-dev openssl-dev cargo make \
    && python3 -m venv /opt/az \
    && /opt/az/bin/pip install --no-cache-dir azure-cli \
    && ln -s /opt/az/bin/az /usr/local/bin/az \
    && apk del .build

ENV ARM_USE_MSI=false
ENV ARM_USE_CLI=true
ENV ARM_SUBSCRIPTION_ID="06c88242-ddd5-446f-83d5-f2c66871bb58"
ENV ARM_CLIENT_ID="57032c03-c0b2-4351-a3d5-c0f35ecf96cb"
ENV ARM_TENANT_ID="afebdd51-2fd1-4aba-b2be-44b54268379b"

WORKDIR /workspace
COPY terraform/ /workspace/
COPY run.sh /run.sh
RUN chmod +x /run.sh
ENTRYPOINT ["/bin/sh", "/run.sh"]