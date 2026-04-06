import UIKit

final class ErrorStateView: UIView {
    private enum Layout {
        static let cornerRadius: CGFloat = 28
        static let shadowRadius: CGFloat = 20
        static let shadowOffset = CGSize(width: 0, height: 10)
        static let horizontalInset: CGFloat = 24
        static let bottomInset: CGFloat = 24
        static let stackSpacing: CGFloat = 16
        static let retryButtonHeight: CGFloat = 48
        static let retryButtonMinWidth: CGFloat = 160
        static let titleFontSize: CGFloat = 24
        static let messageFontSize: CGFloat = 16
        static let buttonFontSize: CGFloat = 16
    }

    var onRetry: (() -> Void)?

    private let titleLabel = UILabel()
    private let messageLabel = UILabel()
    private let retryButton = UIButton(type: .system)
    private let stackView = UIStackView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        configureAppearance()
        configureHierarchy()
        configureConstraints()
    }

    private func configureAppearance() {
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = UIColor.white.withAlphaComponent(0.92)
        layer.cornerRadius = Layout.cornerRadius
        layer.cornerCurve = .continuous
        layer.borderWidth = 1
        layer.borderColor = UIColor.white.withAlphaComponent(0.7).cgColor
        layer.shadowColor = UIColor.black.withAlphaComponent(0.08).cgColor
        layer.shadowOpacity = 1
        layer.shadowRadius = Layout.shadowRadius
        layer.shadowOffset = Layout.shadowOffset

        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.font = .systemFont(ofSize: Layout.titleFontSize, weight: .semibold)
        titleLabel.textColor = UIColor(red: 0.12, green: 0.12, blue: 0.11, alpha: 1)
        titleLabel.textAlignment = .center
        titleLabel.text = "Что-то пошло не так"

        messageLabel.translatesAutoresizingMaskIntoConstraints = false
        messageLabel.font = .systemFont(ofSize: Layout.messageFontSize, weight: .medium)
        messageLabel.textColor = UIColor(red: 0.39, green: 0.36, blue: 0.32, alpha: 1)
        messageLabel.textAlignment = .center
        messageLabel.numberOfLines = 0

        retryButton.translatesAutoresizingMaskIntoConstraints = false
        retryButton.configuration = .filled()
        retryButton.configuration?.title = "Повторить"
        retryButton.configuration?.baseBackgroundColor = UIColor(red: 0.98, green: 0.74, blue: 0.15, alpha: 1)
        retryButton.configuration?.baseForegroundColor = UIColor(red: 0.12, green: 0.12, blue: 0.11, alpha: 1)
        retryButton.configuration?.cornerStyle = .capsule
        retryButton.titleLabel?.font = .systemFont(ofSize: Layout.buttonFontSize, weight: .semibold)
        retryButton.addAction(UIAction { [weak self] _ in
            self?.onRetry?()
        }, for: .touchUpInside)

        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.alignment = .center
        stackView.spacing = Layout.stackSpacing
        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(messageLabel)
        stackView.addArrangedSubview(retryButton)
    }

    private func configureHierarchy() {
        addSubview(stackView)
    }

    private func configureConstraints() {
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: topAnchor),
            stackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Layout.horizontalInset),
            stackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Layout.horizontalInset),
            stackView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -Layout.bottomInset),

            retryButton.heightAnchor.constraint(equalToConstant: Layout.retryButtonHeight),
            retryButton.widthAnchor.constraint(greaterThanOrEqualToConstant: Layout.retryButtonMinWidth)
        ])
    }

    func configure(message: String) {
        messageLabel.text = message
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
