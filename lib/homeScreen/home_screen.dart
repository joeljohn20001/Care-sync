import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:untitled/utils/field_decoration.dart';
import 'package:untitled/utils/format.dart';
import 'package:untitled/widgets/AppElevatedButton.dart';
import '../addMedicine/medicine_bloc.dart';
import '../models/Medicine.dart';

class MedicineListScreen extends StatelessWidget {
  const MedicineListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MedicineBloc()..add(LoadMedicines()),
      child: Scaffold(
        body: BlocConsumer<MedicineBloc, MedicineState>(
          listener: (context, state) {
            if (state is OnAddNewMedicine) {
              context.read<MedicineBloc>().add(LoadMedicines());
            }
          },
          builder: (context, state) {
            if (state is MedicineLoaded) {
              if (state.medicines.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/ic_remainder.jpg',
                          height: 150,
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'Manage your meds',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Add your meds to be reminded on \ntime and track your health',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListView.builder(
                  itemCount: state.medicines.length,
                  itemBuilder: (context, index) {
                    final medicine = state.medicines[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        child: ListTile(
                          leading: const Icon(Icons.medication),
                          title: Text(medicine.name,
                              style: const TextStyle(
                                  fontSize: 17,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold)),
                          subtitle: Text('${medicine.type}, ${medicine.dose}',
                              style: const TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey,
                                  fontWeight: FontWeight.bold)),
                          trailing: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                  "${DateFormatUtil.formatDate(medicine.fromDate)} : ${DateFormatUtil.formatDate(medicine.toDate)}"),
                              const SizedBox(height: 8),
                              Container(
                                decoration: BoxDecoration(
                                  color: Theme.of(context)
                                      .primaryColor, // Background color
                                  borderRadius: BorderRadius.circular(
                                      6.0), // Adjust the radius as needed
                                ),
                                padding: const EdgeInsets.all(8.0),
                                // Optional padding
                                child: Text(
                                  medicine.time,
                                  style: const TextStyle(color: Colors.white),
                                ),
                              ),
                              if (medicine.alarm)
                                const Icon(Icons.alarm, color: Colors.blue),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
            } else if (state is MedicineLoading) {
              const Center(child: CircularProgressIndicator());
            }
            return const SizedBox(height: 0);
          },
        ),
        floatingActionButton: BlocBuilder<MedicineBloc, MedicineState>(
          builder: (builderContext, state) {
            return FloatingActionButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) =>
                      AddMedicineDialog(builderContext: builderContext),
                );
              },
              backgroundColor: Theme.of(context).primaryColor,
              elevation: 6.0,
              shape: const CircleBorder(),
              child: const Icon(Icons.add, color: Colors.white),
            );
          },
        ),
      ),
    );
  }
}

class AddMedicineDialog extends StatefulWidget {
  final BuildContext builderContext;
  const AddMedicineDialog({super.key, required this.builderContext});

  @override
  _AddMedicineDialogState createState() =>
      _AddMedicineDialogState(builderContext);
}

class _AddMedicineDialogState extends State<AddMedicineDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _doseController = TextEditingController();
  final _amountController = TextEditingController();
  final bool _alarm = false;
  DateTime? _selectedDate;
  DateTime? _selectedStartDate;
  DateTime? _selectedEndDate;
  TimeOfDay? _selectedTime;
  String? _selectedType;
  final BuildContext builderContext;
  _AddMedicineDialogState(this.builderContext);

  void _selectDateTimeRange() async {
    final DateTimeRange? dateRange = await showDateRangePicker(
        context: context,
        initialDateRange: DateTimeRange(
          start: _selectedStartDate ?? DateTime.now(),
          end: _selectedEndDate ?? DateTime.now(),
        ),
        firstDate: DateTime.now(),
        lastDate: DateTime(2101),
        builder: (BuildContext context, Widget? child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.light(
                  onPrimary: Theme.of(context).primaryColor,
                  onBackground: Colors.white),
              datePickerTheme: DatePickerThemeData(
                headerBackgroundColor: Theme.of(context).primaryColor,
                backgroundColor: Colors.white,
                rangeSelectionBackgroundColor: const Color(0xFFBED9FF),
                headerForegroundColor: Colors.white,
                surfaceTintColor: Theme.of(context).primaryColor,
              ),
            ),
            child: child!,
          );
        });
    if (dateRange != null) {
      final TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        builder: (BuildContext context, Widget? child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.light(
                  onPrimary: Theme.of(context).primaryColor,
                  onBackground: Colors.white),
              datePickerTheme: DatePickerThemeData(
                headerBackgroundColor: Theme.of(context).primaryColor,
                backgroundColor: Colors.white,
                rangeSelectionBackgroundColor: const Color(0xFFBED9FF),
                headerForegroundColor: Colors.white,
                surfaceTintColor: Theme.of(context).primaryColor,
              ),
            ),
            child: child!,
          );
        },
        initialTime: _selectedTime ?? TimeOfDay.now(),
      );
      if (pickedTime != null) {
        setState(() {
          _selectedStartDate = dateRange.start;
          _selectedEndDate = dateRange.end;
          _selectedTime = pickedTime;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      surfaceTintColor: Colors.black,
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      content: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10.0),
        ),
        padding: const EdgeInsets.all(16.0),
        height: double.infinity,
        width: MediaQuery.of(context).size.width,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Text(
                'Add New Medicine',
                style: TextStyle(
                    fontSize: 24,
                    color: Theme.of(context).primaryColor,
                    fontWeight: FontWeight.bold),
              ),
              Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _nameController,
                        decoration: formFieldDecoration('Name*'),
                        validator: (value) =>
                            value!.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 10),
                      DropdownButtonFormField<String>(
                        decoration: formFieldDecoration('Type*'),
                        value: _selectedType,
                        // Store the selected type
                        items: [
                          'Tablet',
                          'Capsule',
                          'Syrup',
                          'Injection',
                          'Other'
                        ] // Available types
                            .map((type) => DropdownMenuItem(
                                  value: type,
                                  child: Text(type),
                                ))
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedType = value;
                          });
                        },
                        validator: (value) =>
                            value == null ? 'Required' : null, // Validation
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: _doseController,
                        keyboardType: TextInputType.number,
                        textCapitalization: TextCapitalization.none,
                        textInputAction: TextInputAction.next,
                        autocorrect: false,
                        decoration: formFieldDecoration('Dose*'),
                        validator: (value) =>
                            value!.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: _amountController,
                        decoration: formFieldDecoration('Amount*'),
                        keyboardType: TextInputType.number,
                        validator: (value) =>
                            value!.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 10),
                      SwitchListTile(
                        title: const Text('Turn on Alarm'),
                        value: _selectedDate != null,
                        onChanged: (value) {
                          setState(() {
                            _selectedDate = value ? DateTime.now() : null;
                          });
                        },
                      ),
                      if (_selectedDate != null)
                        Row(
                          children: [
                            const Text('Date:'),
                            TextButton(
                              onPressed: _selectDateTimeRange,
                              child: Text(
                                _selectedStartDate != null
                                    ? 'From ${_selectedStartDate!.day}/${_selectedStartDate!.month}/${_selectedStartDate!.year} to ${_selectedEndDate!.day}/${_selectedEndDate!.month}/${_selectedEndDate!.year}  \nTime:${_selectedTime?.format(context) ?? 'No time selected'} '
                                    : 'Select Date',
                              ),
                            ),
                          ],
                        ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text('Cancel',
                        style:
                            TextStyle(color: Theme.of(context).primaryColor)),
                  ),
                  AppElevationButton(
                    onClick: () async {
                      if (!mounted) return;
                      if (_formKey.currentState!.validate()) {
                        var status = await Permission.notification.request();
                        if (status.isGranted) {
                          final newMedicine = Medicine(
                              name: _nameController.text,
                              type: _selectedType!,
                              dose: int.parse(_doseController.text),
                              amount: int.parse(_amountController.text),
                              alarm: _alarm,
                              fromDate:
                                  "${_selectedStartDate!.day}/${_selectedStartDate!.month}/${_selectedStartDate!.year}",
                              toDate:
                                  "${_selectedEndDate!.day}/${_selectedEndDate!.month}/${_selectedEndDate!.year}",
                              time: _selectedTime!.format(context));
                          builderContext.read<MedicineBloc>().add(AddMedicine(
                              newMedicine,
                              _selectedStartDate,
                              _selectedEndDate,
                              _selectedTime));
                          Navigator.of(context).pop();
                        } else if (status.isDenied) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                  "Permission needed to show notification for setting alarm "),
                            ),
                          );
                        } else if (status.isPermanentlyDenied) {
                          openAppSettings();
                        }
                      }
                    },
                    text: 'Save',
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
