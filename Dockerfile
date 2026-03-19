FROM traccar/traccar:6.5

COPY traccar.xml /opt/traccar/conf/traccar.xml
COPY entrypoint.sh /opt/traccar/entrypoint.sh
RUN chmod +x /opt/traccar/entrypoint.sh

ENV PORT=8082

EXPOSE 5055
EXPOSE 5027
EXPOSE 5068

ENTRYPOINT ["/opt/traccar/entrypoint.sh"]
