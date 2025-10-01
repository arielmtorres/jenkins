# Use the official Jenkins LTS image as a base / LTS = Long Term Support    /   DOCKERHUB ahi busca las imagenes
# Una imagen es una captura de un sistema de archivos y contiene todo lo necesario para ejecutar una aplicación: código, tiempo de ejecución, bibliotecas, variables de entorno y archivos de configuración.
# tiene sistema operativo, jenkins, jdk, etc.
FROM jenkins/jenkins:lts

USER root

# Instalar dependencias necesarias

# instalar Node.js y npm
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
    && apt-get install -y nodejs \
    && npm install -g npm

# Render pasa el puerto en la variable de entorno PORT
ENV JENKINS_HOME=/var/jenkins_home

USER jenkins

# Comando de arranque: usar el puerto asignado por Render
CMD ["sh", "-c", "java -jar /usr/share/jenkins/jenkins.war --httpPort=$PORT"]