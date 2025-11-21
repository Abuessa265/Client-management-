import 'package:provider/provider.dart';
import 'package:thibaudbdx_flutter/provider/allow_contact_provider.dart';
import 'package:thibaudbdx_flutter/provider/auth_provider.dart';
import 'package:thibaudbdx_flutter/provider/create_task_provider.dart';
import 'package:thibaudbdx_flutter/provider/meeting_details_provider.dart';
import 'package:thibaudbdx_flutter/provider/tag_provider.dart';
import 'package:thibaudbdx_flutter/provider/tasting_details_provider.dart';
import 'package:thibaudbdx_flutter/provider/voice_details_provider.dart';

import '../provider/address.dart';
import '../provider/email.dart';
import '../provider/provides.dart';

var providers = [
  //New
  ChangeNotifierProvider<AuthProvider>(create: ((context) => AuthProvider())),
  // Old
  ChangeNotifierProvider<EmailProvider>(create: ((context) => EmailProvider())),

  ChangeNotifierProvider<MeetingDetailsProvider>(
      create: ((context) => MeetingDetailsProvider())),

  ChangeNotifierProvider<CreateTaskProvider>(
      create: ((context) => CreateTaskProvider())),

  ChangeNotifierProvider<VoiceDetailsProvider>(
      create: ((context) => VoiceDetailsProvider())),

  ChangeNotifierProvider<TastingDetailsProvider>(
      create: ((context) => TastingDetailsProvider())),

  ChangeNotifierProvider<TagDetailsProvider>(
      create: ((context) => TagDetailsProvider())),

  ChangeNotifierProvider<AllowContactProvider>(
    create: ((context) => AllowContactProvider()),
  ),

  ChangeNotifierProvider<AddressProvider>(
    create: ((context) => AddressProvider()),
  ),
  ChangeNotifierProvider<ItemOptionIndex>(
    create: ((context) => ItemOptionIndex()),
  ),
  // ChangeNotifierProvider<DateTimeProvider>(
  //   create: ((context) => DateTimeProvider()),
  // ),
  ChangeNotifierProvider<VoucherProvider>(
    create: ((context) => VoucherProvider()),
  ),
  ChangeNotifierProvider<PlcaeMarkAddress>(
    create: ((context) => PlcaeMarkAddress()),
  ),
  ChangeNotifierProvider<GenericBool>(create: ((context) => GenericBool())),
  ChangeNotifierProvider<SelectedSubCat>(
    create: ((context) => SelectedSubCat()),
  ),
  ChangeNotifierProvider<GenericProvider>(
    create: ((context) => GenericProvider()),
  ),
  ChangeNotifierProvider<CartCounter>(create: ((context) => CartCounter())),
];
