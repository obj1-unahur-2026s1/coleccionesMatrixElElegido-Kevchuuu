object neo {
    var energia = 100
    var vitalidad = 10

    method energia() = energia
    method vitalidad() {
        vitalidad = self.energia()/10
    } 

    method saltarDeLaNave() {
        self.seCansa()
    } 

    method seCansa(){
        self.energia()/2
    } 

    method esElegido() = true   
}

object morfeo {
    var vitalidad = 8
    var estaCansado = false

    method vitalidad() = vitalidad
    
    method saltarDeLaNave() {
        self.seCansa()
    } 

    method seCansa() {
        self.vitalidad() - 1
        estaCansado = !estaCansado
    }

    method esElegido() = false
}

object trinity {
    const vitalidad = 0
    
    method vitalidad() = vitalidad
    // se puede usar method vitalidad() = 0 sin necesidad de declarar
    // una constante
    method saltarDeLaNave() {
        self.seCansa()
    } 

    // method seCansa() {}   se puede usar un methos con contenido vacio
 
    method seCansa() {
        self.vitalidad()
    } 

    method esElegido() = false
}