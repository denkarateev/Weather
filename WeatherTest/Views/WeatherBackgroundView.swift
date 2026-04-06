import UIKit

final class WeatherBackgroundView: UIView {
    private enum Layout {
        static let topGlowSize = CGSize(width: 260, height: 260)
        static let topGlowTopInset: CGFloat = -70
        static let topGlowTrailingInset: CGFloat = 90
        static let lowerGlowSize = CGSize(width: 220, height: 220)
        static let lowerGlowTopInset: CGFloat = 180
        static let lowerGlowLeadingInset: CGFloat = -120
        static let glowCornerRadius: CGFloat = 110
        static let glowBlurRadius: CGFloat = 60
    }

    private let gradientLayer = CAGradientLayer()
    private let topGlowView = UIView()
    private let lowerGlowView = UIView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        configureAppearance()
        configureHierarchy()
        configureConstraints()
        apply(appearance: .appearance(for: .clearDay), animated: false)
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        gradientLayer.frame = bounds
    }

    func apply(appearance: WeatherThemeAppearance, animated: Bool) {
        if animated {
            let animation = CABasicAnimation(keyPath: "colors")
            animation.duration = 0.35
            animation.fromValue = gradientLayer.colors
            animation.toValue = appearance.backgroundColors.map(\.cgColor)
            gradientLayer.add(animation, forKey: "colors")
        }

        gradientLayer.colors = appearance.backgroundColors.map(\.cgColor)
        topGlowView.backgroundColor = appearance.topGlow
        lowerGlowView.backgroundColor = appearance.lowerGlow
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func configureAppearance() {
        backgroundColor = UIColor(red: 0.98, green: 0.96, blue: 0.92, alpha: 1)
        gradientLayer.startPoint = CGPoint(x: 0.5, y: 0.0)
        gradientLayer.endPoint = CGPoint(x: 0.5, y: 1.0)
        layer.insertSublayer(gradientLayer, at: 0)

        configureGlow(topGlowView)
        configureGlow(lowerGlowView)
    }

    private func configureHierarchy() {
        addSubview(topGlowView)
        addSubview(lowerGlowView)
    }

    private func configureConstraints() {
        topGlowView.translatesAutoresizingMaskIntoConstraints = false
        lowerGlowView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            topGlowView.widthAnchor.constraint(equalToConstant: Layout.topGlowSize.width),
            topGlowView.heightAnchor.constraint(equalToConstant: Layout.topGlowSize.height),
            topGlowView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: Layout.topGlowTopInset),
            topGlowView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: Layout.topGlowTrailingInset),

            lowerGlowView.widthAnchor.constraint(equalToConstant: Layout.lowerGlowSize.width),
            lowerGlowView.heightAnchor.constraint(equalToConstant: Layout.lowerGlowSize.height),
            lowerGlowView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: Layout.lowerGlowTopInset),
            lowerGlowView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Layout.lowerGlowLeadingInset)
        ])
    }

    private func configureGlow(_ glowView: UIView) {
        glowView.layer.cornerRadius = Layout.glowCornerRadius
        glowView.layer.cornerCurve = .continuous
        glowView.layer.blurRadius = Layout.glowBlurRadius
    }
}
