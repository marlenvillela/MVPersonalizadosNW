# GUÍA DE INSTALACIÓN DETALLADA - MVPersonalizados

## Requisitos del Sistema

- **PHP**: 7.4+ (o superior)
- **Base de Datos**: MySQL 5.7+ o MariaDB 10.2+
- **Servidor Web**: Apache, Nginx o PHP Built-in
- **Composer**: 1.10+
- **Git**: Para clonar repositorio (opcional)

## Instalación Paso a Paso

### 1. Preparar el Entorno

```bash
# Navegar a la carpeta del proyecto
cd mvPersonalizados-master

# Verificar versión de PHP
php -v

# Verificar si Composer está instalado
composer --version
```

### 2. Instalar Dependencias

```bash
# Instalar autoloader de Composer
composer install

# Esto creará la carpeta vendor/ con el autoloader PSR-4
```

### 3. Crear la Base de Datos

#### Opción A: Usando línea de comandos

```bash
# Con usuario y contraseña
mysql -u root -p < docs/scripts/00_database.sql

# Sin contraseña
mysql -u root < docs/scripts/00_database.sql
```

#### Opción B: Usando phpMyAdmin

1. Abrir phpMyAdmin (generalmente en http://localhost/phpmyadmin)
2. Ir a "Importar"
3. Seleccionar archivo: `docs/scripts/00_database.sql`
4. Hacer clic en "Ejecutar"

#### Opción C: Manual

```sql
-- En cliente MySQL
source docs/scripts/00_database.sql;
```

### 4. Configurar Parámetros

Editar archivo `parameters.env`:

```dotenv
# Configuración de Base de Datos
DB_PROVIDER=mysql          # mysql o pgsql
DB_SERVER=127.0.0.1        # IP del servidor BD
DB_USER=root               # Usuario BD
DB_PSWD=                   # Contraseña BD (dejar vacío si no hay)
DB_DATABASE=mvpersonalizados
DB_PORT=3306               # Puerto (3306 para MySQL, 5432 para PostgreSQL)

# Configuración del Sitio
SITE_TITLE=MVPersonalizados
TIMEZONE=America/Tegucigalpa
PWD_HASH=MV_Personalizados_2025_SecureHash

# Modo Desarrollo
DEVELOPMENT=1              # 1 para desarrollo, 0 para producción

# URLs
USE_URLREWRITE=0           # Cambiar a 1 si se usa mod_rewrite de Apache
BASE_DIR=/mvPersonalizados-master/
```

### 5. Iniciar el Servidor

#### Opción A: PHP Built-in Server (Desarrollo)

```bash
# Iniciar servidor en http://localhost:8000
php -S localhost:8000

# O especificar directorio
php -S 0.0.0.0:8000
```

#### Opción B: Apache

```bash
# Configurar VirtualHost en apache2/conf/extra/httpd-vhosts.conf
<VirtualHost *:80>
    ServerName mvpersonalizados.local
    DocumentRoot "/ruta/a/mvPersonalizados-master"
    
    <Directory "/ruta/a/mvPersonalizados-master">
        AllowOverride All
        Require all granted
    </Directory>
</VirtualHost>

# Reiniciar Apache
sudo service apache2 restart
```

#### Opción C: Nginx

```nginx
server {
    listen 80;
    server_name mvpersonalizados.local;
    root /ruta/a/mvPersonalizados-master;
    
    location / {
        try_files $uri $uri/ /index.php?$query_string;
    }
    
    location ~ \.php$ {
        fastcgi_pass 127.0.0.1:9000;
        fastcgi_index index.php;
        fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
        include fastcgi_params;
    }
}
```

### 6. Verificar Instalación

```bash
# Ejecutar script de verificación
./verify-install.sh

# O usar bash si no es ejecutable
bash verify-install.sh
```

### 7. Acceder a la Aplicación

```
http://localhost:8000
http://localhost:8000/index.php?page=Home
```

## Pruebas Iniciales

### Credenciales de Prueba

```
Email: test@example.com
Contraseña: Test1234
```

### Flujo de Prueba Recomendado

1. **Página de Inicio**: http://localhost:8000
   - Verificar que se carga correctamente
   - Verificar estilos CSS y navegación

2. **Crear Cuenta Nueva**:
   - Ir a "Crear Cuenta"
   - Email: miusuario@example.com
   - Contraseña: MiPassword123
   - Completar registro

3. **Iniciar Sesión**:
   - Ir a "Iniciar Sesión"
   - Usar credenciales creadas
   - Verificar que se autentica

4. **Catálogo de Productos**:
   - Navegar a "Catálogo"
   - Verificar que se cargan los 12 productos
   - Revisar precios e imágenes

5. **Agregar al Carrito**:
   - Hacer clic en "Agregar" en un producto
   - Verificar que se agrega
   - Revisar contador del carrito

6. **Carrito de Compras**:
   - Ir a "Carrito"
   - Verificar items y totales
   - Proceder al pago

7. **Proceso de Compra**:
   - Revisar datos de transacción
   - Completar compra
   - Verificar confirmación

8. **Históricas**:
   - Ir a "Mis Compras"
   - Verificar transacciones listadas
   - Ver detalles de compra

## Solución de Problemas

### Problema: "Class not found"

**Solución**:
```bash
# Regenerar autoloader
composer dumpautoload -o

# O reinstalar
composer install
rm -rf vendor/
composer install
```

### Problema: "Database connection failed"

**Solución**:
```bash
# Verificar credenciales en parameters.env
# Verificar que MySQL está corriendo
mysql -u root -p

# Verificar puerto (por defecto 3306)
# Verificar que base de datos existe
mysql -u root -p -e "SHOW DATABASES;"
```

### Problema: "Template not found"

**Solución**:
- Verificar que archivos .tpl existen en `src/Views/templates/`
- Verificar permisos de lectura
- Revisar nombre de archivo (case-sensitive en Linux)

### Problema: "Session not working"

**Solución**:
- Verificar que `session_start()` está al inicio de `index.php`
- Verificar que PHP permite sesiones (php.ini)
- Limpiar cookies del navegador

### Problema: "CSRF o seguridad"

**Solución**:
- Verificar que `PWD_HASH` es único en `parameters.env`
- Regenerar hashes: `rm -rf vendor/; composer install`

## Estructura de Permisos

```bash
# Permisos recomendados
chmod 755 .
chmod 755 src/
chmod 755 public/
chmod 755 docs/
chmod 644 parameters.env
chmod 644 index.php
```

## Configuración de Producción

### Cambios Recomendados

En `parameters.env`:
```dotenv
DEVELOPMENT=0              # Desactivar modo desarrollo
USE_URLREWRITE=1           # Usar URLs amigables
```

### Seguridad

```bash
# Cambiar PWD_HASH
PWD_HASH=tu_hash_unico_de_produccion

# Cambiar permisos
chmod 600 parameters.env   # Solo lectura del propietario
chmod 700 vendor/
```

### Base de Datos

```sql
-- En producción, crear usuario específico
CREATE USER 'mvapp'@'localhost' IDENTIFIED BY 'password_fuerte';
GRANT ALL PRIVILEGES ON mvpersonalizados.* TO 'mvapp'@'localhost';
FLUSH PRIVILEGES;
```

Actualizar `parameters.env`:
```dotenv
DB_USER=mvapp
DB_PSWD=password_fuerte
```

## Backup y Restauración

### Backup de Base de Datos

```bash
# Backup completo
mysqldump -u root -p mvpersonalizados > backup_$(date +%Y%m%d).sql

# Backup sin contraseña
mysqldump -u root mvpersonalizados > backup_$(date +%Y%m%d).sql
```

### Restaurar Base de Datos

```bash
# Restaurar desde backup
mysql -u root -p mvpersonalizados < backup_20250101.sql
```

## Mantenimiento

### Limpiar Caché

```bash
# Limpiar logs
rm -f error_log
find . -name "*.log" -delete

# Limpiar sesiones (si se usan archivos)
rm -rf sessions/*
```

### Actualizar Composer

```bash
# Actualizar dependencias
composer update

# Verificar seguridad
composer audit
```

## Acceso Remoto

### SSH/SFTP para Servidor Remoto

```bash
# Conectar
ssh usuario@servidorremoto.com

# Transferir archivos
sftp usuario@servidorremoto.com
put -r mvPersonalizados-master/
```

### Git (Recomendado)

```bash
# Clonar repositorio
git clone https://github.com/usuario/mvPersonalizados.git

# Actualizar
cd mvPersonalizados
git pull origin main
composer install
```

## Verificación Post-Instalación

```bash
# 1. Verificar PHP
php -i | grep PDO

# 2. Verificar MySQL
php -i | grep mysql

# 3. Verificar acceso a BD
php -r "new PDO('mysql:host=localhost;dbname=mvpersonalizados', 'root', '');"

# 4. Verificar Composer
composer check-platform-reqs

# 5. Ejecutar script de verificación
./verify-install.sh
```

## Soporte

Para problemas:
1. Revisar `error_log` en raíz del proyecto
2. Revisar logs de PHP: `php_error.log`
3. Revisar logs de MySQL/MariaDB
4. Consultar documentación oficial de componentes

## Contacto

Para preguntas técnicas, revisar README.md o documentación adicional.

---

**Última actualización**: Diciembre 2025  
**Versión**: 1.0  
**Documento**: Guía de Instalación Completa
