import UIKit

final class WeatherViewController: UIViewController {
    private enum Layout {
        static let contentSpacing: CGFloat = 18
        static let contentInsets = NSDirectionalEdgeInsets(top: 24, leading: 16, bottom: 28, trailing: 16)
        static let loadingStackSpacing: CGFloat = 14
        static let loadingFontSize: CGFloat = 17
        static let errorHorizontalInset: CGFloat = 24
        static let errorMaxWidth: CGFloat = 340
    }

    private let viewModel: WeatherViewModel
    private let backgroundView = WeatherBackgroundView()
    private let scrollView = UIScrollView()
    private let contentStack = UIStackView()
    private let heroView = WeatherHeroView()
    private let hourlySection = HourlyForecastSectionView()
    private let dailySection = DailyForecastSectionView()
    private let loadingStack = UIStackView()
    private let loadingIndicator = UIActivityIndicatorView(style: .large)
    private let loadingLabel = UILabel()
    private let errorView = ErrorStateView()

    private var hasContent = false

    init(viewModel: WeatherViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        bindViewModel()
        viewModel.loadWeather()
    }

    override var preferredStatusBarStyle: UIStatusBarStyle {
        .darkContent
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupView() {
        configureHierarchy()
        configureScrollView()
        configureContentSections()
        configureLoadingState()
        configureErrorState()
        configureConstraints()
    }

    private func configureHierarchy() {
        view.addSubview(backgroundView)
        view.addSubview(scrollView)
        scrollView.addSubview(contentStack)
        view.addSubview(loadingStack)
        view.addSubview(errorView)
    }

    private func configureScrollView() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.alwaysBounceVertical = true
        scrollView.showsVerticalScrollIndicator = false
        scrollView.contentInsetAdjustmentBehavior = .never

        contentStack.translatesAutoresizingMaskIntoConstraints = false
        contentStack.axis = .vertical
        contentStack.spacing = Layout.contentSpacing
        contentStack.isLayoutMarginsRelativeArrangement = true
        contentStack.directionalLayoutMargins = Layout.contentInsets
    }

    private func configureContentSections() {
        contentStack.addArrangedSubview(heroView)
        contentStack.addArrangedSubview(hourlySection)
        contentStack.addArrangedSubview(dailySection)
    }

    private func configureLoadingState() {
        loadingStack.translatesAutoresizingMaskIntoConstraints = false
        loadingStack.axis = .vertical
        loadingStack.alignment = .center
        loadingStack.spacing = Layout.loadingStackSpacing

        loadingIndicator.color = .white
        loadingIndicator.startAnimating()

        loadingLabel.font = .systemFont(ofSize: Layout.loadingFontSize, weight: .medium)
        loadingLabel.textColor = UIColor(red: 0.36, green: 0.34, blue: 0.31, alpha: 1)
        loadingLabel.text = "Загружаю прогноз…"

        loadingStack.addArrangedSubview(loadingIndicator)
        loadingStack.addArrangedSubview(loadingLabel)
    }

    private func configureErrorState() {
        errorView.isHidden = true
        errorView.onRetry = { [weak self] in
            self?.viewModel.loadWeather()
        }
    }

    private func configureConstraints() {
        backgroundView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            backgroundView.topAnchor.constraint(equalTo: view.topAnchor),
            backgroundView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backgroundView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backgroundView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            contentStack.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentStack.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentStack.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentStack.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contentStack.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor),

            loadingStack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loadingStack.centerYAnchor.constraint(equalTo: view.centerYAnchor),

            errorView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            errorView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            errorView.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: Layout.errorHorizontalInset),
            errorView.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -Layout.errorHorizontalInset),
            errorView.widthAnchor.constraint(lessThanOrEqualToConstant: Layout.errorMaxWidth)
        ])
    }

    private func bindViewModel() {
        viewModel.onStateChange = { [weak self] state in
            self?.apply(state: state)
        }
    }

    private func apply(state: WeatherViewState) {
        switch state {
        case .idle:
            break
        case .loading:
            showLoadingState()
        case let .content(snapshot):
            showContentState(with: snapshot)
        case let .error(message):
            showErrorState(message: message)
        }
    }

    private func showLoadingState() {
        loadingStack.isHidden = false
        errorView.isHidden = true
        scrollView.isHidden = hasContent == false
    }

    private func showContentState(with snapshot: WeatherSnapshot) {
        hasContent = true
        scrollView.isHidden = false
        loadingStack.isHidden = true
        errorView.isHidden = true
        updateContent(with: snapshot)
    }

    private func showErrorState(message: String) {
        loadingStack.isHidden = true
        scrollView.isHidden = true
        errorView.configure(message: message)
        errorView.isHidden = false
    }

    private func updateContent(with snapshot: WeatherSnapshot) {
        let appearance = WeatherThemeAppearance.appearance(for: snapshot.theme)

        heroView.configure(with: snapshot)
        heroView.apply(appearance: appearance)
        backgroundView.apply(appearance: appearance, animated: true)
        hourlySection.update(items: snapshot.hourlyItems)
        dailySection.update(items: snapshot.dailyItems)
    }
}
