import UIKit

class WeatherCardView: UIView {
    private enum Layout {
        static let cornerRadius: CGFloat = 30
        static let shadowRadius: CGFloat = 22
        static let shadowOffset = CGSize(width: 0, height: 10)
        static let borderWidth: CGFloat = 1
        static let contentSpacing: CGFloat = 18
        static let contentInsets = NSDirectionalEdgeInsets(top: 22, leading: 22, bottom: 22, trailing: 22)
    }

    let contentStack = UIStackView()
    private let backgroundView = UIView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        configureAppearance()
        configureHierarchy()
        configureConstraints()
    }

    private func configureAppearance() {
        translatesAutoresizingMaskIntoConstraints = false
        layer.shadowColor = UIColor.black.withAlphaComponent(0.08).cgColor
        layer.shadowOpacity = 1
        layer.shadowRadius = Layout.shadowRadius
        layer.shadowOffset = Layout.shadowOffset

        backgroundView.translatesAutoresizingMaskIntoConstraints = false
        backgroundView.backgroundColor = UIColor.white.withAlphaComponent(0.9)
        backgroundView.layer.cornerRadius = Layout.cornerRadius
        backgroundView.layer.cornerCurve = .continuous
        backgroundView.layer.borderWidth = Layout.borderWidth
        backgroundView.layer.borderColor = UIColor.white.withAlphaComponent(0.45).cgColor
        backgroundView.clipsToBounds = true

        contentStack.translatesAutoresizingMaskIntoConstraints = false
        contentStack.axis = .vertical
        contentStack.spacing = Layout.contentSpacing
        contentStack.isLayoutMarginsRelativeArrangement = true
        contentStack.directionalLayoutMargins = Layout.contentInsets
    }

    private func configureHierarchy() {
        addSubview(backgroundView)
        backgroundView.addSubview(contentStack)
    }

    private func configureConstraints() {
        NSLayoutConstraint.activate([
            backgroundView.topAnchor.constraint(equalTo: topAnchor),
            backgroundView.leadingAnchor.constraint(equalTo: leadingAnchor),
            backgroundView.trailingAnchor.constraint(equalTo: trailingAnchor),
            backgroundView.bottomAnchor.constraint(equalTo: bottomAnchor),

            contentStack.topAnchor.constraint(equalTo: backgroundView.topAnchor),
            contentStack.leadingAnchor.constraint(equalTo: backgroundView.leadingAnchor),
            contentStack.trailingAnchor.constraint(equalTo: backgroundView.trailingAnchor),
            contentStack.bottomAnchor.constraint(equalTo: backgroundView.bottomAnchor)
        ])
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        layer.shadowPath = UIBezierPath(
            roundedRect: bounds,
            cornerRadius: backgroundView.layer.cornerRadius
        ).cgPath
    }

    func setCardColors(backgroundColor: UIColor, borderColor: UIColor) {
        backgroundView.backgroundColor = backgroundColor
        backgroundView.layer.borderColor = borderColor.cgColor
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

final class InsetLabel: UILabel {
    var insets = UIEdgeInsets(top: 8, left: 12, bottom: 8, right: 12)

    override func textRect(forBounds bounds: CGRect, limitedToNumberOfLines numberOfLines: Int) -> CGRect {
        let insetBounds = bounds.inset(by: insets)
        let textRect = super.textRect(forBounds: insetBounds, limitedToNumberOfLines: numberOfLines)

        return CGRect(
            x: textRect.origin.x - insets.left,
            y: textRect.origin.y - insets.top,
            width: textRect.width + insets.left + insets.right,
            height: textRect.height + insets.top + insets.bottom
        )
    }

    override func drawText(in rect: CGRect) {
        super.drawText(in: rect.inset(by: insets))
    }

    override var intrinsicContentSize: CGSize {
        let contentSize = super.intrinsicContentSize
        return CGSize(
            width: contentSize.width + insets.left + insets.right,
            height: contentSize.height + insets.top + insets.bottom
        )
    }
}

final class WeatherMetricTileView: UIView {
    private enum Layout {
        static let cornerRadius: CGFloat = 20
        static let height: CGFloat = 88
        static let contentInset: CGFloat = 14
        static let titleFontSize: CGFloat = 12
        static let valueFontSize: CGFloat = 21
    }

    private let titleLabel = UILabel()
    private let valueLabel = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)
        configureAppearance()
        configureHierarchy()
        configureConstraints()
    }

    private func configureAppearance() {
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = UIColor(red: 0.95, green: 0.92, blue: 0.86, alpha: 1)
        layer.cornerRadius = Layout.cornerRadius
        layer.cornerCurve = .continuous

        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.font = .systemFont(ofSize: Layout.titleFontSize, weight: .medium)
        titleLabel.textColor = UIColor(red: 0.41, green: 0.38, blue: 0.33, alpha: 1)
        titleLabel.textAlignment = .left

        valueLabel.translatesAutoresizingMaskIntoConstraints = false
        valueLabel.font = .systemFont(ofSize: Layout.valueFontSize, weight: .bold)
        valueLabel.textColor = UIColor(red: 0.13, green: 0.12, blue: 0.11, alpha: 1)
        valueLabel.adjustsFontSizeToFitWidth = true
        valueLabel.minimumScaleFactor = 0.8
    }

    private func configureHierarchy() {
        addSubview(titleLabel)
        addSubview(valueLabel)
    }

    private func configureConstraints() {
        NSLayoutConstraint.activate([
            heightAnchor.constraint(equalToConstant: Layout.height),

            titleLabel.topAnchor.constraint(equalTo: topAnchor, constant: Layout.contentInset),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Layout.contentInset),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Layout.contentInset),

            valueLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Layout.contentInset),
            valueLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Layout.contentInset),
            valueLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -Layout.contentInset)
        ])
    }

    func configure(title: String, value: String) {
        titleLabel.text = title
        valueLabel.text = value
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
