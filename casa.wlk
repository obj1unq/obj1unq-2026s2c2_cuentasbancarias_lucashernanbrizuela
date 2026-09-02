object casa {

    var montoTotalPorAhora = 0 //30
    var porcentajeDeViveros = 30
    var montoDeReparaciones = 0

    const estrategiaDeMantenimiento = estrategiaMínimoEIndispensable
    const cuentaPredeterminada = cuentaCombinada 

    method realizarGasto(monto) {
     montoTotalPorAhora += monto
     cuentaPredeterminada.extraer(monto)
    }

    method saldoDeCuenta() {
      return cuentaPredeterminada.saldoActual()
    }

    method montoTotalDeGastos() {
      return montoTotalPorAhora
    }

    method cambiarDeMes() {
      montoTotalPorAhora = 0
      estrategiaDeMantenimiento.ejecutarMantenimiento(self)
    }

    //PARTE3
    method romperAlgo(monto) {
      montoDeReparaciones += monto
    }

    method comprarViveres(porcentajeAComprar,calidad) {
      self.puedeComprarViveros(porcentajeAComprar)
      self.realizarGasto(porcentajeAComprar * calidad) //10 3
      porcentajeDeViveros += porcentajeAComprar
    }

    method puedeComprarViveros(porcentaje) {
      if ((porcentaje + porcentajeDeViveros) > 100){
        self.error("No puede comprar ese porcentaje")
      } 
    }

    method cantidadDeViveres() {
      return porcentajeDeViveros
    }

    method realizarReparaciones() {
      self.realizarGasto(montoDeReparaciones)
      montoDeReparaciones = 0
    }

    method tieneVíveresSuficientes() {
      return porcentajeDeViveros >= 40
    }
    
    method hayQueHacerReparaciones() {
      return montoDeReparaciones > 0 
    }

    method cantidadDeMonto() {
      return montoDeReparaciones
    }

    method estaEnOrden() {
      return not self.hayQueHacerReparaciones() && self.tieneVíveresSuficientes()
    }


}

object estrategiaMínimoEIndispensable {

  var calidadDeViveros = 3

  method ejecutarMantenimiento(casa) {
    if (not casa.tieneVíveresSuficientes()){
      casa.comprarViveres((40 - casa.cantidadDeViveres()),calidadDeViveros)
    }
    
  }
}

object estrategiaFull {

  method calidadDeViveros() {
    return 5
  }

  method ejecutarMantenimiento(casa) {
    if (casa.estaEnOrden()){
      casa.comprarViveres((100 - casa.cantidadDeViveres()),self.calidadDeViveros())
    }else{
      self.mantenerCasaQueNoestaEnOrden(casa)
    }
    
  }

  method mantenerCasaQueNoestaEnOrden(casa) {
    if (casa.cantidadDeViveres() < 40){
      casa.comprarViveres((40 - casa.cantidadDeViveres()),self.calidadDeViveros())
    }
    self.validarSiPuedePagarLasReparaciones(casa)
  }

  method validarSiPuedePagarLasReparaciones(casa) {
    if(casa.saldoDeCuenta() > casa.cantidadDeMonto()){
      casa.realizarReparaciones()
    }
  }

 
 
}

/*
2. Estrategia **Full**:  
   - Siempre usa calidad `5` para comprar víveres.  
   - Si la casa está en orden, llena los víveres al 100% (si es que no estaban ya al 100).  
   - Si no está en orden:  
     - Compra hasta llegar al 40% de víveres, si es que tiene menos de 40  
     - Luego, si hay que hacer reparaciones y el saldo de la cuenta alcanza para pagarlas,
      las hace (reparaciones = 0).  


*/



object cuentaCorriente {
    var saldoActual = 0

    method saldoActual() {
      return saldoActual
    }

    method extraer(monto) {
      saldoActual -= monto
    }

    method depositar(monto) {
      saldoActual += monto
    }


    method configurarSaldo(monto) {
        saldoActual = monto
    }

/*     method extraerLoMaximoPosible(monto) {
      if (monto > saldoActual){
        saldoActual = 0
      }
    } */


}

object cuentaConGastosDeMantenimiento {
    var saldoActual = 0 //80

    method saldoActual() {
      return saldoActual
    }

    method extraer(monto) {
      saldoActual -= monto
    }

    method depositar(monto) {
      self.esValidoElMonto(monto)
      saldoActual += (monto - self.costoDeOperacion())
    }

    method costoDeOperacion() {
      return 20
    }

    method esValidoElMonto(monto) {
      if (monto <= self.costoDeOperacion()){
        self.error("No es validad el monto")
      }
    }

    method configurarSaldo(monto) {
        saldoActual = monto
    }

    method extraerLoMaximoPosible(monto) {
      if (monto > saldoActual){
        saldoActual = 0
      }else{
        saldoActual = saldoActual - monto
      }
    }

}


object cuentaCombinada {
  var cuentaPrimaria   = cuentaConGastosDeMantenimiento //80 -- 0
  var cuentaSecundaria = cuentaCorriente //300    -  280-0

  method depositar(monto) {
    cuentaPrimaria.depositar(monto)
  }

  method extraer(monto) { //280
    self.esPosibleExtraer(monto, self.saldoActual())
    //self.esPosibleExtraer(monto, cuentaPrimaria.saldoActual())
    cuentaPrimaria.extraerLoMaximoPosible(monto)
    cuentaSecundaria.extraer(monto - cuentaPrimaria.saldoActual())
    
  }

  method esPosibleExtraer(monto,saldoActual) {
    if (monto > saldoActual){
      self.error("No es posible extraer el dinero")
    }
  }

  method saldoActual() { //80 --- 20
    return self.saldoSICeroSIno(cuentaPrimaria.saldoActual()) + self.saldoSICeroSIno(cuentaSecundaria.saldoActual())
  }

  method saldoSICeroSIno(saldo) {
    if (saldo > 0){
      return saldo
    }else{
      return 0
    }
  }


}



/*
## Ejercicio 2. Cuentas combinadas

Una **cuenta combinada** es una cuenta que se basa en otras 2 cuentas, una _primaria_ y una _secundaria_, de la siguiente manera:

- Si se deposita, el importe va a la primaria.  
- Si se extrae:  
  - Primero se descuenta de la primaria todo lo posible, sin dejarla en negativo.  
  - Lo que reste pagar se descuenta de la secundaria.  

Es importante la siguiente restricción: 
en este esquema ninguna de las dos puede quedar con saldo negativo (a diferencia de las otras cuentas 
por separado). 

Es decir que la cuenta combinada solo puede utilizar el saldo positivo de sus cuentas internas.

Si una de las cuentas internas tiene un monto negativo (por ejemplo -100), 
la cuenta combinada la considera como si estuviera en 0, y no podría extraer nada de ahí.

Similarmente, si una cuenta interna tiene saldo 100, no es posible extraer 200, aunque la cuenta interna por si sola acepte saldo negativo.

Se puede considerar que el saldo de una cuenta combinada es *la suma de los saldos positivos* de la primaria y la secundaria, 
y que no se puede realizar ninguna extracción que supere ese monto.

Tip: El método max de los números puede simplificar el código: `0.max(100)` da `100`, mientras que `0.max(-100)` da 0
*/
