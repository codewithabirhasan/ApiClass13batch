import 'package:api_class_bloc/features/Police/bloc/police_station_cubit.dart';
import 'package:api_class_bloc/features/Police/bloc/police_station_state.dart';
import 'package:api_class_bloc/features/Police/screen/police_ststion_edit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';

class PoliceStationList extends StatefulWidget {
  const PoliceStationList({super.key});

  @override
  State<PoliceStationList> createState() => _PoliceStationListState();
}

class _PoliceStationListState extends State<PoliceStationList> {
  @override
  void initState() {
    context.read<PoliceStstionCubit>().getAllPoliceStation();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Text("Police Station List"),
      ),
      body: BlocConsumer<PoliceStstionCubit, PoliceStationState>(
        listener: (context, state) {
          if (state is PoliceStationDeleted) {
            Fluttertoast.showToast(
              msg: "Police Station Delete Successfully",
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.CENTER,
              timeInSecForIosWeb: 1,
              backgroundColor: Colors.red,
              textColor: Colors.white,
              fontSize: 16.0,
            );
            context.read<PoliceStstionCubit>().getAllPoliceStation();
          }
        },
        builder: (context, state) {
          if (state is PoliceStationLoading) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is PoliceStationLoaded) {
            return ListView.builder(
              itemCount: state.policeStstion.length,
              itemBuilder: (_, index) {
                var data = state.policeStstion[index];
                return Card(
                  elevation: 5,
                  child: ListTile(
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    PoliceStstionEdit(policeStationModel: data),
                              ),
                            );
                          },
                          icon: Icon(Icons.edit_outlined, color: Colors.blue),
                        ),
                        IconButton(
                          onPressed: () {
                            context
                                .read<PoliceStstionCubit>()
                                .deletePoliceStation(data.id.toString());
                          },
                          icon: Icon(Icons.delete, color: Colors.red),
                        ),
                      ],
                    ),

                    title: Text(
                      "${data.name}",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text("${data.number}"),
                  ),
                );
              },
            );
          }
          return Center(
            child: ElevatedButton(
              onPressed: () {
                context.read<PoliceStstionCubit>().getAllPoliceStation();
              },
              child: Text("Refresh"),
            ),
          );
        },
      ),
    );
  }
}
