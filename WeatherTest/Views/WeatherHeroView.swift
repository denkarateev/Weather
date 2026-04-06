import UIKit

final class WeatherHeroView: WeatherCardView {
    private enum Layout {
        static let eyebrowFontSize: CGFloat = 13
        static let locationTitleFontSize: CGFloat = 31
        static let subtitleFontSize: CGFloat = 15
        static let updatedFontSize: CGFloat = 12
        static let locationStackSpacing: CGFloat = 4
        static let topRowSpacing: CGFloat = 12
        static let summaryRowSpacing: CGFloat = 16
        static let summaryTextSpacing: CGFloat = 6
        static let temperatureFontSize: CGFloat = 72
        static let conditionFontSize: CGFloat = 21
        static let highLowFontSize: CGFloat = 16
        static let badgeSize: CGFloat = 64
        static let badgeCornerRadius: CGFloat = 32
        static let iconSize: CGFloat = 40
        static let symbolPointSize: CGFloat = 36
        static let metricRowSpacing: CGFloat = 12
    }

    private let heroEyebrowLabel = UILabel()
    private let heroTopRow = UIStackView()
    private let locationStack = UIStackView()
    private let summaryRow = UIStackView()
    private let summaryTextStack = UIStackView()
    private let locationLabel = UILabel()
    private let subtitleLabel = UILabel()
    private let weatherIconBadgeView = UIView()
    private let weatherIconView = UIImageView()
    private let temperatureLabel = UILabel()
    private let conditionLabel = UILabel()
    private let highLowLabel = UILabel()
    private let updatedLabel = InsetLabel()

    private lazy var metricViews = [
        WeatherMetricTileView(),
        WeatherMetricTileView(),
        WeatherMetricTileView(),
        WeatherMetricTileView()
    ]

    override init(frame: CGRect) {
        super.init(frame: frame)
        configureAppearance()
        configureStacks()
        configureHierarchy()
        configureConstraints()
        apply(appearance: .appearance(for: .clearDay))
    }

    func configure(with snapshot: WeatherSnapshot) {
        locationLabel.text = snapshot.locationName
        subtitleLabel.text = snapshot.locationSubtitle
        subtitleLabel.isHidden = snapshot.locationSubtitle.isEmpty
        weatherIconView.image = UIImage(systemName: snapshot.currentSymbolName)
        temperatureLabel.text = snapshot.currentTemperature
        conditionLabel.text = snapshot.currentCondition
        highLowLabel.text = snapshot.currentHighLow
        updatedLabel.text = snapshot.lastUpdatedText

        for (metricView, item) in zip(metricViews, snapshot.detailItems) {
            metricView.configure(title: item.title, value: item.value)
        }
    }

    func apply(appearance: WeatherThemeAppearance) {
        weatherIconBadgeView.backgroundColor = appearance.heroAccent
        weatherIconView.tintColor = appearance.heroIconTint
        updatedLabel.backgroundColor = appearance.pillBackground
        updatedLabel.textColor = appearance.pillText
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func configureAppearance() {
        setCardColors(
            backgroundColor: UIColor.white.withAlphaComponent(0.88),
            borderColor: UIColor.white.withAlphaComponent(0.78)
        )

        heroEyebrowLabel.font = .systemFont(ofSize: Layout.eyebrowFontSize, weight: .semibold)
        heroEyebrowLabel.textColor = UIColor(red: 0.56, green: 0.51, blue: 0.44, alpha: 1)
        heroEyebrowLabel.text = "СЕЙЧАС"

        locationLabel.font = .systemFont(ofSize: Layout.locationTitleFontSize, weight: .bold)
        locationLabel.textColor = UIColor(red: 0.12, green: 0.12, blue: 0.11, alpha: 1)
        locationLabel.textAlignment = .left

        subtitleLabel.font = .systemFont(ofSize: Layout.subtitleFontSize, weight: .medium)
        subtitleLabel.textColor = UIColor(red: 0.40, green: 0.37, blue: 0.33, alpha: 1)
        subtitleLabel.textAlignment = .left

        updatedLabel.font = .systemFont(ofSize: Layout.updatedFontSize, weight: .semibold)
        updatedLabel.layer.cornerRadius = 14
        updatedLabel.layer.cornerCurve = .continuous
        updatedLabel.clipsToBounds = true
        updatedLabel.insets = .init(top: 8, left: 12, bottom: 8, right: 12)

        weatherIconBadgeView.translatesAutoresizingMaskIntoConstraints = false
        weatherIconBadgeView.layer.cornerRadius = Layout.badgeCornerRadius
        weatherIconBadgeView.layer.cornerCurve = .continuous

        weatherIconView.translatesAutoresizingMaskIntoConstraints = false
        weatherIconView.preferredSymbolConfiguration = UIImage.SymbolConfiguration(
            pointSize: Layout.symbolPointSize,
            weight: .medium
        )

        temperatureLabel.font = .systemFont(ofSize: Layout.temperatureFontSize, weight: .bold)
        temperatureLabel.textColor = UIColor(red: 0.10, green: 0.10, blue: 0.09, alpha: 1)
        temperatureLabel.textAlignment = .left

        conditionLabel.font = .systemFont(ofSize: Layout.conditionFontSize, weight: .semibold)
        conditionLabel.textColor = UIColor(red: 0.17, green: 0.16, blue: 0.15, alpha: 1)
        conditionLabel.textAlignment = .left

        highLowLabel.font = .systemFont(ofSize: Layout.highLowFontSize, weight: .medium)
        highLowLabel.textColor = UIColor(red: 0.45, green: 0.40, blue: 0.34, alpha: 1)
        highLowLabel.textAlignment = .left
    }

    private func configureStacks() {
        locationStack.axis = .vertical
        locationStack.spacing = Layout.locationStackSpacing

        heroTopRow.axis = .horizontal
        heroTopRow.alignment = .top
        heroTopRow.spacing = Layout.topRowSpacing

        summaryRow.axis = .horizontal
        summaryRow.alignment = .center
        summaryRow.spacing = Layout.summaryRowSpacing

        summaryTextStack.axis = .vertical
        summaryTextStack.alignment = .leading
        summaryTextStack.spacing = Layout.summaryTextSpacing
    }

    private func configureHierarchy() {
        locationStack.addArrangedSubview(heroEyebrowLabel)
        locationStack.addArrangedSubview(locationLabel)
        locationStack.addArrangedSubview(subtitleLabel)

        heroTopRow.addArrangedSubview(locationStack)
        heroTopRow.addArrangedSubview(makeFlexibleSpacer())
        heroTopRow.addArrangedSubview(updatedLabel)

        summaryTextStack.addArrangedSubview(temperatureLabel)
        summaryTextStack.addArrangedSubview(conditionLabel)
        summaryTextStack.addArrangedSubview(highLowLabel)

        weatherIconBadgeView.addSubview(weatherIconView)

        summaryRow.addArrangedSubview(summaryTextStack)
        summaryRow.addArrangedSubview(makeFlexibleSpacer())
        summaryRow.addArrangedSubview(weatherIconBadgeView)

        contentStack.addArrangedSubview(heroTopRow)
        contentStack.addArrangedSubview(summaryRow)
        contentStack.addArrangedSubview(makeMetricRow(with: [metricViews[0], metricViews[1]]))
        contentStack.addArrangedSubview(makeMetricRow(with: [metricViews[2], metricViews[3]]))
    }

    private func configureConstraints() {
        NSLayoutConstraint.activate([
            weatherIconBadgeView.widthAnchor.constraint(equalToConstant: Layout.badgeSize),
            weatherIconBadgeView.heightAnchor.constraint(equalToConstant: Layout.badgeSize),
            weatherIconView.centerXAnchor.constraint(equalTo: weatherIconBadgeView.centerXAnchor),
            weatherIconView.centerYAnchor.constraint(equalTo: weatherIconBadgeView.centerYAnchor),
            weatherIconView.widthAnchor.constraint(equalToConstant: Layout.iconSize),
            weatherIconView.heightAnchor.constraint(equalToConstant: Layout.iconSize)
        ])
    }

    private func makeMetricRow(with views: [UIView]) -> UIStackView {
        let row = UIStackView(arrangedSubviews: views)
        row.axis = .horizontal
        row.spacing = Layout.metricRowSpacing
        row.distribution = .fillEqually
        return row
    }

    private func makeFlexibleSpacer() -> UIView {
        UIView()
    }
}
