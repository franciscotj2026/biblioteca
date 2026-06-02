/* =====================================================
   SISTEMA BIBLIOTECA - SAN FRANCISCO SUR
   js/script.js
   ===================================================== */

document.addEventListener('DOMContentLoaded', function () {

    // ── SIDEBAR TOGGLE ────────────────────────────────
    const sidebarBtn = document.getElementById('sidebarCollapse');
    const sidebar    = document.getElementById('sidebar');
    const content    = document.getElementById('content');

    if (sidebarBtn) {
        sidebarBtn.addEventListener('click', function () {
            sidebar.classList.toggle('active');
            content.classList.toggle('active');
        });
    }

    // ── AUTO-CERRAR ALERTAS ───────────────────────────
    // Las alertas de éxito se cierran solas después de 4 segundos
    document.querySelectorAll('.alert-success, .alert-info').forEach(function (alerta) {
        setTimeout(function () {
            const bsAlert = bootstrap.Alert.getOrCreateInstance(alerta);
            if (bsAlert) bsAlert.close();
        }, 4000);
    });

    // ── CONFIRMAR ELIMINACIÓN ─────────────────────────
    // Para cualquier enlace con data-confirm
    document.querySelectorAll('[data-confirm]').forEach(function (el) {
        el.addEventListener('click', function (e) {
            const msg = this.getAttribute('data-confirm') || '¿Estás seguro?';
            if (!confirm(msg)) e.preventDefault();
        });
    });

    // ── DATATABLES ────────────────────────────────────
    if (typeof $.fn.DataTable !== 'undefined') {
        $('.datatable').DataTable({
            language: {
                search:           'Buscar:',
                lengthMenu:       'Mostrar _MENU_ registros',
                info:             'Mostrando _START_ a _END_ de _TOTAL_ registros',
                infoEmpty:        'Sin registros disponibles',
                infoFiltered:     '(filtrado de _MAX_ registros totales)',
                zeroRecords:      'No se encontraron resultados',
                paginate: {
                    first:    'Primero',
                    last:     'Último',
                    next:     'Siguiente',
                    previous: 'Anterior'
                }
            },
            pageLength:    10,
            lengthMenu:    [5, 10, 25, 50],
            responsive:    true,
            order:         [],   // Sin orden predeterminado
            columnDefs: [
                { orderable: false, targets: -1 }  // Última columna (acciones) no ordenable
            ]
        });
    }

    // ── VALIDACIÓN DE FECHAS ──────────────────────────
    // Fecha límite de préstamo no puede ser anterior a hoy
    const fechaLimite = document.querySelector('input[name="fecha_limite"]');
    if (fechaLimite) {
        const hoy = new Date().toISOString().split('T')[0];
        fechaLimite.setAttribute('min', hoy);

        fechaLimite.addEventListener('change', function () {
            if (this.value < hoy) {
                mostrarToast('La fecha límite no puede ser anterior a hoy.', 'warning');
                this.value = '';
            }
        });
    }

    // ── VALIDACIÓN DE AÑO DEL LIBRO ──────────────────
    const inputAnio = document.querySelector('input[name="anio"]');
    if (inputAnio) {
        const anioActual = new Date().getFullYear();
        inputAnio.setAttribute('max', anioActual);

        inputAnio.addEventListener('blur', function () {
            const val = parseInt(this.value);
            if (this.value && (val < 1000 || val > anioActual)) {
                mostrarToast('El año debe estar entre 1000 y ' + anioActual + '.', 'warning');
                this.value = '';
            }
        });
    }

    // ── VALIDACIÓN DE STOCK ───────────────────────────
    const inputStock = document.querySelector('input[name="stock"]');
    if (inputStock) {
        inputStock.addEventListener('blur', function () {
            if (parseInt(this.value) < 1) {
                mostrarToast('El stock debe ser al menos 1.', 'warning');
                this.value = 1;
            }
        });
    }

    // ── VALIDACIÓN DE CONTRASEÑA ──────────────────────
    const inputPass = document.querySelector('input[name="password"]');
    if (inputPass && inputPass.hasAttribute('required')) {
        inputPass.addEventListener('blur', function () {
            if (this.value.length > 0 && this.value.length < 6) {
                mostrarToast('La contraseña debe tener al menos 6 caracteres.', 'warning');
                this.focus();
            }
        });
    }

    // ── BÚSQUEDA EN TIEMPO REAL (tabla simple) ────────
    const inputBusqueda = document.getElementById('busquedaLocal');
    if (inputBusqueda) {
        inputBusqueda.addEventListener('keyup', function () {
            const filtro = this.value.toLowerCase();
            document.querySelectorAll('tbody tr').forEach(function (fila) {
                const texto = fila.textContent.toLowerCase();
                fila.style.display = texto.includes(filtro) ? '' : 'none';
            });
        });
    }

    // ── MARCAR FILAS VENCIDAS ─────────────────────────
    document.querySelectorAll('tbody tr').forEach(function (fila) {
        if (fila.textContent.includes('Vencido') || fila.querySelector('.bg-danger')) {
            fila.classList.add('table-danger');
        }
    });

    // ── TOOLTIP DE BOOTSTRAP ──────────────────────────
    const tooltips = document.querySelectorAll('[title]');
    tooltips.forEach(function (el) {
        new bootstrap.Tooltip(el, { trigger: 'hover', placement: 'top' });
    });

    // ── CONTADOR DE CARACTERES (textarea) ────────────
    document.querySelectorAll('textarea').forEach(function (ta) {
        const max = ta.getAttribute('maxlength');
        if (max) {
            const contador = document.createElement('small');
            contador.className = 'text-muted d-block text-end';
            contador.textContent = '0 / ' + max;
            ta.parentNode.appendChild(contador);
            ta.addEventListener('input', function () {
                contador.textContent = this.value.length + ' / ' + max;
            });
        }
    });

});

// ── FUNCIÓN: TOAST DE NOTIFICACIÓN ───────────────────
function mostrarToast(mensaje, tipo) {
    tipo = tipo || 'info';

    const colores = {
        success: '#28a745',
        danger:  '#dc3545',
        warning: '#ffc107',
        info:    '#667eea'
    };

    const iconos = {
        success: 'fas fa-check-circle',
        danger:  'fas fa-exclamation-circle',
        warning: 'fas fa-exclamation-triangle',
        info:    'fas fa-info-circle'
    };

    // Contenedor de toasts
    let contenedor = document.getElementById('toast-container');
    if (!contenedor) {
        contenedor = document.createElement('div');
        contenedor.id = 'toast-container';
        contenedor.style.cssText = `
            position: fixed;
            bottom: 24px;
            right: 24px;
            z-index: 9999;
            display: flex;
            flex-direction: column;
            gap: 10px;
        `;
        document.body.appendChild(contenedor);
    }

    const toast = document.createElement('div');
    toast.style.cssText = `
        background: white;
        border-left: 4px solid ${colores[tipo]};
        border-radius: 10px;
        padding: 14px 18px;
        min-width: 280px;
        max-width: 360px;
        box-shadow: 0 8px 24px rgba(0,0,0,0.12);
        display: flex;
        align-items: center;
        gap: 12px;
        animation: slideIn 0.3s ease;
        font-size: 0.9rem;
        color: #333;
    `;

    toast.innerHTML = `
        <i class="${iconos[tipo]}" style="color:${colores[tipo]};font-size:1.1rem;flex-shrink:0"></i>
        <span style="flex:1">${mensaje}</span>
        <button onclick="this.parentNode.remove()" style="background:none;border:none;color:#aaa;font-size:1.1rem;cursor:pointer;padding:0;line-height:1">&times;</button>
    `;

    // Agregar animación CSS
    if (!document.getElementById('toast-styles')) {
        const style = document.createElement('style');
        style.id = 'toast-styles';
        style.textContent = `
            @keyframes slideIn {
                from { opacity: 0; transform: translateX(30px); }
                to   { opacity: 1; transform: translateX(0); }
            }
        `;
        document.head.appendChild(style);
    }

    contenedor.appendChild(toast);

    // Auto-cerrar después de 4 segundos
    setTimeout(function () {
        toast.style.opacity = '0';
        toast.style.transition = 'opacity 0.3s';
        setTimeout(function () { toast.remove(); }, 300);
    }, 4000);
}

// ── FUNCIÓN: CONFIRMAR ACCIÓN ─────────────────────────
function confirmarAccion(mensaje, url) {
    if (confirm(mensaje || '¿Estás seguro de esta acción?')) {
        window.location.href = url;
    }
}

// ── FUNCIÓN: IMPRIMIR SECCIÓN ─────────────────────────
function imprimirSeccion(idElemento) {
    const contenido  = document.getElementById(idElemento).innerHTML;
    const ventana    = window.open('', '_blank');
    ventana.document.write(`
        <html>
        <head>
            <title>Imprimir - Biblioteca San Francisco Sur</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
            <style>
                body { padding: 20px; font-family: 'Segoe UI', sans-serif; }
                .btn, .no-print { display: none !important; }
                @media print { .no-print { display: none; } }
            </style>
        </head>
        <body>
            <h4 class="mb-3">Biblioteca - Unidad Educativa San Francisco Sur</h4>
            ${contenido}
            <script>window.onload = function(){ window.print(); window.close(); }<\/script>
        </body>
        </html>
    `);
    ventana.document.close();
}