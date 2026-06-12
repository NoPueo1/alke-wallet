$(document).ready(function() {

    if (!localStorage.getItem('saldoWallet')) {
        localStorage.setItem('saldoWallet', '500000');
    }
    
    if (!localStorage.getItem('historial')) {
        var movimientosIniciales = [
            { fecha: '2026-06-10', tipo: 'Depósito', monto: 50000 },
            { fecha: '2026-06-11', tipo: 'Transferencia a Juan', monto: 20000 }
        ];
        localStorage.setItem('historial', JSON.stringify(movimientosIniciales));
    }

    var saldoDisponible = parseInt(localStorage.getItem('saldoWallet'));
    $('#txt-saldo').text(saldoDisponible.toLocaleString('es-CL'));

    var tablaMovimientos = $('#tabla-movimientos');
    if (tablaMovimientos.length > 0) {
        var historial = JSON.parse(localStorage.getItem('historial'));
        historial.forEach(function(item) {
            var claseColor = item.tipo.includes('Depósito') ? 'text-success' : 'text-danger';
            var prefijo = item.tipo.includes('Depósito') ? '+' : '-';
            tablaMovimientos.append(
                '<tr>' +
                    '<td>' + item.fecha + '</td>' +
                    '<td>' + item.tipo + '</td>' +
                    '<td class="' + claseColor + '">' + prefijo + '$' + item.monto.toLocaleString('es-CL') + '</td>' +
                '</tr>'
            );
        });
    }

    $('#form-login').on('submit', function(evento) {
        evento.preventDefault();
        var correo = $('#username').val();
        var clave = $('#password').val();

        if (correo === 'admin@alke.com' && clave === '123456') {
            window.location.href = 'index.html';
        } else {
            alert('Usuario o contraseña incorrectos.');
        }
    });

    $('#form-deposito').on('submit', function(evento) {
        evento.preventDefault();
        var montoIngresado = parseInt($('#monto-deposito').val());

        if (montoIngresado > 0) {
            var nuevoSaldo = saldoDisponible + montoIngresado;
            localStorage.setItem('saldoWallet', nuevoSaldo);

            var historialActual = JSON.parse(localStorage.getItem('historial'));
            historialActual.unshift({ fecha: '2026-06-11', tipo: 'Depósito', monto: montoIngresado });
            localStorage.setItem('historial', JSON.stringify(historialActual));

            alert('El depósito se realizó correctamente.');
            window.location.href = 'index.html';
        } else {
            alert('Por favor, ingrese un monto válido.');
        }
    });

    $('#form-envio').on('submit', function(evento) {
        evento.preventDefault();
        var montoEnviar = parseInt($('#monto-envio').val());
        var destinatario = $('#contacto-envio').val();

        if (montoEnviar > 0 && destinatario !== '') {
            if (montoEnviar <= saldoDisponible) {
                var nuevoSaldo = saldoDisponible - montoEnviar;
                localStorage.setItem('saldoWallet', nuevoSaldo);

                var historialActual = JSON.parse(localStorage.getItem('historial'));
                historialActual.unshift({ fecha: '2026-06-11', tipo: 'Transferencia a ' + destinatario, monto: montoEnviar });
                localStorage.setItem('historial', JSON.stringify(historialActual));

                alert('La transferencia se realizó correctamente.');
                window.location.href = 'index.html';
            } else {
                alert('No tienes saldo suficiente para esta operación.');
            }
        } else {
            alert('Verifica los datos ingresados.');
        }
    });
});