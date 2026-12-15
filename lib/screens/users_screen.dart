// import 'package:api_calling/core/api_client.dart';
// import 'package:api_calling/models/post_model.dart';
// import 'package:api_calling/utils/constant.dart';
// import 'package:flutter/material.dart';
//
// class UsersScreen extends StatefulWidget {
//   const UsersScreen({super.key});
//
//   @override
//   State<UsersScreen> createState() => _UsersScreenState();
// }
//
// class _UsersScreenState extends State<UsersScreen> {
//   List<PostModel> postList = [];
//   @override
//   void initState() {
//     super.initState();
//     apiCall();
//   }
//
//   Future<void> apiCall() async {
//     postList = await ApiCalling().get(Constant.post);
//     setState(() {});
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Post")),
//       body: ListView.separated(
//         itemCount: postList.length,
//         separatorBuilder: (context, index) => SizedBox(height: 10),
//         padding: EdgeInsets.all(16),
//         itemBuilder: (context, index) => Container(
//           padding: EdgeInsets.all(15),
//           decoration: BoxDecoration(
//             color: Colors.grey.shade200,
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 "Title - ${postList[index].title ?? ""}",
//                 style: TextStyle(fontWeight: FontWeight.bold),
//               ),
//               Text(postList[index].body ?? ""),

//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
