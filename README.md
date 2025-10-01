# 🚀 Jenkins en Docker con Render

Este proyecto contiene un `Dockerfile` personalizado para ejecutar **Jenkins LTS** en **Render**.  
La imagen se basa en `jenkins/jenkins:lts` e incluye dependencias adicionales como **Node.js** y **npm**.

---

## 📦 Contenido del Dockerfile

```dockerfile
# Imagen base oficial de Jenkins LTS (Long Term Support)
FROM jenkins/jenkins:lts

# Cambiar a usuario root para instalar dependencias
USER root

# Instalar Node.js 20.x y npm
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
    && apt-get install -y nodejs \
    && npm install -g npm

# Definir variable de entorno para Jenkins
ENV JENKINS_HOME=/var/jenkins_home

# Volver a usuario Jenkins
USER jenkins

# Render pasa el puerto en la variable de entorno PORT
CMD ["sh", "-c", "java -jar /usr/share/jenkins/jenkins.war --httpPort=$PORT"]
