#pull a base image which gives required tools
FROM eclipse-temurin:17-jdk-alpine

#create a folder where code wiil be stored
WORKDIR /app

#Copy source code from host to your container
COPY src/Main.java /app/Main.java

#compile the application code
RUN javac Main.java

#run the application
CMD ["java","Main"]

