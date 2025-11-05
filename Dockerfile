# Use the official Tomcat image with JDK 25
FROM tomcat:11-jdk25

# Remove default webapps to avoid conflicts
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy your WAR file into Tomcat and rename it as ROOT.war
# (this makes your site open directly without adding /MovieReviewPortal)
COPY MovieReviewPortal.war /usr/local/tomcat/webapps/ROOT.war

# Expose port 8080 for Render
EXPOSE 8080

# Start Tomcat when the container runs
CMD ["catalina.sh", "run"]