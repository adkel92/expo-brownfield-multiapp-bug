import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Host App"
        view.backgroundColor = .systemBackground

        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stack.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: 32),
        ])

        let appOneButton = makeButton(title: "Open App One", color: .systemBlue, action: #selector(openAppOne))
        let appTwoButton = makeButton(title: "Open App Two", color: .systemPurple, action: #selector(openAppTwo))

        stack.addArrangedSubview(appOneButton)
        stack.addArrangedSubview(appTwoButton)
    }

    private func makeButton(title: String, color: UIColor, action: Selector) -> UIButton {
        var config = UIButton.Configuration.filled()
        config.title = title
        config.baseBackgroundColor = color
        config.cornerStyle = .medium
        config.contentInsets = NSDirectionalEdgeInsets(top: 14, leading: 32, bottom: 14, trailing: 32)
        let button = UIButton(configuration: config, primaryAction: nil)
        button.addTarget(self, action: action, for: .touchUpInside)
        return button
    }

    @objc private func openAppOne() {
        guard let vc = AppOneLoader.shared.makeViewController() else { return }
        navigationController?.pushViewController(vc, animated: true)
    }

    @objc private func openAppTwo() {
        guard let vc = AppTwoLoader.shared.makeViewController() else { return }
        navigationController?.pushViewController(vc, animated: true)
    }
}
