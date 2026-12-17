import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';

import '../../theme/app_colors.dart';
import '../../Widgets/client_bottom_nav.dart';

class InquiryScreen extends StatefulWidget {
  const InquiryScreen({super.key});

  @override
  State<InquiryScreen> createState() => _InquiryScreenState();
}

class _InquiryScreenState extends State<InquiryScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _subjectController = TextEditingController(
    text: 'Living room finish revision',
  );

  final TextEditingController _locationController = TextEditingController(
    text: 'Mabolo, Pangda-it, Cebu City',
  );

  final TextEditingController _descriptionController = TextEditingController(
    text:
        "I'd like a warmer, minimalist finish for our living room. "
        "Please explore oak flooring, neutral walls and warm lighting "
        "without changing the room structure.",
  );

  String? _selectedProject = 'PRJ-026 · Rivera Residence';

  String? _selectedService = 'Interior design & materials';

  final ImagePicker _imagePicker = ImagePicker();

  String? _selectedFile;
  Uint8List? _selectedImageBytes;

  int _selectedNavIndex = 0;

  bool _isSubmitting = false;

  final List<String> _projects = [
    'PRJ-026 · Rivera Residence',
    'PRJ-027 · Sample Project',
  ];

  final List<String> _services = [
    'Interior design & materials',
    'New construction',
    'Home renovation',
    'Building extension',
    'Other services',
  ];

  @override
  void dispose() {
    _subjectController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _onNavigationTap(int index) {
    setState(() {
      _selectedNavIndex = index;
    });

    // Connect your existing navigation destinations here.
  }

  Future<void> _pickReferenceImage() async {
    final image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
      requestFullMetadata: false,
    );
    if (image == null) return;

    final imageBytes = await image.readAsBytes();
    if (!mounted) return;

    setState(() {
      _selectedFile = image.name;
      _selectedImageBytes = imageBytes;
    });
  }

  Future<void> _submitInquiry() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    // Connect your inquiry API here.

    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;

    setState(() {
      _isSubmitting = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Inquiry submitted successfully.'),
        backgroundColor: AppColors.primary,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,

      body: SafeArea(
        child: Column(
          children: [
            // ==========================================
            // FIXED TOP BAR
            // ==========================================

            _buildTopBar(),

            // ==========================================
            // SCROLLABLE FORM CONTENT
            // ==========================================
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(15, 10, 15, 20),

                child: Form(
                  key: _formKey,

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Description
                      const Text(
                        'Share what you have in mind. A DND coordinator '
                        'will review your request.',
                        style: TextStyle(
                          color: AppColors.darkTextSecondary,
                          fontSize: 10,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // ==================================
                      // RELATED PROJECT
                      // ==================================
                      _buildLabel('Related project'),

                      const SizedBox(height: 7),

                      _buildDropdown(
                        value: _selectedProject,
                        items: _projects,
                        onChanged: (value) {
                          setState(() {
                            _selectedProject = value;
                          });
                        },
                      ),

                      const SizedBox(height: 15),

                      // ==================================
                      // SERVICE NEEDED
                      // ==================================
                      _buildLabel('Service needed'),

                      const SizedBox(height: 7),

                      _buildDropdown(
                        value: _selectedService,
                        items: _services,
                        onChanged: (value) {
                          setState(() {
                            _selectedService = value;
                          });
                        },
                      ),

                      const SizedBox(height: 15),

                      // ==================================
                      // INQUIRY SUBJECT
                      // ==================================
                      _buildLabel('Inquiry subject'),

                      const SizedBox(height: 7),

                      _buildTextField(
                        controller: _subjectController,
                        hint: 'Enter inquiry subject',
                      ),

                      const SizedBox(height: 15),

                      // ==================================
                      // PROJECT LOCATION
                      // ==================================
                      _buildLabel('Project location'),

                      const SizedBox(height: 7),

                      _buildTextField(
                        controller: _locationController,
                        hint: 'Enter project location',
                        suffixIcon: Icons.location_on_outlined,
                      ),

                      const SizedBox(height: 15),

                      // ==================================
                      // DESCRIPTION
                      // ==================================
                      _buildLabel('Tell us more'),

                      const SizedBox(height: 7),

                      _buildTextField(
                        controller: _descriptionController,
                        hint: 'Describe your project...',
                        maxLines: 6,
                      ),

                      const SizedBox(height: 15),

                      // ==================================
                      // REFERENCE FILES
                      // ==================================
                      _buildLabel('Reference files · optional'),

                      const SizedBox(height: 8),

                      if (_selectedFile != null && _selectedImageBytes != null)
                        _buildAttachment(
                          fileName: _selectedFile!,
                          imageBytes: _selectedImageBytes!,
                        ),

                      const SizedBox(height: 8),

                      GestureDetector(
                        onTap: _pickReferenceImage,

                        child: Text(
                          _selectedFile == null
                              ? '+ Choose an image'
                              : '+ Replace image',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 9,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      // ==================================
                      // INFORMATION NOTICE
                      // ==================================
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),

                        decoration: BoxDecoration(
                          color: AppColors.darkSurface,
                          borderRadius: BorderRadius.circular(12),
                        ),

                        child: const Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.notifications_none,
                              color: AppColors.darkTextSecondary,
                              size: 16,
                            ),

                            SizedBox(width: 9),

                            Expanded(
                              child: Text(
                                'Updates appear in your in-app inbox. '
                                'DND typically reviews inquiries within '
                                '1–2 business days.',
                                style: TextStyle(
                                  color: AppColors.darkTextSecondary,
                                  fontSize: 9,
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 18),

                      // ==================================
                      // SUBMIT BUTTON
                      // ==================================
                      SizedBox(
                        width: double.infinity,
                        height: 46,

                        child: ElevatedButton(
                          onPressed: _isSubmitting ? null : _submitInquiry,

                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: AppColors.black,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(7),
                            ),
                          ),

                          child: _isSubmitting
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppColors.black,
                                  ),
                                )
                              : const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.send_outlined, size: 15),
                                    SizedBox(width: 8),
                                    Text(
                                      'Submit inquiry',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),

                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      // ================================================
      // FIXED REUSABLE BOTTOM NAVIGATION
      // ================================================
      bottomNavigationBar: ClientBottomNav(
        currentIndex: _selectedNavIndex,
        onTap: _onNavigationTap,
      ),
    );
  }

  // ==================================================
  // TOP BAR
  // ==================================================

  Widget _buildTopBar() {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 10),

      decoration: const BoxDecoration(color: AppColors.darkBackground),

      child: Row(
        children: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },

            icon: const Icon(
              Icons.arrow_back,
              color: AppColors.darkText,
              size: 19,
            ),

            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 32, minHeight: 40),
          ),

          const SizedBox(width: 5),

          const Expanded(
            child: Text(
              "Let's talk about your space",
              style: TextStyle(
                color: AppColors.darkText,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          IconButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                backgroundColor: AppColors.darkSurface,
                builder: (context) {
                  return SafeArea(
                    child: ListTile(
                      leading: const Icon(
                        Icons.help_outline,
                        color: AppColors.primary,
                      ),
                      title: const Text(
                        'Inquiry help',
                        style: TextStyle(color: AppColors.darkText),
                      ),
                      onTap: () => Navigator.pop(context),
                    ),
                  );
                },
              );
            },

            icon: const Icon(
              Icons.more_horiz,
              color: AppColors.darkText,
              size: 21,
            ),
          ),
        ],
      ),
    );
  }

  // ==================================================
  // LABEL
  // ==================================================

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: AppColors.darkText,
        fontSize: 10,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  // ==================================================
  // DROPDOWN
  // ==================================================

  Widget _buildDropdown({
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      isExpanded: true,

      dropdownColor: AppColors.darkSurface,

      icon: const Icon(
        Icons.keyboard_arrow_down,
        color: AppColors.darkTextSecondary,
        size: 19,
      ),

      style: const TextStyle(color: AppColors.darkText, fontSize: 10),

      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.darkSurface,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 11,
          vertical: 13,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.darkBorder),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.primary),
        ),
      ),

      items: items.map((item) {
        return DropdownMenuItem<String>(
          value: item,
          child: Text(item, overflow: TextOverflow.ellipsis),
        );
      }).toList(),

      onChanged: onChanged,
    );
  }

  // ==================================================
  // TEXT FIELD
  // ==================================================

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    int maxLines = 1,
    IconData? suffixIcon,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,

      style: const TextStyle(color: AppColors.darkText, fontSize: 10),

      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'This field is required.';
        }
        return null;
      },

      decoration: InputDecoration(
        hintText: hint,

        hintStyle: const TextStyle(
          color: AppColors.darkTextSecondary,
          fontSize: 10,
        ),

        filled: true,
        fillColor: AppColors.darkSurface,

        suffixIcon: suffixIcon != null
            ? Icon(suffixIcon, color: AppColors.darkTextSecondary, size: 17)
            : null,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 11,
          vertical: 13,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.darkBorder),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.primary, width: 1),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.error),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.error),
        ),
      ),
    );
  }

  // ==================================================
  // ATTACHMENT
  // ==================================================

  Widget _buildAttachment({
    required String fileName,
    required Uint8List imageBytes,
  }) {
    return Container(
      padding: const EdgeInsets.all(9),

      decoration: BoxDecoration(
        color: AppColors.darkSurface,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: AppColors.darkBorder.withOpacity(0.5)),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(7),
            child: Image.memory(
              imageBytes,
              height: 160,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 5),
          Row(
            children: [
              const Icon(
                Icons.image_outlined,
                color: AppColors.primary,
                size: 18,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  fileName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.darkText,
                    fontSize: 9,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  setState(() {
                    _selectedFile = null;
                    _selectedImageBytes = null;
                  });
                },
                icon: const Icon(
                  Icons.close,
                  color: AppColors.darkTextSecondary,
                  size: 16,
                ),
                constraints: const BoxConstraints(minWidth: 25, minHeight: 25),
                padding: EdgeInsets.zero,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
