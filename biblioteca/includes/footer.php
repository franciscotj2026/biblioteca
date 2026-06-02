        </div><!-- /content-wrapper -->
    </div><!-- /content -->
</div><!-- /wrapper -->

<!-- ═══════════ SCRIPTS ═══════════ -->
<!-- jQuery (requerido por DataTables) -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<!-- Bootstrap -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<!-- DataTables -->
<script src="https://cdn.datatables.net/1.11.5/js/jquery.dataTables.min.js"></script>
<script src="https://cdn.datatables.net/1.11.5/js/dataTables.bootstrap5.min.js"></script>
<!-- Chart.js -->
<script src="https://cdn.jsdelivr.net/npm/chart.js@3.9.1/dist/chart.min.js"></script>
<!-- Script principal del sistema -->
<script src="../js/script.js"></script>

<script>
    // Toggle sidebar en móvil
    document.getElementById('sidebarCollapse').addEventListener('click', function () {
        document.getElementById('sidebar').classList.toggle('active');
        document.getElementById('content').classList.toggle('active');
    });
    // ↑ DataTables se inicializa SOLO en script.js — no duplicar aquí
</script>

</body>
</html>
