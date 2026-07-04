import 'package:flutter/material.dart';
import 'package:safe_women/dummy_data/dummy_data_service.dart';

class UploadDummyDataButton extends StatefulWidget {
  const UploadDummyDataButton({super.key});

  @override
  State<UploadDummyDataButton> createState() => _UploadDummyDataButtonState();
}

class _UploadDummyDataButtonState extends State<UploadDummyDataButton> {
  bool _isLoading = false;

  Future<void> _uploadDummyData() async {
    setState(() {
      _isLoading = true;
    });

    try {
      await DummyDataService.uploadAllDummyData();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("✅ Dummy Data Uploaded Successfully"),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("❌ Upload Failed\n$e"),
          backgroundColor: Colors.red,
        ),
      );
    }

    if (!mounted) return;

    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton.icon(
        onPressed: _isLoading ? null : _uploadDummyData,
        icon: _isLoading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : const Icon(Icons.cloud_upload),
        label: Text(_isLoading ? "Uploading..." : "Upload Dummy Data"),
      ),
    );
  }
}
