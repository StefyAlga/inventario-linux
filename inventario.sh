#!/bin/bash
{ 
echo "---------------------------"
echo "  inventario del sistema"
echo "---------------------------"


echo ""
echo "fecha y hora "
date
grep PRETTY_NAME /etc/os-release | cut -d '"' -f 2

echo""
echo "nombre del equipo"
echo " equipo linux"

echo""
echo "usuario actual"
echo"usuario protegido "

echo ""
echo " version del kernel: "
uname -r


echo ""
echo "arquitectura: "
uname -m


echo ""
echo  "memoria RAM:"
free -h

echo "espacio en disco: "
df -h /
} > reporte.txt
if [ $? -eq 0 ]; then
    echo "Informe generado correctamente."
else
   echo "error al generar el informe."
fi
echo "informe generado correctamente."
