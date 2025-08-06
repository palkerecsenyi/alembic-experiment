FROM python:3

WORKDIR /opt

RUN git clone https://github.com/inveniosoftware/invenio-github.git
RUN git clone https://github.com/inveniosoftware/invenio-vocabularies.git
RUN apt-get update
RUN install -m 0755 -d /etc/apt/keyrings
RUN curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc
RUN chmod a+r /etc/apt/keyrings/docker.asc
RUN echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/debian \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
  tee /etc/apt/sources.list.d/docker.list > /dev/null
RUN apt-get update
RUN apt-get install -y docker-ce docker-ce-cli

WORKDIR /opt/invenio-github
RUN python -m venv .venv
RUN . .venv/bin/activate
RUN pip install -e ".[tests,opensearch2]"

WORKDIR /opt/invenio-vocabularies
RUN python -m venv .venv
RUN . .venv/bin/activate
RUN pip install -e ".[tests,opensearch2]"

WORKDIR /opt
CMD ["/bin/bash"]
