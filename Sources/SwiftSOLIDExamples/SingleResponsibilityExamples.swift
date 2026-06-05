import Foundation

final class LoginValidator {
    func isValid(email: String, password: String) -> Bool {
        email.contains("@") && password.count >= 6
    }
}

protocol AuthServicing {
    func login(email: String, password: String) async throws
}

protocol LoginRouting {
    func goToHome()
}

final class AuthService: AuthServicing {
    func login(email: String, password: String) async throws {
        print("Logging in with email: \(email)")
    }
}

final class LoginRouter: LoginRouting {
    func goToHome() {
        print("Navigate to home screen")
    }
}

final class LoginViewModel {
    private let validator: LoginValidator
    private let authService: AuthServicing
    private let router: LoginRouting

    init(
        validator: LoginValidator,
        authService: AuthServicing,
        router: LoginRouting
    ) {
        self.validator = validator
        self.authService = authService
        self.router = router
    }

    func login(email: String, password: String) async throws {
        guard validator.isValid(email: email, password: password) else {
            print("Invalid login data")
            return
        }

        try await authService.login(email: email, password: password)
        router.goToHome()
    }
}

func runSingleResponsibilityExample() async {
    print("=== Single Responsibility Principle ===")
    let viewModel = LoginViewModel(
        validator: LoginValidator(),
        authService: AuthService(),
        router: LoginRouter()
    )
    try? await viewModel.login(email: "test@example.com", password: "123456")
    print()
}
