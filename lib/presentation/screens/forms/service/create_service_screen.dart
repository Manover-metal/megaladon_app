import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:megaladon/core/icons/icons.dart';
import 'package:megaladon/data/models/enum_form_state.dart';
import 'package:megaladon/data/models/form/localizable_error.dart';
import 'package:megaladon/data/models/form/price_editing_controller.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/logic/form/create/service/service_create_form_cubit.dart';
import 'package:megaladon/logic/screens/orders/my/order_screen_my_cubit.dart';
import 'package:megaladon/logic/screens/service/main/service_screen_main_cubit.dart';
import 'package:megaladon/logic/screens/service/my/service_screen_my_cubit.dart';
import 'package:megaladon/presentation/routing/router.dart';
import 'package:megaladon/presentation/widgets/buttons/elevated_button.dart';
import 'package:megaladon/presentation/widgets/dialogs/unsaved_changes_scope.dart';
import 'package:megaladon/presentation/widgets/buttons/outlined_button.dart';
import 'package:megaladon/presentation/widgets/form/field/description_field.dart';
import 'package:megaladon/presentation/widgets/form/field/phone_field.dart';
import 'package:megaladon/presentation/widgets/form/field/price_field.dart';
import 'package:megaladon/presentation/widgets/form/field/text_field.dart';
import 'package:megaladon/presentation/widgets/form/multi_picker/media_multi_picker.dart';
import 'package:megaladon/presentation/widgets/form/picker/dictionary/category_picker.dart';
import 'package:megaladon/presentation/widgets/form/picker/dictionary/city_picker.dart';
import 'package:megaladon/presentation/widgets/loader.dart';
import 'package:megaladon/presentation/widgets/navigate/header.dart';
import 'package:megaladon/presentation/widgets/snackbars/custom_snackbar.dart';

class CreateServiceScreen extends StatefulWidget {
  const CreateServiceScreen({super.key});

  @override
  State<CreateServiceScreen> createState() => _CreateServiceScreenState();
}

class _CreateServiceScreenState extends State<CreateServiceScreen> {
  late CategoryMultiPickerController _categoriesController;
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late CityPickerController _cityController;
  late PriceEditingController _priceController;
  late TextEditingController _phoneController;
  late ImageMultiPickerController _imageController;

  void _back() {
    context.router.pop();
  }

  Future<void> _create() async {
    if (_checkForm()) {
      await context.read<ServiceCreateFormCubit>().createFetch();
    }
  }

  bool _checkForm() {
    var form = context.read<ServiceCreateFormCubit>();
    return form.checkCreate(
        title: _titleController.value.text,
        description: _descriptionController.value.text,
        price: _priceController.number,
        categories: _categoriesController.value,
        city: _cityController.value,
        phone: _phoneController.value.text,
        media: _imageController.value);
  }

  dynamic _listenerForm(BuildContext context, ServiceCreateFormState state) {
    if (!state.status) {
      for (final element in state.props) {
        if (element is FormzInput && element.isNotValid) {
          final err = element.error;
          return CustomSnackBar.error(
            Text(err is LocalizableError
                ? err.localize(AppLocalizations.of(context)!)
                : err.toString()),
          ).view(context);
        }
      }
    }
    if (state.formState == EnumFormState.success) {
      context.read<OrderScreenMyCubit>().refresh();
      context.read<ServiceScreenMainCubit>().fetch();
      context.read<ServiceScreenMyCubit>().fetch();
      context.router
          .popUntil((route) => route.settings.name == InitialRouter.name);
      context.router.navigate(const InitialRouter(children: [
        AdRouter(children: [MyAdsRoute()])
      ]));
    } else if (state.formState == EnumFormState.error) {
      if (state.error != null) {
        CustomSnackBar.error(
          Text(
            state.error?.messages.isNotEmpty == true
                ? state.error!.messages.first
                : AppLocalizations.of(context)!.unknown_error,
          ),
        ).view(context);
      }
    }
  }

  @override
  void initState() {
    _categoriesController = CategoryMultiPickerController();
    _titleController = TextEditingController();
    _cityController = CityPickerController();
    _priceController = PriceEditingController();
    _descriptionController = TextEditingController();
    _phoneController = TextEditingController(text: '+7');
    _imageController = ImageMultiPickerController();
    super.initState();
  }

  @override
  void dispose() {
    _categoriesController.dispose();
    _titleController.dispose();
    _cityController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _phoneController.dispose();
    _imageController.dispose();
    super.dispose();
  }

  bool _isDirty() =>
      _titleController.text.isNotEmpty ||
      _descriptionController.text.isNotEmpty ||
      _priceController.text.isNotEmpty ||
      _phoneController.text.isNotEmpty ||
      _categoriesController.value.isNotEmpty ||
      _imageController.value.isNotEmpty;

  @override
  Widget build(BuildContext context) => UnsavedChangesScope(
      isDirty: _isDirty,
      child: Scaffold(
        appBar: HeaderAppBar(
            isBack: true,
            title: AppLocalizations.of(context)!.creating_an_service),
        body: SingleChildScrollView(
          child: SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const SizedBox(height: 30),
                  BlocConsumer<ServiceCreateFormCubit, ServiceCreateFormState>(
                      listener: _listenerForm,
                      builder: (context, state) => Column(
                            children: [
                              TextFieldApp(
                                controller: _titleController,
                                label: AppLocalizations.of(context)!.name_field,
                                icon: const Icon(Icons.edit),
                                errorText: state.title.displayError
                                    ?.localize(AppLocalizations.of(context)!),
                              ),
                              CategoryMultiPicker(
                                  kind: CategoryKind.service,
                                  label: AppLocalizations.of(context)!
                                      .serviceCategories,
                                  controller: _categoriesController,
                                  errorText: state.categories.displayError
                                      ?.localize(
                                          AppLocalizations.of(context)!)),
                              CityPicker(
                                  label:
                                      AppLocalizations.of(context)!.choose_city,
                                  controller: _cityController,
                                  errorText: state.city.displayError?.localize(
                                      AppLocalizations.of(context)!)),
                              DescriptionFieldApp(
                                label: AppLocalizations.of(context)!
                                    .description_of_your_offer,
                                controller: _descriptionController,
                                icon: const Icon(IconPack.description),
                                errorText: state.description.displayError
                                    ?.localize(AppLocalizations.of(context)!),
                              ),
                              PriceFieldApp(
                                label: AppLocalizations.of(context)!.price,
                                controller: _priceController,
                                icon: const Icon(Icons.money_sharp),
                                errorText: state.price.displayError
                                    ?.localize(AppLocalizations.of(context)!),
                              ),
                              PhoneField(
                                controller: _phoneController,
                                label: AppLocalizations.of(context)!
                                    .additional_Phone,
                                icon: const Icon(Icons.phone),
                                errorText: state.phone.displayError
                                    ?.localize(AppLocalizations.of(context)!),
                              ),
                              ImageMultiPicker(controller: _imageController),
                              const SizedBox(height: 20),
                              if (state.formState == EnumFormState.fetch)
                                ElevatedButtonApp(
                                  child: Loader(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .surface),
                                  onPressed: () {},
                                )
                              else
                                ElevatedButtonApp(
                                  text: AppLocalizations.of(context)!
                                      .create_service,
                                  onPressed: _create,
                                ),
                            ],
                          )),
                  OutlinedButtonApp(
                    text: AppLocalizations.of(context)!.cancel,
                    onPressed: _back,
                  ),
                ],
              ),
            ),
          ),
        ),
      ));
}
