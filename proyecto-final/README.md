Este proyecto implementa un servidor web seguro utilizando Docker y Nginx, con firewall configurado (UFW) y script de respaldo automatizado. Se incluyen evidencias de contenedores, firewall, hardening SSH y backups funcionando correctamente.

Tecnologías utilizadas

Ubuntu Server

Docker Engine oficial

Docker Compose Plugin

Nginx (docker)

UFW Firewall

Bash scripting

1. Despliegue de aplicación con Docker

El servicio se despliega con docker compose utilizando el archivo proyecto-final/deploy/docker-compose.yml. Para levantar los servicios:

cd /opt/webapp
sudo docker compose up -d

Verificar contenedores:

sudo docker ps

El servicio queda disponible en http://localhost:8080

2. Configuración de seguridad (Hardening)
Firewall – UFW

sudo apt install ufw -y
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow 22/tcp
sudo ufw allow 8080/tcp
sudo ufw enable
sudo ufw status verbose

SSH – deshabilitar root login

Archivo: /etc/ssh/sshd_config
Modificar: PermitRootLogin no

Guardar y reiniciar:

sudo systemctl restart sshd || true

Verificación:

grep -i permitrootlogin /etc/ssh/sshd_config

3. Script automático de respaldo

Ruta del script del estudiante: proyecto-final/maintenance/backup.sh
El archivo crea un .tar.gz con timestamp en /var/backups/webapp/.

Se ejecuta:

./backup.sh

Ejemplo de resultado: Resultado SCP: 0

Ver backups:

ls -l /var/backups/webapp

Estructura del proyecto

proyecto-final/
├─ deploy/
│ ├─ docker-compose.yml
│ └─ index.html
├─ security/
├─ maintenance/
│ └─ backup.sh
└─ evidence/

Evidencias solicitadas

01_docker_ps.png
02_ufw_status.png
03_ssh_config.png
04_backup.png

Justificación de seguridad (100+ palabras)

Este servidor implementa controles esenciales de seguridad sugeridos en buenas prácticas de administración Linux. Primero, el acceso remoto vía root está deshabilitado, reduciendo el riesgo de ataques de fuerza bruta al usuario root. Además, el firewall UFW se configura con política restrictiva (deny incoming) y únicamente abre los puertos estrictamente necesarios (22 para administración y 8080 para la aplicación). Los servicios web se ejecutan en contenedores Docker aislados del sistema base, evitando exposición directa del sistema operativo. Finalmente, se implementa un script automatizado de respaldo comprimido que garantiza disponibilidad en caso de pérdida o corrupción de datos, incluyendo mecanismo de copia remota vía SCP. Todo esto protege la confidencialidad e integridad del sistema.

Cómo probar

curl http://localhost:8080

sudo ufw status verbose
sudo docker ps
./maintenance/backup.sh

Estado del proyecto

Funcional
Seguro
Probado
Documentado
# Examen_Final_Linux
