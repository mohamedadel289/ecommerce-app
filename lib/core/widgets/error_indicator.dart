import 'package:material_ui/material_ui.dart';

class ErrorIndicator extends StatelessWidget {
  final String message;

  const ErrorIndicator([this.message = 'Something went wrong!']);

  @override
  Widget build(BuildContext context) {
    return Center(child: Text(message));
  }
}
