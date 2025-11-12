// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';

class FilterModal extends StatefulWidget {
  const FilterModal({super.key});

  @override
  _FilterModalState createState() => _FilterModalState();
}

class _FilterModalState extends State<FilterModal> {
  int selectedAge = 30;
  String selectedReligion = 'Christian';
  String selectedExperienceLevel = 'Excellent';

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('العمر', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 10),
          Row(
            children: [40, 32, 33, 30].map((age) {
              return Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: ChoiceChip(
                  label: Text(age.toString()),
                  selected: selectedAge == age,
                  onSelected: (bool selected) {
                    setState(() {
                      selectedAge = age;
                    });
                  },
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          Text('الديانة', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 10),
          Column(
            children: ['إسلام', 'مسيحية', 'غير ذلك'].map((religion) {
              return RadioListTile<String>(
                title: Text(religion),
                value: religion,
                groupValue: selectedReligion,
                onChanged: (value) {
                  setState(() {
                    selectedReligion = value!;
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          Text('مستوى الخبرة', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 10),
          Column(
            children: ['ممتاز', 'جيد', 'متوسط'].map((experience) {
              return RadioListTile<String>(
                title: Text(experience),
                value: experience,
                groupValue: selectedExperienceLevel,
                onChanged: (value) {
                  setState(() {
                    selectedExperienceLevel = value!;
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
                child: const Text('عرض النتائج'),
              ),
              TextButton(
                onPressed: () {
                  // Clear filters logic here
                  setState(() {
                    selectedAge = 30;
                    selectedReligion = 'مسيحية';
                    selectedExperienceLevel = 'ممتاز';
                  });
                },
                child: const Text('إلغاء كل الخيارات'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
