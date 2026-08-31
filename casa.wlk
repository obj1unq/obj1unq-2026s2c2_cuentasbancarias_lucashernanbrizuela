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


}



/*
En esta casa se tiene una cuenta corriente y una cuenta con gastos de mantenimiento, y de cada una se conoce su saldo, y es posible extraer y 
depositar dinero. 

1. **Cuenta corriente**: al depositar un monto de dinero, este se suma al saldo, y al extraer un monto, se resta. 
Esta cuenta permite tener saldos negativos sin límite.

2. **Cuenta con gastos de mantenimiento**: se aplica un costo a cada depósito.
 Es decir que al depositar, suma el importe indicado menos el costo por operación, pero al extraer, resta normalmente. 
 También permite saldo negativo, pero no permite un depósito de un monto menor o igual al costo de operación.

### Requerimientos
- Para cada cuenta, poder depositar, extraer y conocer el saldo.  
- Configurar una cuenta predeterminada para utilizar en los gastos de la casa.  
- Realizar un gasto en la casa, indicando el monto.  
- Saber el monto total gastado en la casa durante el mes actual.  
- Indicar el cambio de mes.  
*/
