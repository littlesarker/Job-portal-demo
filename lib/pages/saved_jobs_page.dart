import 'package:flutter/material.dart';
import '../services/db_helper.dart';
import '../models/job.dart';


class SavedJobsPage extends StatefulWidget {
  const SavedJobsPage({Key? key}) : super(key: key);


  @override
  _SavedJobsPageState createState() => _SavedJobsPageState();
}


class _SavedJobsPageState extends State<SavedJobsPage> {
  List<Job> _savedJobs = [];

  @override
  void initState() {
    super.initState();
    _loadSavedJobs();
  }

  Future<void> _loadSavedJobs() async {
    final jobs = await DBHelper.getSavedJobs();
    setState(() {
      _savedJobs = jobs;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saved Jobs')),
      body: _savedJobs.isEmpty
          ? const Center(child: Text('No saved jobs yet'))
          : ListView.builder(
        itemCount: _savedJobs.length,
        itemBuilder: (context, index) {
          final job = _savedJobs[index];
          return ListTile(
            title: Text(job.title),
            subtitle: Text(job.company),
          );
        },
      ),
    );
  }
}
