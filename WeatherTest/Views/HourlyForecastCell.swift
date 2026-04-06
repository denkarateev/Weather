import UIKit

final class HourlyForecastCell: UICollectionViewCell {
    private enum Layout {
        static let cornerRadius: CGFloat = 22
        static let accentDotSize: CGFloat = 8
        static let accentDotTopInset: CGFloat = 10
        static let horizontalInset: CGFloat = 8
        static let verticalSpacing: CGFloat = 10
        static let iconSize: CGFloat = 26
        static let bottomInset: CGFloat = 14
        static let timeFontSize: CGFloat = 14
        static let temperatureFontSize: CGFloat = 20
    }

    static let reuseIdentifier = "HourlyForecastCell"

    private let timeLabel = UILabel()
    private let iconView = UIImageView()
    private let temperatureLabel = UILabel()
    private let accentDot = UIView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        configureAppearance()
        configureHierarchy()
        configureConstraints()
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        accentDot.isHidden = true
        contentView.backgroundColor = .white
    }

    private func configureAppearance() {
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = Layout.cornerRadius
        contentView.layer.cornerCurve = .continuous
        contentView.layer.borderWidth = 1
        contentView.layer.borderColor = UIColor(red: 0.91, green: 0.88, blue: 0.82, alpha: 1).cgColor

        timeLabel.translatesAutoresizingMaskIntoConstraints = false
        timeLabel.font = .systemFont(ofSize: Layout.timeFontSize, weight: .medium)
        timeLabel.textColor = UIColor(red: 0.33, green: 0.31, blue: 0.28, alpha: 1)
        timeLabel.textAlignment = .center

        iconView.translatesAutoresizingMaskIntoConstraints = false
        iconView.tintColor = UIColor(red: 0.98, green: 0.64, blue: 0.10, alpha: 1)
        iconView.contentMode = .scaleAspectFit

        temperatureLabel.translatesAutoresizingMaskIntoConstraints = false
        temperatureLabel.font = .systemFont(ofSize: Layout.temperatureFontSize, weight: .semibold)
        temperatureLabel.textColor = UIColor(red: 0.12, green: 0.12, blue: 0.11, alpha: 1)
        temperatureLabel.textAlignment = .center

        accentDot.translatesAutoresizingMaskIntoConstraints = false
        accentDot.backgroundColor = UIColor(red: 0.98, green: 0.64, blue: 0.10, alpha: 1)
        accentDot.layer.cornerRadius = 4
        accentDot.isHidden = true
    }

    private func configureHierarchy() {
        contentView.addSubview(accentDot)
        contentView.addSubview(timeLabel)
        contentView.addSubview(iconView)
        contentView.addSubview(temperatureLabel)
    }

    private func configureConstraints() {
        NSLayoutConstraint.activate([
            accentDot.topAnchor.constraint(equalTo: contentView.topAnchor, constant: Layout.accentDotTopInset),
            accentDot.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            accentDot.widthAnchor.constraint(equalToConstant: Layout.accentDotSize),
            accentDot.heightAnchor.constraint(equalToConstant: Layout.accentDotSize),

            timeLabel.topAnchor.constraint(equalTo: accentDot.bottomAnchor, constant: Layout.verticalSpacing),
            timeLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: Layout.horizontalInset),
            timeLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -Layout.horizontalInset),

            iconView.topAnchor.constraint(equalTo: timeLabel.bottomAnchor, constant: Layout.verticalSpacing),
            iconView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            iconView.widthAnchor.constraint(equalToConstant: Layout.iconSize),
            iconView.heightAnchor.constraint(equalToConstant: Layout.iconSize),

            temperatureLabel.topAnchor.constraint(equalTo: iconView.bottomAnchor, constant: Layout.verticalSpacing),
            temperatureLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: Layout.horizontalInset),
            temperatureLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -Layout.horizontalInset),
            temperatureLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -Layout.bottomInset)
        ])
    }

    func configure(with item: HourlyForecastItem, isPrimary: Bool) {
        timeLabel.text = item.timeText
        iconView.image = UIImage(systemName: item.symbolName)
        temperatureLabel.text = item.temperatureText
        accentDot.isHidden = !isPrimary
        contentView.backgroundColor = isPrimary
            ? UIColor(red: 1.0, green: 0.93, blue: 0.72, alpha: 1)
            : .white
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
