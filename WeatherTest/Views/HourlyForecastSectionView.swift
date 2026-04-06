import UIKit

final class HourlyForecastSectionView: WeatherCardView {
    private enum Layout {
        static let interItemSpacing: CGFloat = 12
        static let titleFontSize: CGFloat = 22
        static let collectionHeight: CGFloat = 136
        static let itemSize = CGSize(width: 86, height: 126)
    }

    private let titleLabel = UILabel()
    private let collectionView: UICollectionView
    private var items: [HourlyForecastItem] = []

    override init(frame: CGRect) {
        collectionView = UICollectionView(frame: .zero, collectionViewLayout: Self.makeCollectionViewLayout())
        super.init(frame: frame)
        configureAppearance()
        configureCollectionView()
        configureHierarchy()
        configureConstraints()
    }

    private func configureAppearance() {
        titleLabel.font = .systemFont(ofSize: Layout.titleFontSize, weight: .bold)
        titleLabel.textColor = UIColor(red: 0.12, green: 0.12, blue: 0.11, alpha: 1)
        titleLabel.text = "Почасовой прогноз"

        setCardColors(
            backgroundColor: UIColor.white.withAlphaComponent(0.92),
            borderColor: UIColor.white.withAlphaComponent(0.6)
        )
    }

    private func configureCollectionView() {
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.backgroundColor = .clear
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(HourlyForecastCell.self, forCellWithReuseIdentifier: HourlyForecastCell.reuseIdentifier)
    }

    private func configureHierarchy() {
        contentStack.addArrangedSubview(titleLabel)
        contentStack.addArrangedSubview(collectionView)
    }

    private func configureConstraints() {
        NSLayoutConstraint.activate([
            collectionView.heightAnchor.constraint(equalToConstant: Layout.collectionHeight)
        ])
    }

    func update(items: [HourlyForecastItem]) {
        self.items = items
        isHidden = items.isEmpty
        collectionView.reloadData()
    }

    private static func makeCollectionViewLayout() -> UICollectionViewFlowLayout {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = Layout.interItemSpacing
        layout.sectionInset = .zero
        return layout
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension HourlyForecastSectionView: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        items.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: HourlyForecastCell.reuseIdentifier,
            for: indexPath
        ) as? HourlyForecastCell else {
            return UICollectionViewCell()
        }

        cell.configure(with: items[indexPath.item], isPrimary: indexPath.item == 0)
        return cell
    }
}

extension HourlyForecastSectionView: UICollectionViewDelegateFlowLayout {
    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {
        Layout.itemSize
    }
}
