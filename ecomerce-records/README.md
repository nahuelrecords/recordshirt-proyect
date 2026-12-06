# BLOCK — Starter ecommerce streetwear

Starter visual para una tienda argentina de indumentaria. Incluye storefront responsive, catálogo de demostración, carrito local y un panel administrativo de demostración.

## Ejecutar localmente
Abrí `index.html` en el navegador. Para una experiencia local más consistente, servilo con cualquier servidor estático (por ejemplo `python -m http.server 8000`) y visitá `http://localhost:8000`.

## Qué funciona en esta entrega
- Diseño responsive streetwear.
- Catálogo de productos de ejemplo y filtros.
- Selección de talle y carrito persistido en el navegador.
- Panel de demostración para agregar/eliminar productos en el navegador.
- Flujo de pedido de demostración vía WhatsApp si se configura un número.

## Qué NO está listo para producción
El panel guarda datos en localStorage y no tiene login real. El carrito es local. No hay pago online real, control de stock centralizado ni pedidos persistentes. No publiques `admin.html` como panel de producción hasta conectar autenticación y autorización.

## Arquitectura de producción prevista
- Frontend estático: HTML/CSS/JS.
- Supabase: PostgreSQL, Auth y Storage.
- Mercado Pago Checkout Pro: crear preferencia en una función backend/Edge Function; nunca desde el navegador con access token privado.
- Webhook de Mercado Pago: validar firma/estado en backend y actualizar pedido.
- Stock: reservar/descontar unidades mediante transacción segura en backend.
- Hosting: Vercel o hosting estático compatible.

## Configuración
1. Crear proyecto en Supabase.
2. Ejecutar `supabase/schema.sql` en SQL Editor.
3. Crear bucket de imágenes `product-images`.
4. Configurar políticas Storage para lectura pública y carga solo para usuarios administradores autenticados.
5. Crear un usuario administrador y restringir el panel con Supabase Auth.
6. Completar `config.js` con Supabase URL y publishable/anon key.
7. Implementar funciones backend para CRUD de catálogo, creación de pedidos, checkout y webhook antes de aceptar pagos reales.

## Datos que faltan para personalizar
- Nombre real de la marca y dominio.
- Logo y paleta definitiva.
- Fotos/mockups reales de las prendas.
- Dirección/zonas de envío y operador logístico.
- Credenciales de Supabase y Mercado Pago (se configuran en los servicios; no compartir secretos en el chat).
