object casa {

    var montoTotalPorAhora = 0
    const cuentaPredeterminada = cuentaCorriente 

    method realizarGasto(monto) {
     montoTotalPorAhora += monto
     cuentaPredeterminada.extraer(monto)
    }

    method montoTotalDeGastos() {
      return montoTotalPorAhora
    }

    method cambiarDeMes() {
      montoTotalPorAhora = 0
    }

}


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



}

object cuentaConGastosDeMantenimiento {
    var saldoActual = 0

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


}


object cuentaCombinada {
  var cuentaPrimaria   = cuentaConGastosDeMantenimiento
  var cuentaSecundaria = cuentaCorriente

  method depositar(monto) {
    cuentaPrimaria.depositar(monto)
  }

  method extraer(monto) {
    self.esPosibleExtraer(monto, (cuentaPrimaria.saldoActual() + cuentaSecundaria.saldoActual()))
    self.esPosibleExtraer(monto, cuentaPrimaria.saldoActual())
    cuentaPrimaria.extraer(monto)
    cuentaSecundaria.extraer(monto-cuentaPrimaria.saldoActual())
  }

  method esPosibleExtraer(monto,saldoActual) {
    if (monto > saldoActual){
      self.error("No es posible extraer el dinero")
    }
  }

  method saldoActual() {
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
en este esquema ninguna de las dos puede quedar con saldo negativo (a diferencia de las otras cuentas por separado). 

Es decir que la cuenta combinada solo puede utilizar el saldo positivo de sus cuentas internas.

Si una de las cuentas internas tiene un monto negativo (por ejemplo -100), 
la cuenta combinada la considera como si estuviera en 0, y no podría extraer nada de ahí.

Similarmente, si una cuenta interna tiene saldo 100, no es posible extraer 200, aunque la cuenta interna por si sola acepte saldo negativo.

Se puede considerar que el saldo de una cuenta combinada es *la suma de los saldos positivos* de la primaria y la secundaria, 
y que no se puede realizar ninguna extracción que supere ese monto.

Tip: El método max de los números puede simplificar el código: `0.max(100)` da `100`, mientras que `0.max(-100)` da 0
*/
