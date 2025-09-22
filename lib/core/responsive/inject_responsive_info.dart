
import 'package:untitled/core/responsive/device_screen_info.dart';

extension Responsive on num
{
  get h=>DeviceScreenInfo.heightPerThousnd()*this;
  get w=>DeviceScreenInfo.WeightPerThousnd()*this;
}