import Foundation

@main
struct SwiftSOLIDExamplesApp {
    static func main() async {
        await runSingleResponsibilityExample()
        runOpenClosedExample()
        runLiskovSubstitutionExample()
        runInterfaceSegregationExample()
        await runDependencyInversionExample()
    }
}
