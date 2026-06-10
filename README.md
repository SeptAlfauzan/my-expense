# MyExpense App

This document outlines the technical decisions, code structure, and application flow for the MyExpense app. The primary goal is to demonstrate a well-structured, maintainable, and scalable Flutter application.

## Project Structure: Clean Architecture

I use layered architecture to separate the codebase based on the main usage of the codes. And since the feature is not huge, using this layered architecture is still makesense for now. Core folder will use to organize the essentials like the database helper, router, etc.

```
lib/
├── data/
│   ├── repositories/
│   └── source/
├── domain/
│   ├── dto/
│   ├── repositories/
│   └── usecases/
└── presentation/
    ├── screens/
    ├── viewmodels/
    └── widgets/
└── core
```

### 1. Domain Layer (`lib/domain`)

This is the core of the application. It contains the business logic and is completely independent of any other layer.

- **`dto/expense.dart`**: Defines the `Expense` data transfer object—a plain Dart object representing our core business entity.
- **`repositories/expense_repository.dart`**: An abstract class defining the contract for data operations (e.g., `getExpenses`, `createExpense`). The domain layer doesn't know _how_ these operations are implemented, only that they exist.
- **`usecases/`**: These files contain specific business rules. For example, `get_expense_usecase.dart` orchestrates fetching and filtering expenses by using the `ExpenseRepository`. This isolates a single piece of functionality.

### 2. Data Layer (`lib/data`)

This layer is responsible for implementing the repository contracts defined in the domain layer. It handles all communication with external data sources.

- **`source/local/app_database.dart`**: Manages the **SQFlite** database connection and table creation. This is the concrete implementation of our local data storage.
- **`repositories/expense_repository_impl.dart`**: The concrete implementation of the `ExpenseRepository`. It takes data from the local database, converts it into the `Expense` DTO, and passes it back to the use case.

### 3. Presentation Layer (`lib/presentation`)

This layer is responsible for everything the user sees and interacts with. It depends on the domain layer but knows nothing about the data layer.

- **`screens/`**: Contains the main UI pages of the app, such as `home.dart`, `add_expense.dart`, and `detail_expense.dart`. These widgets are responsible for composing the UI but contain minimal logic.
- **`viewmodels/`**: These are `ChangeNotifier` classes that hold the UI state and business logic for the screens. They interact with the domain layer's use cases to fetch and manipulate data.
- **`widgets/`**: Contains reusable UI components like `expense_tile.dart` and `datepicker.dart`.

---

## Technical Decisions and Key Files

### State Management: Provider with `ChangeNotifier`

- **Decision:** `provider` was chosen for its simplicity, efficiency, and strong integration with Flutter. It allows for fine-grained control over which parts of the UI rebuild.
- **Implementation:**
  - **`home_viewmodel.dart`**: A `ChangeNotifier` that exposes the state of the home screen. It calls `notifyListeners()` to inform listening widgets about data changes.
  - **`home.dart`**:
    - `context.read<HomeViewmodel>()`: Used for one-time actions like calling a function (`_getExpense`).
    - `context.watch<HomeViewmodel>()`: Subscribes the widget to changes in the `HomeViewmodel`, causing it to rebuild when `notifyListeners()` is called.
    - `context.select<HomeViewmodel, bool>`: A performance optimization. It rebuilds a widget only when a specific value (`isSuccess`) changes, preventing unnecessary rebuilds of the entire screen.

### UI State Handling: `UiState` Sealed Class

- **Decision:** Instead of using simple boolean flags like `isLoading` or `hasError`, a sealed class `UiState` (`loading`, `success`, `fail`) was created. This provides a robust, type-safe way to represent the state of the UI.
- **Implementation (`core/ui_state.dart`):**
  - This allows the UI to use a `switch` statement to exhaustively handle all possible states, ensuring that we never forget to handle a loading or error case. This is demonstrated in `presentation/widgets/expense_search_result.dart`.

### Navigation: `go_router`

- **Decision:** `go_router` provides a declarative, URL-based routing solution. It simplifies navigation, handles deep linking, and makes passing parameters between screens straightforward.
- **Implementation (`core/router.dart`):**
  - Routes are defined in a central location, making the navigation flow of the app easy to understand. For example, the route `/detail/:id` clearly shows that the detail screen requires an ID.

### Asynchronous Operations & Performance: Debouncing

- **Decision:** When searching, firing a database query on every keystroke is inefficient. A debounce mechanism was implemented to improve performance.
- **Implementation (`presentation/viewmodels/home_viewmodel.dart`):**
  - The `updateSearch` method uses a `Timer` to wait for 500ms of inactivity before executing the search. This significantly reduces the load on the database and prevents the UI from flickering. The `_debounce?.cancel()` call is crucial to reset the timer on each new keystroke.

---

## Application Flow: Happy and Sad Paths

### Happy Flow: Adding a New Expense

1.  **User Action:** The user taps the floating action button on the `Home` screen.
2.  **Navigation:** `go_router` navigates to the `/add` route, showing `add_expense.dart`.
3.  **Input:** The user fills in the title, desc, amount, and selects a date.
4.  **State Management:** The `ExpenseManagementViewmodel` is called to `createExpense`.
5.  **Domain Logic:** The viewmodel calls the `CreateExpenseUsecase`.
6.  **Data Persistence:** The use case calls the `ExpenseRepository`, which is implemented by `ExpenseRepositoryImpl` to insert the new expense into the **SQFlite** database.
7.  **UI Feedback:** Upon successful insertion, the viewmodel updates its state. The screen pops back to `Home`, which then refreshes its list to show the new expense.

### Sad Flow: Failing to Add an Expense

1.  **User Action:** The user tries to save an expense with an invalid amount (e.g., text instead of a number).
2.  **Input Validation:** The `ExpenseManagementViewmodel`'s `createExpense` method attempts to parse the amount.
3.  **Error Handling:** A `try-catch` block catches the `FormatException`.
4.  **UI Feedback:** The viewmodel updates its state to `Fail`, and a `ScaffoldMessenger` displays an error message (e.g., "Invalid amount") to the user without crashing the app. The user remains on the `add_expense` screen and can correct their input.

### Sad Flow: Database Error

1.  **User Action:** The app attempts to fetch expenses from the database on startup.
2.  **Data Layer:** An unexpected issue occurs in `ExpenseRepositoryImpl` (e.g., the database file is corrupt, or a query fails).
3.  **Error Propagation:** The repository throws an exception.
4.  **Domain & Presentation:** The exception is caught in the `HomeViewmodel`'s `getExpense` method.
5.  **UI Feedback:** The `_expenseState` is set to `Fail('Fail to get Expense data. Error: ...')`. The `ExpenseSearchResult` widget sees this state and displays the error message to the user instead of a list or a loading indicator.

### Happy Flow: Deleting an Expense

1. **User Action:** The user navigates to the `DetailExpense` screen and taps the "Delete" button.
2. **State Management:** The `DetailExpenseViewModel`'s `deleteExpense` method is called.
3. **Domain Logic:** The viewmodel invokes the `DeleteExpenseUsecase`.
4. **Data Persistence:** The use case calls the `ExpenseRepository` to remove the item from the **SQFlite** database.
5. **UI Feedback:** Upon successful deletion, the screen pops back to the `Home` screen, which then refreshes to show the updated list of expenses.

### Sad Flow: Deleting an Expense

1.  **User Action:** The user is on the `DetailExpense` screen and taps the "Delete" button.
2.  **Data Layer:** An unexpected issue occurs in `ExpenseRepositoryImpl` while trying to delete the item (e.g., a database constraint fails or the connection is lost).
3.  **Error Propagation:** The repository throws an exception.
4.  **Domain & Presentation:** The exception is caught within the `DetailExpenseViewModel`'s `deleteExpense` method.
5.  **UI Feedback:** A `ScaffoldMessenger` displays an error message to the user (e.g., "Failed to delete expense"). The user remains on the `DetailExpense` screen, and the app does not crash, allowing them to try again or navigate away.

### Additional

Im adding the search filter based on expense title so user can search their specific expense, also adding the debouncer when searching the expense so when user is not finish typing it wont trigger the search and hit database every time user typing.

And also Im adding the delete expense feature in detail expense screen so user can delete their expense item.
