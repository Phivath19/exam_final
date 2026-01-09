import 'package:flutter/material.dart';
import '../theme.dart';

class RestaurantCommentsForm extends StatefulWidget {
  const RestaurantCommentsForm({super.key, required this.onCommentAdded});

  final Function(RestaurantCommentsForm) onCommentAdded;

  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  final _feedbackController = TextEditingController();
  int _selectedRating = 0;
  String? _errorMessage;

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  void _submitComment() {
    if (_feedbackController.text.trim().isEmpty) {
      setState(() {
        _errorMessage = 'Feedback must be entered';
      });
      return;
    }

  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 16,
        right: 16,
        top: 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'How was your dinner?',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          
          Row(
            children: [
              const Icon(Icons.star, color: Colors.amber),
              const SizedBox(width: 8),
              DropdownButton<int>(
                value: _selectedRating,
                items: List.generate(6, (index) {
                  return DropdownMenuItem(
                    value: index,
                    child: Text('$index'),
                  );
                }),
                onChanged: (value) {
                  setState(() {
                    _selectedRating = value ?? 0;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          TextField(
            controller: _feedbackController,
            decoration: InputDecoration(
              labelText: 'Any feedback?',
              border: const OutlineInputBorder(),
              errorText: _errorMessage,
            ),
            maxLines: 3,
            onChanged: (_) {
              if (_errorMessage != null) {
                setState(() {
                  _errorMessage = null;
                });
              }
            },
          ),
          const SizedBox(height: 16),
         
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _submitComment,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.main,
              ),
              child: const Text(
                'Comment',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
