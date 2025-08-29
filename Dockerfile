FROM htcondor/submit

RUN yum install -y pip && pip install jupyterlab
RUN adduser jovyan

COPY supervisord.conf /etc/supervisord.conf
