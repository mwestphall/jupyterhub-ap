FROM htcondor/submit

RUN yum install -y pip && pip install jupyterlab jupyterhub
RUN usermod --login jovyan --move-home --home /home/jovyan submituser

COPY startup.sh /bin/startup.sh
COPY supervisord.conf /etc/supervisord.conf

CMD [ "/bin/startup.sh" ]
