import Foundation
import UIKit

final class AppTwoLoader {
    static let shared = AppTwoLoader()

    private var isLoaded = false
    private var facadeInstance: NSObject?

    func loadIfAvailable() {
        guard !isLoaded else { return }

        guard let bundlePath = Bundle.main.privateFrameworksPath else { return }

        let path = "\(bundlePath)/AppTwoRN.framework/AppTwoRN"
        guard dlopen(path, RTLD_NOW | RTLD_GLOBAL) != nil else {
            let error = String(cString: dlerror())
            print("[AppTwoLoader] Failed to load AppTwoRN: \(error)")
            return
        }

        guard let cls = NSClassFromString("AppTwoRNFacade") as? NSObject.Type else {
            print("[AppTwoLoader] AppTwoRNFacade class not found")
            return
        }

        facadeInstance = cls.value(forKey: "shared") as? NSObject
        isLoaded = true
    }

    func initialize() {
        guard let facade = facadeInstance else { return }
        facade.perform(NSSelectorFromString("initialize"))
    }

    func makeViewController() -> UIViewController? {
        guard let facade = facadeInstance else { return nil }
        return facade.perform(NSSelectorFromString("makeViewController"))?.takeRetainedValue() as? UIViewController
    }
}
