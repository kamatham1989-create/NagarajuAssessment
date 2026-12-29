NagarajuAssessment — Retail Banking iOS App
=============================================
A simplified retail banking iOS application built in SwiftUI following MVVM + Protocol-Oriented Clean Architecture. It includes a launch/splash experience, login with input validation, bottom tab navigation, live public API integration (JSONPlaceholder), locally mocked account/payment/card data, unit tests, and UI tests.

Features Implemented
----------------------
Launch / Splash Screen: Displays the branding (Welcome to Apple Bank) and transitions smoothly to the Login screen without unnecessary work.

Login Screen: Custom Username and Password fields with visibility toggle, inline validation errors ("Username is required", "Password is required"), and mock authentication navigating into the authenticated dashboard.

Home — Account Summary: Fetches the customer profile from GET https://jsonplaceholder.typicode.com/users (Leanne Graham, @Bret, Sincere@april.biz), displays a loading overlay, handles errors via toast, and lists locally mocked banking accounts with masked numbers (****1234) and GBP balances.

Bottom Tab Navigation: Shown only after login with an active tab indicator across four tabs:

* Home: Account summary & customer greeting.

* Payments: Recent and scheduled payments list with color-coded statuses (completed, scheduled, pending).

* Cards: Filtered view of Credit Card and Debit Card accounts.

* Profile: Customer initials avatar, contact information, address, and company details.

Bonus Features Included
-------------------------
* Account Details: Tap any account card to navigate to a detailed view showing Account Holder, Account ID, Account Type, full Account Number, and Available Balance (with swipe-back support).

* Logout & Session Management: Top-right logout button triggers a confirmation alert (Cancel / Logout), clears persisted session state, and returns to Login.

* Pull to Refresh: Reloads customer/payment data via .refreshable.

* Accessibility & UI Testing: accessibilityIdentifier support on login controls and an XCUITest suite using launch arguments (-resetSession) to guarantee deterministic test starts.

Architecture
-------------
** The project uses MVVM with Clean/Protocol-Oriented boundaries:

Views (SwiftUI): LoginView, HomeTabView, AccountDetailsView, PaymentsTabView, CardsTabView, ProfileTabView, and reusable components (CustomInputField, TopHeaderView).

* ViewModels: BaseViewModel manages shared loading/toast states; feature ViewModels (LoginViewModel, HomeTabViewModel, PaymentsTabViewModel) handle validation, async networking, and UI state via @Published / @State.

* Models: Codable domain models (UserModel, BankAccount, PaymentItem) with explicit CodingKeys for JSON mapping.

* Networking: Protocol-oriented APIServiceProtocol with APIManager (URLSession + async/await) for production and MockNetworkService for unit testing.

* State & Persistence: AppRootManager controls root navigation (.login vs .homeTab), AppManager holds in-memory session data, and UserStorage persists the Codable user profile in UserDefaults.

Libraries & Technologies
--------------------------
* Zero third-party dependencies — built entirely with native Apple frameworks:

* Swift & SwiftUI for declarative UI and NavigationStack / TabView routing.

* Foundation / URLSession with async/await for networking and JSONDecoder for parsing.

* Combine for ObservableObject / @Published state updates.

* XCTest & XCUITest for unit and UI testing.

