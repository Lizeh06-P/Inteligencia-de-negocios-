## Comando para ejecutar en Linux

Docker run -e  ACCEPT_EULA=Y" -e "MSSQL_SA_PASSWORD=Mipassword123!" \
 -p 1422:1433 --name sqlserverBI \ 
-v sqlserver-volume:"/var/opt/mssql\
-d docker pull mcr.microsoft.com/mssql/server:2025-latest 

## Comando para ejecutar en Windows
Docker run -e  ACCEPT_EULA=Y" -e "MSSQL_SA_PASSWORD=Mipassword123!" -p 1423:1433 --name sqlserverBI2 -v sqlserver-volume:"/var/opt/mssql` -d docker pull mcr.microsoft.com/mssql/server:2022-latest 


 docker run -e "ACCEPT_EULA=Y" -e "MSSQL_SA_PASSWORD=Mipassword123!" -p 1422:1433 --name sqlserverBI -v sqlserver-volume:/var/opt/mssql -d 2fa5

 docker run -e "ACCEPT_EULA=Y" -e "MSSQL_SA_PASSWORD=Mipassword123!" -p 1422:1433 --name sqlserverBI -v sqlserver-volume:/var/opt/mssql -d 2fa5



Your_password123