object gasto {

    var gastoAcumulado = 0

    method gastoAcumulado() = gastoAcumulado

    method pasarPorRuta(ruta, vehiculo) {
        gastoAcumulado += ruta.cobro(vehiculo)
    }
}

object verdurin {

    var pesoQueCarga = 10*50

    var kilometraje = 700000

    const velocidadMaxima = 80

    method cargarNuevosCajones(cantidad, peso) {
        pesoQueCarga = cantidad*peso
    }

    method pesoQueCarga() = pesoQueCarga

    method velocidadActual() = velocidadMaxima - self.pesoQueCarga() / 500

    method viajar(ruta) {
        if (self.velocidadActual() <= ruta.velocidadMaximaPermitida()) {
            gasto.pasarPorRuta(ruta, self)
            kilometraje += ruta.distanciaARecorrer()
        }
    }
}

object scanion5000 {
    const volumenTransportado = 5000
    const velocidadMaxima = 140

    var densidadLiquidoTransportado = 1

    method cargarConNuevoLiquido(densidad) {
        densidadLiquidoTransportado = densidad
    }

    method pesoQueCarga() = volumenTransportado*densidadLiquidoTransportado

    method velocidadActual() = velocidadMaxima

    method viajar(ruta) {
        if (self.velocidadActual() <= ruta.velocidadMaximaPermitida()) {
            gasto.pasarPorRuta(ruta, self)
        }
    }
}

object cerealitas {
    var nivelDeDeterioro = 0

    var pesoQueCarga = 0

    // Para cada viaje que realiza, se determina la cantidad de carga que va a llevar

    method velocidadActual() = if (nivelDeDeterioro < 10) 40 else 60 - nivelDeDeterioro
    
    method cargarPeso(peso) {
        pesoQueCarga = peso
    }

    method viajar(ruta) {
        if (self.velocidadActual() <= ruta.velocidadMaximaPermitida()) {
            gasto.pasarPorRuta(ruta, self)
            nivelDeDeterioro += (self.velocidadActual() - 45).max(0)
        }
    }
}

object rutatlantica { // ruta
    method velocidadMaximaPermitida() = 75
    method distanciaARecorrer() = 400
    method cobro(vehiculo) = 7000 + 100*(vehiculo.pesoQueCarga()/1000)
}