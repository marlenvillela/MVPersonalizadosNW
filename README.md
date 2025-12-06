# MVPersonalizados - E-Commerce de Regalos Personalizados

## Descripción

MVPersonalizados es una plataforma de e-commerce desarrollada con **SimplePHPMvcOOP**, un framework MVC orientado a objetos para PHP. El proyecto permite a los usuarios:

- Navegar un catálogo de productos personalizados (retrateras, cajas temáticas, accesorios)
- Crear cuentas de usuario con autenticación segura
- Agregar productos a un carrito de compras
- Procesar transacciones con simulación de PayPal
- Consultar históricas de compras

## Requisitos del Proyecto

✅ **Framework MVC**: Implementado con SimplePHPMvcOOP  
✅ **Seguridad**: Hash SHA-256 para contraseñas, protección CSRF  
✅ **Catálogo de Productos**: Base de datos con 12 productos iniciales  
✅ **Carrito de Compras**: Gestión en sesión con actualización dinámica  
✅ **Pasarela de Pagos**: Simulación de PayPal Sandbox  
✅ **Histórico de Transacciones**: Registro por usuario con detalles  
✅ **Base de Datos**: MySQL/MariaDB con estructura normalizada  

## Estructura del Proyecto

```
mvPersonalizados-master/
├── index.php                 # Punto de entrada
├── composer.json            # Autoloader PSR-4
├── parameters.env           # Configuración (BD, timezone, etc)
├── nav.config.json          # Configuración de navegación
├── docs/scripts/
│   └── 00_database.sql      # Script de creación de BD
├── public/
│   ├── css/
│   │   ├── style.css        # Estilos principales
│   │   └── responsive.css   # Estilos responsive
│   └── js/
│       └── cart.js          # Lógica del carrito
├── src/
│   ├── Controllers/         # Controladores MVC
│   │   ├── HomeController.php
│   │   ├── Error.php
│   │   ├── NoAuth.php
│   │   ├── Sec/
│   │   │   ├── Login.php
│   │   │   ├── Register.php
│   │   │   └── Logout.php
│   │   ├── Products/
│   │   │   ├── Products.php
│   │   │   └── AddCart.php
│   │   └── Checkout/
│   │       ├── Cart.php
│   │       ├── Checkout.php
│   │       ├── History.php
│   │       └── Success.php
│   ├── Dao/                 # Data Access Objects
│   │   ├── Dao.php
│   │   ├── Table.php
│   │   ├── Security/
│   │   ├── Products/
│   │   └── Cart/
│   ├── Views/               # Plantillas TPL
│   │   └── templates/
│   │       ├── layout.view.tpl
│   │       ├── home.view.tpl
│   │       ├── products/
│   │       ├── sec/
│   │       └── checkout/
│   └── Utilities/           # Clases utilitarias
│       ├── Context.php
│       ├── Site.php
│       ├── Security.php
│       ├── Nav.php
│       └── Validators.php
└── vendor/                  # Librerías externas (Composer)
```

## Instalación

### 1. Requisitos Previos

- PHP 7.4+
- MySQL 5.7+ o MariaDB 10.2+
- Composer
- Navegador web moderno

### 2. Pasos de Instalación

```bash
# 1. Clonar o descargar el repositorio
cd mvPersonalizados-master

# 2. Instalar dependencias
composer install

# 3. Crear base de datos
# Abrir phpMyAdmin o cliente MySQL
mysql -u root -p < docs/scripts/00_database.sql

# 4. Configurar parámetros
# Editar parameters.env con tus credenciales
nano parameters.env
# DB_USER=tu_usuario
# DB_PSWD=tu_password
# DB_DATABASE=mvpersonalizados

# 5. Iniciar servidor PHP
php -S localhost:8000

# 6. Acceder a la aplicación
# http://localhost:8000
```

## Configuración

### parameters.env

```dotenv
SITE_TITLE=MVPersonalizados
DB_PROVIDER=mysql
DB_SERVER=127.0.0.1
DB_USER=root
DB_PSWD=
DB_DATABASE=mvpersonalizados
DB_PORT=3306
TIMEZONE=America/Tegucigalpa
PWD_HASH=MV_Personalizados_2025_SecureHash
```

### nav.config.json

Define los elementos del menú para usuarios públicos y autenticados.

## Uso del Sistema

### 1. Registro de Usuario

- Navega a "Crear Cuenta"
- Ingresa: Nombre, Email, Contraseña (mín. 8 caracteres, 1 mayúscula, 1 número)
- Confirma contraseña
- Se redirige a login automáticamente

### 2. Iniciar Sesión

- Email: test@example.com
- Contraseña: Test1234
- Acceso a carrito y históricas

### 3. Comprar Productos

1. Navega a "Catálogo"
2. Haz clic en "Agregar" en productos
3. Revisa carrito desde el menú
4. Procede al pago
5. Completa la transacción

### 4. Ver Históricas

- Men "Mis Compras" (solo usuarios autenticados)
- Visualiza todas tus transacciones
- Ver detalles de cada compra

## Seguridad Implementada

✅ **Contraseñas Hasheadas**: SHA-256 con salt personalizado  
✅ **Validación de Entrada**: Sanitización de datos del usuario  
✅ **Sesiones Seguras**: Tokens y autenticación por sesión  
✅ **Control de Acceso**: Controladores públicos y privados  
✅ **Validación de Emails**: Formato válido requerido  
✅ **Manejo de Errores**: Excepciones capturadas

## Características Técnicas

### Patrón MVC
- **Modelos**: Clases DAO (Data Access Objects)
- **Vistas**: Plantillas TPL con motor de renderizado
- **Controladores**: Clases que heredan de PublicController o PrivateController

### Base de Datos
- Tablas normalizadas (users, products, transactions, transaction_items)
- Índices para optimización
- Vistas SQL para reportes

### API REST
- Endpoint: `index.php?page=Products_AddCart` (POST JSON)
- Respuesta: `{success: true/false, message, cartCount}`

### Sistema de Templates
- Sintaxis: `{{variable}}`, `{{foreach array as $item}}`, `{{if condition}}`
- Layouts principales y parciales
- Herencia de templates

## URLs Principales

| Ruta | Descripción |
|------|-------------|
| `index.php?page=Home` | Página de inicio |
| `index.php?page=Products_Products` | Catálogo de productos |
| `index.php?page=Sec_Login` | Iniciar sesión |
| `index.php?page=Sec_Register` | Crear cuenta |
| `index.php?page=Checkout_Cart` | Carrito (requiere login) |
| `index.php?page=Checkout_Checkout` | Proceso de pago (requiere login) |
| `index.php?page=Checkout_History` | Históricas (requiere login) |

## Pruebas

### Usuario de Prueba
- Email: test@example.com
- Contraseña: Test1234

### Productos de Prueba
Se incluyen 12 productos predeterminados con precios y descripciones.

## Desarrollo

### Agregar Nuevo Controlador

```php
<?php
namespace Controllers;

class MiControlador extends PublicController {
    public function run() :void {
        $data = ["titulo" => "Mi Página"];
        $this->render("mi_vista", $data);
    }
}
?>
```

### Crear Nueva Vista

```html
<!-- src/Views/templates/mi_vista.view.tpl -->
<h1>{{titulo}}</h1>
{{foreach items as $item}}
  <p>{{$item->name}}</p>
{{/foreach}}
```

### Consultar Base de Datos

```php
$products = \Dao\Products\Products::getAll();
$user = \Dao\Security\Security::getUserByEmail($email);
```

## Problemas Comunes

### "Base de datos no encontrada"
- Ejecutar: `mysql -u root -p < docs/scripts/00_database.sql`
- Verificar credenciales en `parameters.env`

### "Autoloader no encontrado"
- Ejecutar: `composer install`
- Verificar `vendor/autoload.php` existe

### "Carrito no persiste"
- Las sesiones PHP deben estar habilitadas
- Verificar configuración de cookies en el navegador

## API de Carrito

### Agregar Producto

```javascript
fetch('index.php?page=Products_AddCart', {
    method: 'POST',
    headers: {'Content-Type': 'application/json'},
    body: JSON.stringify({
        product_id: 1,
        quantity: 2
    })
})
.then(r => r.json())
.then(data => console.log(data));
```

## Base de Datos

### Diagrama de Relaciones

```
users (1) ---- (N) transactions
                      |
                      (1) ---- (N) transaction_items (N) ---- (1) products
```

### Scripts SQL

- `00_database.sql`: Creación de tablas y datos iniciales
- Vistas para reportes incluidas
- Índices para optimización de consultas

## Licencia

Proyecto educativo - SimplePHPMvcOOP Framework

## Autor

Equipo de Desarrollo - Curso de MVC con PHP

## Soporte

Para preguntas o problemas:
1. Revisar la documentación
2. Verificar logs en `error_log`
3. Consultar estructura de directorios

---

**Última actualización**: Diciembre 2025  
**Versión**: 1.0  
**Estado**: Producción
