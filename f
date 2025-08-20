#!/bin/bash

banner()
{
    echo "Use: ./script.sh Opcao"
    echo "Ex: ./script 1"
    echo ""
    echo "Detectar possíveis ataques de XSS: 1"
    echo "Detectar tentativas de SQL Injection: 2"
    echo "Detectar varredura de diretórios (Directory Traversal): 3"
    echo "Detectar possíveis ataques por scanners (User-Agent suspeito): 4"
    echo "Identificar tentativas de acesso a arquivos sensíveis (.env, .git, etc.): 5"
    echo "Detectar possíveis ataques de força bruta a arquivos/pastas: 6"
    echo "Primeiro e ultimo acesso de um IP suspeito: 7"
    echo "Localizar user-agent utilizado por um IP suspeito: 8"
    echo "Listar os ips e verificar o numero de requisições: 9"
    echo "Localizar acesso a um determinado arquivo sensível: 10"
}
banner2()
{
    echo "Banner 2"
}


if [ -z ${1} ]
then
   banner
   banner2
   exit
elif [ ${1} == "1" ]
then
   banner2
   echo "Detectar possíveis ataques de XSS"
   grep -iE "<script|%3Cscript" access.log

elif [ ${1} == "2" ]
then
   banner2
   echo "Detectar tentativas de SQL Injection"
   grep -iE "union|select|insert|drop|%27|%22" access.log
elif [ ${1} == "3" ]
then
   banner2
   echo "Detectar varredura de diretórios (Directory Traversal)"
   grep -E "\.\./|\.\.%2f" access.log
elif [ ${1} == "4" ]
then
   banner2
   echo "Detectar possíveis ataques por scanners (User-Agent suspeito)"
   grep -iE "nikto|nmap|sqlmap|acunetix|curl|masscan|python" access.log
elif [ ${1} == "5" ]
then
   banner2
   echo "Identificar tentativas de acesso a arquivos sensíveis (.env, .git, etc.)"
   grep -iE "\.env|\.git|\.htaccess|\.bak" access.log
elif [ ${1} == "6" ]
then
   banner2
   echo "Detectar possíveis ataques de força bruta a arquivos/pastas"
   grep " 404 " access.log | cut -d " " -f 1 | sort | uniq -c | sort -nr | head
elif [ ${1} == "7" ]
then
   banner2
   echo "Primeiro e ultimo acesso de um IP suspeito"
   grep "172.17.0.2" access.log | head -n1
   grep "IP" access.log | tail -n1
elif [ ${1} == "8" ]
then
   banner2
   echo "Localizar user-agent utilizado por um IP suspeito"
   grep "IP_SUSPEITO" access.log | cut -d '"' -f 6 | sort | uniq
elif [ ${1} == "9" ]
then
   banner2
   echo "Listar os ips e verificar o numero de requisições"
   cat access.log | cut -d " " -f 1 | sort | uniq -c
elif [ ${1} == "10" ]
then
   banner2
   echo "Localizar acesso a um determinado arquivo sensível"
   grep "arquivosensivel" access.log
else
 banner
 banner2
 exit
fi
