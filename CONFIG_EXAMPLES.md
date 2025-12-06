# Ejemplo de parámetros.env para diferentes escenarios

## 1. DESARROLLO LOCAL (DEFAULT)

```dotenv
SITE_TITLE=MVPersonalizados

DB_PROVIDER=mysql
DB_SERVER=127.0.0.1
DB_USER=root
DB_PSWD=
DB_DATABASE=mvpersonalizados
DB_PORT=3306

SMTP_HOST=
SMTP_USER=
SMTP_SECRET=
SMTP_PORT=587

TIMEZONE=America/Tegucigalpa
PWD_HASH=MV_Personalizados_2025_SecureHash

DEVELOPMENT=1
USE_URLREWRITE=0
BASE_DIR=/mvPersonalizados-master/
PRIVATE_LAYOUT=privatelayout
PUBLIC_DEFAULT_CONTROLLER=HomeController
PRIVATE_DEFAULT_CONTROLLER=HomeController
FONT_AWESOME_KIT=

PAYPAL_CLIENT_ID=
PAYPAL_CLIENT_SECRET=
PAYPAL_CLIENT_ENV=SANDBOX
PAYPAL_URL=https://api-m.sandbox.paypal.com
```

## 2. PRODUCCIÓN (RECOMENDADO)

```dotenv
SITE_TITLE=MVPersonalizados - Regalos Personalizados

DB_PROVIDER=mysql
DB_SERVER=db.servidor.com
DB_USER=mvapp_prod
DB_PSWD=contraseña_super_fuerte_aqui
DB_DATABASE=mvpersonalizados_prod
DB_PORT=3306

SMTP_HOST=smtp.gmail.com
SMTP_USER=tu_email@gmail.com
SMTP_SECRET=tu_contraseña_app
SMTP_PORT=587

TIMEZONE=America/Tegucigalpa
PWD_HASH=hash_unico_de_produccion_cambiar_esto

DEVELOPMENT=0
USE_URLREWRITE=1
BASE_DIR=/
PRIVATE_LAYOUT=privatelayout
PUBLIC_DEFAULT_CONTROLLER=HomeController
PRIVATE_DEFAULT_CONTROLLER=HomeController
FONT_AWESOME_KIT=tu_kit_number

PAYPAL_CLIENT_ID=ARxxxxxxxxxxxxxxxxxxxxxxxxxxx
PAYPAL_CLIENT_SECRET=EFxxxxxxxxxxxxxxxxxxxxxxxxxxxx
PAYPAL_CLIENT_ENV=LIVE
PAYPAL_URL=https://api.paypal.com
```

## 3. TESTING/QA

```dotenv
SITE_TITLE=MVPersonalizados - QA

DB_PROVIDER=mysql
DB_SERVER=127.0.0.1
DB_USER=qa_user
DB_PSWD=qa_password
DB_DATABASE=mvpersonalizados_qa
DB_PORT=3306

SMTP_HOST=smtp-dev.local
SMTP_USER=qa@local
SMTP_SECRET=qa_secret
SMTP_PORT=1025

TIMEZONE=America/Tegucigalpa
PWD_HASH=QA_Hash_2025_Testing

DEVELOPMENT=1
USE_URLREWRITE=0
BASE_DIR=/mvPersonalizados-master/
PRIVATE_LAYOUT=privatelayout
PUBLIC_DEFAULT_CONTROLLER=HomeController
PRIVATE_DEFAULT_CONTROLLER=HomeController
FONT_AWESOME_KIT=

PAYPAL_CLIENT_ID=sandbox_client_id
PAYPAL_CLIENT_SECRET=sandbox_client_secret
PAYPAL_CLIENT_ENV=SANDBOX
PAYPAL_URL=https://api-m.sandbox.paypal.com
```

## 4. DOCKER ENVIRONMENT

```dotenv
SITE_TITLE=MVPersonalizados

DB_PROVIDER=mysql
DB_SERVER=db
DB_USER=app
DB_PSWD=app_password
DB_DATABASE=mvpersonalizados
DB_PORT=3306

SMTP_HOST=mailhog
SMTP_USER=
SMTP_SECRET=
SMTP_PORT=1025

TIMEZONE=America/Tegucigalpa
PWD_HASH=docker_hash_development

DEVELOPMENT=1
USE_URLREWRITE=0
BASE_DIR=/app/
PRIVATE_LAYOUT=privatelayout
PUBLIC_DEFAULT_CONTROLLER=HomeController
PRIVATE_DEFAULT_CONTROLLER=HomeController
FONT_AWESOME_KIT=

PAYPAL_CLIENT_ID=
PAYPAL_CLIENT_SECRET=
PAYPAL_CLIENT_ENV=SANDBOX
PAYPAL_URL=https://api-m.sandbox.paypal.com
```

## Explicación de Variables

### Base de Datos
- `DB_PROVIDER`: Driver de BD (mysql, pgsql)
- `DB_SERVER`: Host del servidor
- `DB_USER`: Usuario de conexión
- `DB_PSWD`: Contraseña (vacío en desarrollo)
- `DB_DATABASE`: Nombre de la BD
- `DB_PORT`: Puerto (3306 MySQL, 5432 PostgreSQL)

### Email (SMTP)
- `SMTP_HOST`: Servidor SMTP
- `SMTP_USER`: Email del remitente
- `SMTP_SECRET`: Contraseña o token
- `SMTP_PORT`: Puerto SMTP (587, 465, 1025)

### Configuración del Sitio
- `SITE_TITLE`: Título de la aplicación
- `TIMEZONE`: Zona horaria
- `PWD_HASH`: Salt para hash de contraseñas (CAMBIAR EN PRODUCCIÓN)
- `DEVELOPMENT`: 1 para desarrollo, 0 para producción
- `USE_URLREWRITE`: 1 para URLs amigables, 0 para URLs con query strings
- `BASE_DIR`: Ruta base del sitio en servidor web

### Controladores
- `PUBLIC_DEFAULT_CONTROLLER`: Controlador por defecto (público)
- `PRIVATE_DEFAULT_CONTROLLER`: Controlador por defecto (privado)
- `PRIVATE_LAYOUT`: Layout para usuarios autenticados

### Font Awesome
- `FONT_AWESOME_KIT`: Kit ID para iconos Font Awesome (opcional)

### PayPal
- `PAYPAL_CLIENT_ID`: ID de cliente PayPal
- `PAYPAL_CLIENT_SECRET`: Secret de PayPal
- `PAYPAL_CLIENT_ENV`: SANDBOX o LIVE
- `PAYPAL_URL`: Endpoint de PayPal

## Instrucciones por Escenario

### Para Desarrollo
1. Copiar ejemplo LOCAL
2. Dejar DEVELOPMENT=1
3. No cambiar PWD_HASH
4. No llenar datos de Email/PayPal

### Para Producción
1. Copiar ejemplo PRODUCCIÓN
2. Cambiar TODAS las contraseñas
3. Generar nuevo PWD_HASH
4. Configurar Email y PayPal
5. DEVELOPMENT=0
6. USE_URLREWRITE=1

### Para Testing
1. Copiar ejemplo QA
2. Usar BD separada
3. Email local (mailhog)
4. PayPal SANDBOX

### Para Docker
1. Copiar ejemplo DOCKER
2. Cambiar credenciales según compose.yml
3. Usar nombres de servicios (db, mailhog)

## Seguridad

⚠️ **IMPORTANTE**: 
- Nunca pushear credentials reales a Git
- Crear .gitignore con parameters.env
- Cambiar PWD_HASH en producción
- Usar contraseñas fuertes para BD
- Usar HTTPS en producción
- Variar PAYPAL_URL según ambiente

## Validación

Para validar parámetros:
```bash
php -r "
$env = parse_ini_file('parameters.env');
echo 'DB: ' . $env['DB_DATABASE'] . '@' . $env['DB_SERVER'] . ':' . $env['DB_PORT'] . PHP_EOL;
echo 'Timezone: ' . $env['TIMEZONE'] . PHP_EOL;
echo 'Development: ' . ($env['DEVELOPMENT'] ? 'SÍ' : 'NO') . PHP_EOL;
"
```

## Troubleshooting

### "Connection refused"
- Verificar DB_SERVER
- Verificar DB_PORT
- Verificar MySQL está corriendo
- Verificar firewall

### "Access denied"
- Verificar DB_USER
- Verificar DB_PSWD
- Verificar permisos de usuario en MySQL

### "Database not found"
- Verificar DB_DATABASE
- Ejecutar script 00_database.sql
- Verificar permisos

---

**Última actualización**: Diciembre 2025
