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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Create Police Station")),
      body: BlocBuilder<PoliceStstionCubit, PoliceStationState>(
        builder: (context, state) {
          if (state is PoliceStationLoading) {
            return Center(child: CircularProgressIndicator());
          }

          if (state is PoliceStationError) {
            return Center(child: Text(state.message));
          }

          if (state is PoliceStationCreated) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 40),

                  Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: TextField(
                      controller: name,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "Name",
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: TextField(
                      controller: number,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "Number",
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: TextField(
                      controller: lattitue,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "lattitude",
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: TextField(
                      controller: longitude,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "Longtitue",
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: TextField(
                      controller: address,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "Address",
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: TextField(
                      controller: zipCode,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "ZipCode",
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: TextField(
                      controller: country,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "Country",
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: TextField(
                      controller: phone,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "Phone",
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: TextField(
                      controller: tnt,
                      decoration: InputDecoration(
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
                      name.clear();
                      number.clear();
                      lattitue.clear();
                      longitude.clear();
                      address.clear();
                      zipCode.clear();
                      country.clear();
                      phone.clear();
                      tnt.clear();

                      SnackBar(
                        content: Text("Police Station Created Successfully"),
                      );
                    },
                    child: Text("Submit"),
                  ),
                ],
              ),
            );
          }
          return SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 40),

                Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: TextField(
                    controller: name,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Name",
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: TextField(
                    controller: number,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Number",
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: TextField(
                    controller: lattitue,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "lattitude",
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: TextField(
                    controller: longitude,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Longtitue",
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: TextField(
                    controller: address,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Address",
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: TextField(
                    controller: zipCode,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "ZipCode",
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: TextField(
                    controller: country,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Country",
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: TextField(
                    controller: phone,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Phone",
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: TextField(
                    controller: tnt,
                    decoration: InputDecoration(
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
                  child: Text("Submit"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
