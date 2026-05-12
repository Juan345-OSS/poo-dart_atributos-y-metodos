void main(){
  CuentaBancaria cuenta = new CuentaBancaria();
  cuenta.titular = "Juan Pérez";
  cuenta.saldo = 1000.0;
  cuenta.depositar(500.0);
  cuenta.retirar(200.0);
  double saldoActual = cuenta.consultarSaldo();
  print(saldoActual);
  bool activa = cuenta.esCuentaActiva();
  print(activa);
}
class CuentaBancaria{
  String? titular;
  double? saldo;
  void depositar(double cantidad){
    this.saldo = this.saldo! + cantidad;
    print("Depósito realizado. Nuevo saldo: $saldo");
  }

  void retirar(double cantidad){
    if(cantidad > saldo!){
      print("Fondos insuficientes. Saldo actual: $saldo");
    } else {
      this.saldo = this.saldo! - cantidad;
      print("Retiro realizado. Nuevo saldo: $saldo");
    }
  }

  double consultarSaldo(){
    return this.saldo!;
  }

  bool esCuentaActiva(){
    if(saldo! > 0){
      return true;
    } else {
      return false;
    }   
  }
}