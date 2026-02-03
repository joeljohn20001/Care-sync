import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:untitled/foodScan/health_condition.dart';
import 'package:untitled/foodScan/health_condition_bloc.dart';

import '../utils/field_decoration.dart';
import '../widgets/AppElevatedButton.dart';

class HealthConditionScreen extends StatelessWidget {
  const HealthConditionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text(
              "Health Condition"
              "",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).primaryColor,
              ))),
      body: BlocProvider<HealthConditionBloc>(
        create: (context) => HealthConditionBloc()..add(FetchHealthCondition()),
        child:
            _HealthConditionScreenContent(), // Extract the content to a separate widget
      ),
    );
  }
}

class _HealthConditionScreenContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: BlocBuilder<HealthConditionBloc, HealthConditionState>(
        builder: (builderContext, state) {
          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16.0),
                    image: const DecorationImage(
                      image: AssetImage("assets/images/food_insight.jpg"),
                      fit: BoxFit.fill,
                    ),
                  ),
                  width: double.infinity,
                  height: 200,
                ),
              ),
              SliverToBoxAdapter(
                child: Text(
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).primaryColor),
                  "Health Conditions",
                ),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final condition = state.conditions[index];
                    return ListTile(
                      title: Text(condition.name),
                      leading: Icon(
                        CupertinoIcons.add_circled,
                        color: Theme.of(context).primaryColor,
                        size: 40.0,
                      ),
                    );
                  },
                  childCount: state.conditions.length,
                ),
              ),
              SliverToBoxAdapter(
                child: TextButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) =>
                          AddHealthConditionDialog(onClick: (name) {
                        builderContext.read<HealthConditionBloc>().add(
                            AddHealthCondition(HealthCondition(name: name)));
                      }),
                    );
                  },
                  child: Text("+ Health Condition",
                      style: TextStyle(color: Theme.of(context).primaryColor)),
                ),
              ),
              if (state.conditions.isNotEmpty) ...[
                SliverToBoxAdapter(
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        foregroundColor: Colors.white,
                        textStyle: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      onPressed: () {
                        GoRouter.of(context).go('/scan_food');
                      },
                      child: const Padding(
                        padding: EdgeInsets.all(12.0),
                        child: Text(
                          "Check your food",
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ],
          );
        },
      ),
    );
  }
}

class AddHealthConditionDialog extends StatefulWidget {
  final Function(String name) onClick;

  const AddHealthConditionDialog({super.key, required this.onClick});

  @override
  _AddHealthConditionDialogState createState() =>
      _AddHealthConditionDialogState();
}

class _AddHealthConditionDialogState extends State<AddHealthConditionDialog> {
  final _formKey = GlobalKey<FormState>();
  final _healthConditionNameController = TextEditingController();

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
                'Add Your Health Conditions',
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
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: _healthConditionNameController,
                        decoration: formFieldDecoration('eg: Diabetics*'),
                        keyboardType: TextInputType.text,
                        validator: (value) =>
                            value!.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 10),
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
                    onClick: () {
                      widget.onClick(_healthConditionNameController.text);
                      Navigator.of(context).pop();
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
