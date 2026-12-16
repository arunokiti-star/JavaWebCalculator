FROM tomcat:9.0-jre17-temurin

COPY target/webapp.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080

CMD ["catalina.sh", "run"]
