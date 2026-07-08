import 'package:flutter/widgets.dart';

import 'src/app.dart';

/// Entry point for the pachper_portfolio app.
///
/// Kept intentionally thin: every piece of wiring lives in [PortfolioApp]
/// (see `src/app.dart`), so this file never has to change as the app grows.
void main() => runApp(const PortfolioApp());
