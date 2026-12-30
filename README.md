# Finora

A personal finance iOS app built with SwiftUI.

Finora helps you track income, expenses, categories, and accounts on device. Data is stored locally as JSON in the app Documents folder.

## Features

- Dashboard with balance, income, and expense totals
- Add, edit, and delete transactions
- Categories and accounts, with links on each transaction
- Local persistence (no server yet)

## Architecture

Hybrid Clean Architecture with MVI:

- **Presentation:** State, Intent, Store, View
- **Domain:** models, repository protocols, use cases
- **Data:** file-based repositories

Shared design tokens live in the `FinoraCore` Swift package (color, spacing, font).

## Tests

Unit tests live in `FinoraTests`. They use an in-memory mock repository so they do not touch JSON files.

In Xcode: **Product → Test** (Command + U).

## Requirements

- Xcode 16 or later
- iOS Simulator (iPhone)

Open `Finora.xcodeproj` and run the **Finora** scheme.
