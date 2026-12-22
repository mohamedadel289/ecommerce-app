import 'package:ecommerce/core/resources/color_manager.dart';
import 'package:material_ui/material_ui.dart';

class Loading_Indicator extends StatelessWidget {
  const Loading_Indicator();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(color: ColorManager.primary),
    );
  }
}
