// lib/screens/add_ad_screen.dart

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/category_service.dart';
import '../services/ad_service.dart';
import '../models/category_model.dart';
import 'manage_categories_screen.dart';

class AddAdScreen extends StatefulWidget {
  const AddAdScreen({super.key});

  @override
  State<AddAdScreen> createState() => _AddAdScreenState();
}

class _AddAdScreenState extends State<AddAdScreen> {
  File? _image;
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  String? _selectedCategory;
  bool _isLoading = false;

  Future<List<CategoryModel>>? _categoriesFuture;
  final List<String> _selectedTags = [];

  @override
  void initState() {
    super.initState();
    _fetchCategories();
  }

  Future<void> _fetchCategories() async {
    setState(() {
      _categoriesFuture = CategoryService.fetchCategories();
    });
  }

  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  void _submitAd() async {
    if (_image == null ||
        _selectedCategory == null ||
        _titleController.text.isEmpty ||
        _descriptionController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final errorMessage = await AdService.addAd(
      title: _titleController.text,
      description: _descriptionController.text,
      categoryName: _selectedCategory!,
      image: _image!,
      tags: _selectedTags,
    );

    setState(() {
      _isLoading = false;
    });

    if (errorMessage == null) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Ad added successfully')));
        Future.delayed(const Duration(seconds: 1), () {
          Navigator.pop(context, true);
        });
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $errorMessage')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Ad'), backgroundColor: Colors.blue),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                height: 180,
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue.shade100),
                ),
                child: _image != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(_image!, fit: BoxFit.cover),
                      )
                    : const Center(
                        child: Icon(
                          Icons.add_a_photo,
                          size: 40,
                          color: Colors.blue,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 16),
            FutureBuilder<List<CategoryModel>>(
              future: _categoriesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return const Text('Failed to load categories');
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Text('No categories available');
                } else {
                  final categories = snapshot.data!;
                  final List<DropdownMenuItem<String>> dropdownItems =
                      categories
                          .map(
                            (category) => DropdownMenuItem(
                              value: category.name,
                              child: Text(category.name),
                            ),
                          )
                          .toList();
                  dropdownItems.add(
                    const DropdownMenuItem(
                      value: 'new-category',
                      child: Text('Add a new category...'),
                    ),
                  );
                  return DropdownButtonFormField<String>(
                    value: _selectedCategory,
                    hint: const Text('Select a category'),
                    items: dropdownItems,
                    onChanged: (value) {
                      if (value == 'new-category') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const ManageCategoriesScreen(),
                          ),
                        ).then((result) {
                          if (result != null && result) {
                            _fetchCategories();
                          }
                        });
                      } else {
                        setState(() => _selectedCategory = value);
                      }
                    },
                    decoration: const InputDecoration(
                      labelText: 'Category',
                      border: OutlineInputBorder(),
                    ),
                  );
                }
              },
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Tags (comma-separated)',
                border: OutlineInputBorder(),
              ),
              onChanged: (text) {
                setState(() {
                  _selectedTags.clear();
                  _selectedTags.addAll(
                    text
                        .split(',')
                        .map((e) => e.trim())
                        .where((e) => e.isNotEmpty),
                  );
                });
              },
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Ad Title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descriptionController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Ad Description',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: _isLoading ? null : _submitAd,
                icon: _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Icon(Icons.check),
                label: Text(_isLoading ? 'Adding...' : 'Add Ad'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
