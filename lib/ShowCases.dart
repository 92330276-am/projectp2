import 'package:flutter/material.dart';
import 'Case.dart';
import 'CaseDetailScreen.dart';

class ShowCases extends StatelessWidget {
  final List<Case> cases;

  const ShowCases({Key? key, required this.cases}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: cases.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: SizedBox(
              height: 100,
              child: ListTile(
                contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                leading: Icon(cases[index].icon, color: Colors.redAccent, size: 40),
                title: Text(
                  cases[index].title,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                trailing: Icon(Icons.arrow_forward_ios, size: 20, color: Colors.grey[600]),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CaseDetailScreen(caseId: cases[index].id),
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}