FROM ubuntu

RUN apt update -y && apt upgrade -y
RUN apt install wget -y

RUN wget https://packages.microsoft.com/config/debian/12/packages-microsoft-prod.deb -O packages-microsoft-prod.deb
RUN dpkg -i packages-microsoft-prod.deb
RUN rm packages-microsoft-prod.deb

RUN apt-get update -y 
RUN apt-get install -y dotnet-sdk-9.0
RUN apt-get install -y aspnetcore-runtime-9.0
RUN apt-get install -y dotnet-runtime-9.0

CMD ["tail", "-f", "/dev/null"]

