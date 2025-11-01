import 'package:electric_app/provider/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Stationscreen extends StatelessWidget {
  const Stationscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userprovider = Provider.of<UserProvider>(context);
    return Column(
      children: [
        ElevatedButton(
            onPressed: () => userprovider.fetchUsers(),
            child: Text("get all user")),
        userprovider.isloading
            ? const CircularProgressIndicator()
            : Expanded(
                child: ListView.builder(
                  itemCount: userprovider.users.length,
                  itemBuilder: (context, index) {
                    final user = userprovider.users[index];
                    return ListTile(
                      title: Text(user.name),
                      subtitle: Text(user.email),
                    );
                  },
                ),
              ),
      ],
    );
  }
}
