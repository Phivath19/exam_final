// lib/ui/screens/restaurant_comments_form.dart
import 'package:flutter/material.dart';
import '../theme.dart';

class RestaurantCommentsForm extends StatefulWidget {
  const RestaurantCommentsForm({
    super.key,
    required this.onCommentAdded,
  });

  final Function(String, int) onCommentAdded;

  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  final TextEditingController _feedbackController = TextEditingController();
  int _selectedRating = 0;
  int _charCount = 0;

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  void _submitComment() {
    if (_feedbackController.text.isNotEmpty && _selectedRating > 0) {
      widget.onCommentAdded(_feedbackController.text, _selectedRating);
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please provide rating and feedback'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              Text(
                'How was your dinner?',
                style: TextStyle(
                  fontSize: 16.0,
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 12.0),
              Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Colors.grey[300]!, width: 1.0),
                  ),
                ),
                child: DropdownButton<int>(
                  value: _selectedRating,
                  isExpanded: true,
                  underline: const SizedBox(),
                  items: List.generate(6, (index) {
                    return DropdownMenuItem(
                      value: index,
                      child: Text(
                        index == 0 ? 'Select rating' : '$index',
                        style: TextStyle(
                          fontSize: 16.0,
                          color: index == 0 ? Colors.grey[500] : Colors.black87,
                        ),
                      ),
                    );
                  }),
                  onChanged: (value) {
                    setState(() {
                      _selectedRating = value ?? 0;
                    });
                  },
                ),
              ),
              const SizedBox(height: 32.0),

              Text(
                'Any feedback?',
                style: TextStyle(
                  fontSize: 16.0,
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 12.0),
              TextField(
                controller: _feedbackController,
                maxLines: 5,
                maxLength: 50,
                onChanged: (value) {
                  setState(() {
                    _charCount = value.length;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Write your feedback here...',
                  hintStyle: TextStyle(color: Colors.grey[400]),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: BorderSide(color: Colors.grey[300]!, width: 1.0),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: BorderSide(color: Colors.grey[300]!, width: 1.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                    borderSide: BorderSide(color: AppColors.main, width: 2.0),
                  ),
                  counterText: '',
                  contentPadding: const EdgeInsets.all(16.0),
                ),
              ),
              const SizedBox(height: 8.0),
              Align(
                alignment: Alignment.bottomRight,
                child: Text(
                  '$_charCount/50',
                  style: TextStyle(
                    fontSize: 12.0,
                    color: Colors.grey[500],
                  ),
                ),
              ),
              const SizedBox(height: 32.0),

              Center(
                child: ElevatedButton(
                  onPressed: _submitComment,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.main,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40.0,
                      vertical: 12.0,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                  child: const Text(
                    'Comment',
                    style: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}