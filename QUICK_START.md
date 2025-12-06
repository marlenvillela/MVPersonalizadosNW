# QUICK START - MVPersonalizados

## ⚡ Instalación Rápida (5 minutos)

### Paso 1: Instalar Dependencias
```bash
cd mvPersonalizados-master
composer install
```

### Paso 2: Crear Base de Datos
```bash
mysql -u root < docs/scripts/00_database.sql
```

### Paso 3: Configurar (Opcional)
```bash
# Si necesitas cambiar credenciales BD
nano parameters.env
# Cambiar DB_USER y DB_PSWD si es necesario
```

### Paso 4: Iniciar Servidor
```bash
php -S localhost:8000
```

### Paso 5: Acceder
```
http://localhost:8000
```

---

## 👤 Credenciales de Prueba

```
Email: test@example.com
Contraseña: Test1234
```

---

## 📍 Rutas Principales

| Ruta | Descripción |
|------|-------------|
| `/` | Página de inicio |
| `?page=Products_Products` | Catálogo |
| `?page=Sec_Register` | Crear cuenta |
| `?page=Sec_Login` | Iniciar sesión |
| `?page=Checkout_Cart` | Carrito (login requerido) |
| `?page=Checkout_History` | Mis compras (login requerido) |

---

## 🧪 Flujo de Prueba Completo

1. **Crear Cuenta**
   - Ir a "Crear Cuenta"
   - Email: `usuario@test.com`
   - Contraseña: `Test1234`
   - Confirmar

2. **Iniciar Sesión**
   - Ir a "Iniciar Sesión"
   - Usar credenciales creadas

3. **Comprar Producto**
   - Ir a "Catálogo"
   - Clic en "Agregar" en un producto
   - Ver carrito actualizado

4. **Ver Carrito**
   - Ir a "Carrito" desde menú
   - Verificar items y total

5. **Completar Compra**
   - Clic en "Proceder al Pago"
   - Clic en "Completar Compra"
   - Ver confirmación

6. **Ver Históricas**
   - Ir a "Mis Compras"
   - Ver transacción listada
   - Clic en "Ver Detalles"

---

## 📁 Estructura Importante

```
mvPersonalizados-master/
├── index.php              ← Punto de entrada
├── parameters.env         ← Configuración BD
├── composer.json          ← Autoloader
├── nav.config.json        ← Menú
├── src/
│   ├── Controllers/       ← Lógica (MVC)
│   ├── Dao/              ← Base de datos
│   ├── Views/            ← Plantillas
│   └── Utilities/        ← Helpers
├── public/
│   ├── css/              ← Estilos
│   └── js/               ← JavaScript
└── docs/scripts/
    └── 00_database.sql   ← Base de datos
```

---

## 🐛 Problemas Comunes

### Error: "Class 'Utilities\DotEnv' not found"
```bash
composer install
composer dumpautoload -o
```

### Error: "Database connection failed"
```bash
# Verificar MySQL está corriendo
mysql -u root -e "SELECT 1;"

# Verificar credenciales en parameters.env
nano parameters.env
```

### Error: "Template not found"
- Verificar archivo .tpl existe en `src/Views/templates/`
- Verificar ruta correcta en controlador

### Sesión no funciona
- Limpiar cookies en navegador
- Verificar PHP permite sesiones

---

## 📊 Base de Datos

### Tablas Principales

**users**
- ID de usuario
- Email y contraseña
- Nombre
- Datos de contacto

**products**
- ID de producto
- Nombre, descripción
- Precio, cantidad
- Categoría

**transactions**
- ID de transacción
- Usuario que compró
- Monto total
- Estado (PENDING, COMPLETED)

**transaction_items**
- Items de cada compra
- Producto, cantidad, precio

---

## 🔐 Seguridad

- ✅ Contraseñas hasheadas (SHA-256)
- ✅ Validación de entrada
- ✅ Sesiones protegidas
- ✅ Control de acceso
- ✅ Sanitización de datos

---

## 📱 Responsive

- ✅ Funciona en desktop
- ✅ Funciona en tablet
- ✅ Funciona en móvil
- ✅ Diseño adaptable

---

## 🛠️ Verificación de Instalación

```bash
# Ejecutar script de verificación
./verify-install.sh

# O manualmente
ls -la index.php
ls -la composer.json
ls -la src/Controllers/
ls -la docs/scripts/00_database.sql
```

---

## 📚 Documentación

| Archivo | Contenido |
|---------|----------|
| README.md | Descripción general |
| INSTALL.md | Instalación detallada |
| CHANGELOG.md | Historial cambios |
| EXECUTIVE_SUMMARY.md | Resumen ejecutivo |
| CONFIG_EXAMPLES.md | Ejemplos de config |
| TEAM.txt | Info del equipo |

---

## 🚀 Ir a Producción

1. **Cambiar DEVELOPMENT a 0** en `parameters.env`
2. **Cambiar PWD_HASH** a un valor único
3. **Usar contraseña fuerte** para BD
4. **Configurar HTTPS**
5. **Configurar PayPal real** (si aplica)

---

## 📞 Ayuda Rápida

### ¿Cómo agregar un producto?
- En BD: `INSERT INTO products VALUES (...)`

### ¿Cómo crear un usuario?
- Formulario: `/index.php?page=Sec_Register`

### ¿Cómo ver logs de error?
- `error_log` en raíz del proyecto
- O logs de PHP: `php_error.log`

### ¿Cómo resetear BD?
```bash
mysql -u root -e "DROP DATABASE mvpersonalizados;"
mysql -u root < docs/scripts/00_database.sql
```

---

## ✅ Checklist de Instalación

- [ ] Composer instalado
- [ ] PHP 7.4+ disponible
- [ ] MySQL/MariaDB corriendo
- [ ] `composer install` ejecutado
- [ ] BD creada
- [ ] `parameters.env` configurado
- [ ] Servidor iniciado
- [ ] `http://localhost:8000` accesible
- [ ] Puedes registrarte
- [ ] Puedes iniciar sesión
- [ ] Catálogo se carga
- [ ] Puedes agregar al carrito
- [ ] Flujo de compra funciona

---

## 🎯 Casos de Uso

### Como Visitante
1. Ver catálogo
2. Registrarse
3. Iniciar sesión

### Como Comprador
1. Navegar productos
2. Agregar al carrito
3. Procesar compra
4. Ver confirmación
5. Consultar históricas

### Como Administrador (Futuro)
1. Gestionar productos
2. Ver órdenes
3. Generar reportes

---

## 📦 Entrega

Para presentar el proyecto:

1. **Push a GitHub**
   ```bash
   git add .
   git commit -m "MVPersonalizados v1.0"
   git push origin main
   ```

2. **Incluir al profesor**
   - URL de GitHub
   - Script de BD
   - Archivo TEAM.txt
   - README.md

3. **Grabar video**
   - Mostrar catálogo
   - Crear cuenta
   - Completar compra
   - Ver históricas
   - Duración: ~10-15 minutos

---

## 🎓 Criterios Evaluados

✅ MVC (20 pts)  
✅ Seguridad (20 pts)  
✅ Catálogo + Carrito (20 pts)  
✅ Pagos (20 pts)  
✅ Históricas (10 pts)  
✅ Presentación (10 pts)  
= **100 PUNTOS TOTALES**

---

**¡Listo para comenzar!** 🚀

Si tienes dudas, revisar README.md o INSTALL.md
