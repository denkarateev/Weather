import UIKit

final class DailyForecastSectionView: WeatherCardView {
    private enum Layout {
        static let titleFontSize: CGFloat = 22
    }

    private let titleLabel = UILabel()
    private let rowsStack = UIStackView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        configureAppearance()
        configureHierarchy()
    }

    private func configureAppearance() {
        titleLabel.font = .systemFont(ofSize: Layout.titleFontSize, weight: .bold)
        titleLabel.textColor = UIColor(red: 0.12, green: 0.12, blue: 0.11, alpha: 1)
        titleLabel.text = "Прогноз на 3 дня"

        setCardColors(
            backgroundColor: UIColor.white.withAlphaComponent(0.92),
            borderColor: UIColor.white.withAlphaComponent(0.6)
        )

        rowsStack.axis = .vertical
        rowsStack.spacing = 0
    }

    private func configureHierarchy() {
        contentStack.addArrangedSubview(titleLabel)
        contentStack.addArrangedSubview(rowsStack)
    }

    func update(items: [DailyForecastItem]) {
        removeExistingRows()

        items.enumerated().forEach { index, item in
            let rowView = DailyForecastRowView()
            rowView.configure(with: item, showsSeparator: index < items.count - 1)
            rowsStack.addArrangedSubview(rowView)
        }

        isHidden = items.isEmpty
    }

    private func removeExistingRows() {
        rowsStack.arrangedSubviews.forEach { view in
            rowsStack.removeArrangedSubview(view)
            view.removeFromSuperview()
        }
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

private final class DailyForecastRowView: UIView {
    private enum Layout {
        static let minimumHeight: CGFloat = 68
        static let dayWidth: CGFloat = 88
        static let iconSize: CGFloat = 24
        static let verticalInset: CGFloat = 12
        static let dayToIconSpacing: CGFloat = 8
        static let iconToDescriptionSpacing: CGFloat = 10
        static let descriptionToTrailingSpacing: CGFloat = 12
        static let trailingStackSpacing: CGFloat = 4
        static let separatorHeight: CGFloat = 1
    }

    private let dayLabel = UILabel()
    private let iconView = UIImageView()
    private let conditionLabel = UILabel()
    private let temperatureLabel = UILabel()
    private let precipitationLabel = UILabel()
    private let separatorView = UIView()
    private let descriptionStack = UIStackView()
    private let trailingStack = UIStackView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        translatesAutoresizingMaskIntoConstraints = false
        configureAppearance()
        configureStacks()
        configureHierarchy()
        configureConstraints()
    }

    private func configureAppearance() {
        dayLabel.translatesAutoresizingMaskIntoConstraints = false
        dayLabel.font = .systemFont(ofSize: 17, weight: .semibold)
        dayLabel.textColor = UIColor(red: 0.12, green: 0.12, blue: 0.11, alpha: 1)
        dayLabel.setContentCompressionResistancePriority(.required, for: .horizontal)

        iconView.translatesAutoresizingMaskIntoConstraints = false
        iconView.tintColor = UIColor(red: 0.98, green: 0.64, blue: 0.10, alpha: 1)
        iconView.contentMode = .scaleAspectFit

        conditionLabel.translatesAutoresizingMaskIntoConstraints = false
        conditionLabel.font = .systemFont(ofSize: 15, weight: .medium)
        conditionLabel.textColor = UIColor(red: 0.39, green: 0.36, blue: 0.32, alpha: 1)
        conditionLabel.numberOfLines = 2

        temperatureLabel.translatesAutoresizingMaskIntoConstraints = false
        temperatureLabel.font = .systemFont(ofSize: 16, weight: .semibold)
        temperatureLabel.textColor = UIColor(red: 0.12, green: 0.12, blue: 0.11, alpha: 1)
        temperatureLabel.textAlignment = .right
        temperatureLabel.setContentCompressionResistancePriority(.required, for: .horizontal)

        precipitationLabel.translatesAutoresizingMaskIntoConstraints = false
        precipitationLabel.font = .systemFont(ofSize: 13, weight: .medium)
        precipitationLabel.textColor = UIColor(red: 0.67, green: 0.47, blue: 0.09, alpha: 1)
        precipitationLabel.textAlignment = .right
        precipitationLabel.setContentCompressionResistancePriority(.required, for: .horizontal)

        separatorView.translatesAutoresizingMaskIntoConstraints = false
        separatorView.backgroundColor = UIColor(red: 0.93, green: 0.90, blue: 0.85, alpha: 1)
    }

    private func configureStacks() {
        descriptionStack.translatesAutoresizingMaskIntoConstraints = false
        descriptionStack.addArrangedSubview(conditionLabel)

        trailingStack.translatesAutoresizingMaskIntoConstraints = false
        trailingStack.axis = .vertical
        trailingStack.alignment = .trailing
        trailingStack.spacing = Layout.trailingStackSpacing
        trailingStack.addArrangedSubview(temperatureLabel)
        trailingStack.addArrangedSubview(precipitationLabel)
    }

    private func configureHierarchy() {
        addSubview(dayLabel)
        addSubview(iconView)
        addSubview(descriptionStack)
        addSubview(trailingStack)
        addSubview(separatorView)
    }

    private func configureConstraints() {
        NSLayoutConstraint.activate([
            heightAnchor.constraint(greaterThanOrEqualToConstant: Layout.minimumHeight),

            dayLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            dayLabel.centerYAnchor.constraint(equalTo: centerYAnchor),
            dayLabel.widthAnchor.constraint(equalToConstant: Layout.dayWidth),

            iconView.leadingAnchor.constraint(equalTo: dayLabel.trailingAnchor, constant: Layout.dayToIconSpacing),
            iconView.centerYAnchor.constraint(equalTo: centerYAnchor),
            iconView.widthAnchor.constraint(equalToConstant: Layout.iconSize),
            iconView.heightAnchor.constraint(equalToConstant: Layout.iconSize),

            descriptionStack.leadingAnchor.constraint(equalTo: iconView.trailingAnchor, constant: Layout.iconToDescriptionSpacing),
            descriptionStack.centerYAnchor.constraint(equalTo: centerYAnchor),
            descriptionStack.trailingAnchor.constraint(lessThanOrEqualTo: trailingStack.leadingAnchor, constant: -Layout.descriptionToTrailingSpacing),

            trailingStack.topAnchor.constraint(equalTo: topAnchor, constant: Layout.verticalInset),
            trailingStack.trailingAnchor.constraint(equalTo: trailingAnchor),
            trailingStack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -Layout.verticalInset),

            separatorView.heightAnchor.constraint(equalToConstant: Layout.separatorHeight),
            separatorView.leadingAnchor.constraint(equalTo: leadingAnchor),
            separatorView.trailingAnchor.constraint(equalTo: trailingAnchor),
            separatorView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }

    func configure(with item: DailyForecastItem, showsSeparator: Bool) {
        dayLabel.text = item.dayText
        iconView.image = UIImage(systemName: item.symbolName)
        conditionLabel.text = item.conditionText
        temperatureLabel.text = item.lowHighText
        precipitationLabel.text = item.precipitationText?.uppercased()
        precipitationLabel.isHidden = item.precipitationText == nil
        separatorView.isHidden = !showsSeparator
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
