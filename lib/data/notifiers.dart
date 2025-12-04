//ValueNotifier:hold the data
//ValueListenableBuilder:listen to the data (dont need the set state)

import 'package:flutter/cupertino.dart';

ValueNotifier<int> selectedPageNotifier = ValueNotifier(0);
ValueNotifier<bool>mode = ValueNotifier(false);