import Foundation

protocol PaymentMethod {
    func pay(amount: Double)
}

final class CardPayment: PaymentMethod {
    func pay(amount: Double) {
        print("Paid \(amount) by Card")
    }
}

final class WalletPayment: PaymentMethod {
    func pay(amount: Double) {
        print("Paid \(amount) by Wallet")
    }
}

final class ApplePayPayment: PaymentMethod {
    func pay(amount: Double) {
        print("Paid \(amount) by Apple Pay")
    }
}

final class PaymentProcessor {
    private let paymentMethod: PaymentMethod

    init(paymentMethod: PaymentMethod) {
        self.paymentMethod = paymentMethod
    }

    func execute(amount: Double) {
        paymentMethod.pay(amount: amount)
    }
}

func runOpenClosedExample() {
    print("=== Open/Closed Principle ===")
    let cardProcessor = PaymentProcessor(paymentMethod: CardPayment())
    cardProcessor.execute(amount: 100)

    let walletProcessor = PaymentProcessor(paymentMethod: WalletPayment())
    walletProcessor.execute(amount: 200)

    let applePayProcessor = PaymentProcessor(paymentMethod: ApplePayPayment())
    applePayProcessor.execute(amount: 300)
    print()
}
