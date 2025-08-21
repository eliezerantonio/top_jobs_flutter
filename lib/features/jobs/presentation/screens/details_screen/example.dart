//*Strategy
import 'dart:developer';

abstract class PaymentStrategy {
  void pay(double amount);
}

//*Concrete Strategies

class PaypalPayment implements PaymentStrategy {
  final String email;

  PaypalPayment(this.email);

  @override
  void pay(double amount) {
    log("Pagamento de $amount para $email");
  }
}

class VisaPayment implements PaymentStrategy {
  final String cardNumber;

  VisaPayment(this.cardNumber);

  @override
  void pay(double amount) {
    log("Pagamento de $amount para $cardNumber");
  }
}

class PhonePayment implements PaymentStrategy {
  final String phone;

  PhonePayment(this.phone);

  @override
  void pay(double amount) {
    log("Pagamento de $amount para $phone");
  }
}

//*Context

class PaymentContext {
  PaymentStrategy _strategy;

  PaymentContext(this._strategy);

  void setStrategy(PaymentStrategy strategy) {
    _strategy = strategy;
  }

  void executePayemnt(double amount) {
    _strategy.pay(amount);
  }
}

//*Client

void main() {
  final paymentContext = PaymentContext(PaypalPayment("eliezer@gmail.com"));
  paymentContext.executePayemnt(200);

  paymentContext.setStrategy(VisaPayment("2133-1212-424354-43434-"));
  paymentContext.executePayemnt(4000);

  paymentContext.setStrategy(PhonePayment("+2448473923823"));
  paymentContext.executePayemnt(5000);
}
