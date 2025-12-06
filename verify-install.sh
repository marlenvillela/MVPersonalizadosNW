#!/bin/bash

echo "=========================================="
echo "Verificación de Instalación - MVPersonalizados"
echo "=========================================="
echo ""

# Colores
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Función para verificar archivos
check_file() {
    if [ -f "$1" ]; then
        echo -e "${GREEN}✓${NC} $1"
        return 0
    else
        echo -e "${RED}✗${NC} $1"
        return 1
    fi
}

# Función para verificar directorios
check_dir() {
    if [ -d "$1" ]; then
        echo -e "${GREEN}✓${NC} $1/ (directorio)"
        return 0
    else
        echo -e "${RED}✗${NC} $1/ (directorio)"
        return 1
    fi
}

echo "Verificando Configuración:"
echo "=========================="
check_file "parameters.env"
check_file "nav.config.json"
check_file "composer.json"
check_file "index.php"
echo ""

echo "Verificando Controladores:"
echo "=========================="
check_file "src/Controllers/HomeController.php"
check_file "src/Controllers/Error.php"
check_file "src/Controllers/NoAuth.php"
check_file "src/Controllers/Sec/Login.php"
check_file "src/Controllers/Sec/Register.php"
check_file "src/Controllers/Sec/Logout.php"
check_file "src/Controllers/Products/Products.php"
check_file "src/Controllers/Products/AddCart.php"
check_file "src/Controllers/Checkout/Cart.php"
check_file "src/Controllers/Checkout/Checkout.php"
check_file "src/Controllers/Checkout/History.php"
check_file "src/Controllers/Checkout/Success.php"
echo ""

echo "Verificando Clases de Utilidad:"
echo "================================"
check_file "src/Utilities/Context.php"
check_file "src/Utilities/DotEnv.php"
check_file "src/Utilities/Site.php"
check_file "src/Utilities/Security.php"
check_file "src/Utilities/Nav.php"
check_file "src/Utilities/Validators.php"
check_file "src/Utilities/ArrUtils.php"
echo ""

echo "Verificando DAOs:"
echo "================="
check_file "src/Dao/Dao.php"
check_file "src/Dao/Table.php"
check_file "src/Dao/Security/Security.php"
check_file "src/Dao/Products/Products.php"
check_file "src/Dao/Cart/Cart.php"
echo ""

echo "Verificando Vistas:"
echo "==================="
check_file "src/Views/Renderer.php"
check_file "src/Views/templates/layout.view.tpl"
check_file "src/Views/templates/privatelayout.view.tpl"
check_file "src/Views/templates/home.view.tpl"
check_file "src/Views/templates/error.view.tpl"
check_file "src/Views/templates/noauth.view.tpl"
check_file "src/Views/templates/sec/login.view.tpl"
check_file "src/Views/templates/sec/register.view.tpl"
check_file "src/Views/templates/sec/register_success.view.tpl"
check_file "src/Views/templates/products/products.view.tpl"
check_file "src/Views/templates/checkout/cart.view.tpl"
check_file "src/Views/templates/checkout/checkout.view.tpl"
check_file "src/Views/templates/checkout/history.view.tpl"
check_file "src/Views/templates/checkout/success.view.tpl"
echo ""

echo "Verificando Estilos y Scripts:"
echo "=============================="
check_file "public/css/style.css"
check_file "public/css/responsive.css"
check_file "public/js/cart.js"
echo ""

echo "Verificando Documentación y Base de Datos:"
echo "=========================================="
check_file "README.md"
check_file "docs/scripts/00_database.sql"
check_file "TEAM.txt"
check_file ".gitignore"
echo ""

echo "Verificando Directorios:"
echo "========================"
check_dir "src/Controllers"
check_dir "src/Dao"
check_dir "src/Views"
check_dir "src/Utilities"
check_dir "public/css"
check_dir "public/js"
check_dir "docs/scripts"
echo ""

echo "Próximos Pasos:"
echo "==============="
echo "1. Ejecutar: composer install"
echo "2. Crear BD: mysql -u root -p < docs/scripts/00_database.sql"
echo "3. Editar: parameters.env (credenciales BD)"
echo "4. Iniciar: php -S localhost:8000"
echo "5. Acceder: http://localhost:8000"
echo ""

echo "=========================================="
echo "Verificación Completada"
echo "=========================================="
