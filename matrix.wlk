import pasajeros.*

object nave {
    const property tripulantes = [neo,morfeo,trinity] //podría manejar esta colección ccomo conjunto

    method tripulantes() = tripulantes
    method cantidadDeTripulantes() {
        return tripulantes.size()
    }

    method tripulanteConMayorVitalidad() {
        return tripulantes.max({t => t.vitalidad()})
    } 

    method estáElElegido() {
        return tripulantes.any({t => t.esElegido()})
    }

    method estáEquilibradaEnVitalidad(){
        return self.tripulanteConMayorVitalidad() <= self.tripulanteConMenorVitalidad() * 2
    }

    method tripulanteConMenorVitalidad(){
        return tripulantes.min({t => t.vitalidad()})
    }

    method chocarNave() {   
        tripulantes.forEach({t => t.saltarDeLaNave()})
        tripulantes.clear()
    } 

    method acelerarNave() {
        tripulantes.remove({t => t.esElegido()})
    }
}