object casa {
    var gastosDelMes = 0
    var cuenta = cuentaCorriente
    
    method cambioDeMes(){
        gastosDelMes = 0
    }

    method realizarGasto(gasto){

        cuenta.extraer(gasto)
        gastosDelMes = gastosDelMes + gasto

    }

    method cuenta(_cuenta){
        cuenta = _cuenta
    }

    method gastosDelMes(){
        return gastosDelMes
    }

    method cuenta(){
        return cuenta
    }

}

object cuentaCorriente{

    var saldo = 300

    method saldo(){
        return saldo
    }

    method extraer(monto){

        saldo = saldo - monto

    }

    //debería validar acá que el monto sea >0?
    method depositar(monto){

        saldo = saldo + monto
    }

}

object cuentaGastos{

    var saldo = 0
    const costoDeOperacion = 20

    method saldo(){
        return saldo
    }

    method extraer(monto){
        saldo = saldo - monto
    }

    method costoDeOperacion(){
        return costoDeOperacion
    }
    
    
    method depositar(monto){



        if ( self.puedeExtraer(monto) ){
            saldo = saldo + (monto - costoDeOperacion)
        }else{
            self.error("El depósito debe cubrir el costo de la operación.")
        }
    }

    method puedeExtraer(monto){

        return monto >= costoDeOperacion
    }

}