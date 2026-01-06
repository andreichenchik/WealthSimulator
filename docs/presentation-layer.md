# Presentation Layer (MVVM)

- **Views**: Simple SwiftUI views focused solely on UI layout and rendering
  - No business logic in views
  - Observe ViewModel state and render UI
  - Handle user interactions by calling ViewModel methods
  - Include SwiftUI previews for all views

- **ViewModels**: Use `@Observable` macro (not ObservableObject)
  - One ViewModel per feature/screen
  - Handle presentation logic and state management
  - Coordinate with domain layer (models, calculators, services)
  - Expose only what views need via simple properties and methods
  - Use async/await for asynchronous operations
