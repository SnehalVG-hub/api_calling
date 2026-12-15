import 'package:api_calling/core/api_client.dart';
import 'package:api_calling/models/post_model.dart';
import 'package:flutter/material.dart';
import 'package:api_calling/utils/constant.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  UserResponse? userData;
  @override
  void initState() {
    super.initState();
    calling();
  }

  Future<void> calling() async {
    final data = await ApiCalling().get(Constant.api);
    setState(() {
      userData = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: userData == null
          ? Center(child: CircularProgressIndicator())
          : ListView.separated(
              separatorBuilder: (context, index) => SizedBox(height: 10),
              itemCount: userData?.results?.length ?? 0,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Text(
                        '${userData!.results![0].name?.title ?? ''} '
                        '${userData!.results![0].name?.first ?? ''} '
                        '${userData!.results![0].name?.last ?? ''} ',
                        // '${userData!.name?.first ?? ''} '
                        // '${userData!.name?.last ?? ''}',
                      ),

                      Text('Age: ${userData!.results![0].dob?.age ?? 'N/A'}'),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}
