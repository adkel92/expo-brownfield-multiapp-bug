import Foundation
import UIKit

final class AppOneLoader {
    static let shared = AppOneLoader()

    private var isLoaded = false
    private var facadeInstance: NSObject?

    func loadIfAvailable() {
        guard !isLoaded else { return }

        guard let bundlePath = Bundle.main.privateFrameworksPath else { return }

        let path = "\(bundlePath)/AppOneRN.framework/AppOneRN"
        guard dlopen(path, RTLD_NOW | RTLD_GLOBAL) != nil else {
            let error = String(cString: dlerror())
            print("[AppOneLoader] Failed to load AppOneRN: \(error)")
            return
        }

        guard let cls = NSClassFromString("AppOneRNFacade") as? NSObject.Type else {
            print("[AppOneLoader] AppOneRNFacade class not found")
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
