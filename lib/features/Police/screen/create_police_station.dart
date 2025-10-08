import 'package:api_class_bloc/features/Police/bloc/police_station_cubit.dart';
import 'package:api_class_bloc/features/Police/bloc/police_station_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreatePoliceStation extends StatefulWidget {
  const CreatePoliceStation({super.key});

  @override
  State<CreatePoliceStation> createState() => _CreatePoliceStationState();
}

class _CreatePoliceStationState extends State<CreatePoliceStation> {
  final TextEditingController name = TextEditingController();
  final TextEditingController number = TextEditingController();
  final TextEditingController lattitue = TextEditingController();
  final TextEditingController longitude = TextEditingController();
  final TextEditingController address = TextEditingController();
  final TextEditingController zipCode = TextEditingController();
  final TextEditingController country = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController tnt = TextEditingController();

  void _clearAllFields() {
    name.clear();
    number.clear();
    lattitue.clear();
    longitude.clear();
    address.clear();
    zipCode.clear();
    country.clear();
    phone.clear();
    tnt.clear();
  }

  void _showSuccessSnackBar() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Police Station Created Successfully"),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 3),
      ),
    );
  }

  Widget _buildForm() {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 40),

          Padding(
            padding: const EdgeInsets.all(18.0),
            child: TextField(
              controller: name,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Name",
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(18.0),
            child: TextField(
              controller: number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Number",
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(18.0),
            child: TextField(
              controller: lattitue,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Latitude",
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(18.0),
            child: TextField(
              controller: longitude,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Longitude",
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(18.0),
            child: TextField(
              controller: address,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Address",
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(18.0),
            child: TextField(
              controller: zipCode,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "ZipCode",
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(18.0),
            child: TextField(
              controller: country,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Country",
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(18.0),
            child: TextField(
              controller: phone,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Phone",
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(18.0),
            child: TextField(
              controller: tnt,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Tnt",
              ),
            ),
          ),

          ElevatedButton(
            onPressed: () {
              context.read<PoliceStstionCubit>().createPoliceStstion(
                name.text,
                number.text,
                lattitue.text,
                longitude.text,
                address.text,
                zipCode.text,
                country.text,
                phone.text,
                tnt.text,
              );
            },
            child: const Text("Submit"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create Police Station")),
      body: BlocListener<PoliceStstionCubit, PoliceStationState>(
        listener: (context, state) {
          if (state is PoliceStationCreated) {
            _clearAllFields();
            _showSuccessSnackBar();
          } else if (state is PoliceStationError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
                duration: const Duration(seconds: 3),
              ),
            );
          }
        },
        child: BlocBuilder<PoliceStstionCubit, PoliceStationState>(
          builder: (context, state) {
            if (state is PoliceStationLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            return _buildForm();
          },
        ),
      ),
    );
  }
}
