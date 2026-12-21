import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';

import '../../theme/app_colors.dart';
import '../../Widgets/client_bottom_nav.dart';
import 'inquiry_status.dart';

class InquiryScreen extends StatefulWidget {
  final ValueChanged<int>? onNavigate;

  const InquiryScreen({super.key, this.onNavigate});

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

    await Future.delayed(Duration(seconds: 1));

    if (!mounted) return;

    setState(() {
      _isSubmitting = false;
    });

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => InquiryStatusScreen(
          onNavigate: widget.onNavigate,
          subject: _subjectController.text.trim(),
          project: _selectedProject ?? 'New project',
          service: _selectedService ?? 'Other services',
          location: _locationController.text.trim(),
          description: _descriptionController.text.trim(),
          referenceFileName: _selectedFile,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.of(context).background,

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
                physics: BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(15, 10, 15, 20),

                child: Form(
                  key: _formKey,

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Description
                      Text(
                        'Share what you have in mind. A DND coordinator '
                        'will review your request.',
                        style: TextStyle(
                          color: AppColors.of(context).textSecondary,
                          fontSize: 10,
                          height: 1.5,
                        ),
                      ),

                      SizedBox(height: 20),

                      // ==================================
                      // RELATED PROJECT
                      // ==================================
                      _buildLabel('Related project'),

                      SizedBox(height: 7),

                      _buildDropdown(
                        value: _selectedProject,
                        items: _projects,
                        onChanged: (value) {
                          setState(() {
                            _selectedProject = value;
                          });
                        },
                      ),

                      SizedBox(height: 15),

                      // ==================================
                      // SERVICE NEEDED
                      // ==================================
                      _buildLabel('Service needed'),

                      SizedBox(height: 7),

                      _buildDropdown(
                        value: _selectedService,
                        items: _services,
                        onChanged: (value) {
                          setState(() {
                            _selectedService = value;
                          });
                        },
                      ),

                      SizedBox(height: 15),

                      // ==================================
                      // INQUIRY SUBJECT
                      // ==================================
                      _buildLabel('Inquiry subject'),

                      SizedBox(height: 7),

                      _buildTextField(
                        controller: _subjectController,
                        hint: 'Enter inquiry subject',
                      ),

                      SizedBox(height: 15),

                      // ==================================
                      // PROJECT LOCATION
                      // ==================================
                      _buildLabel('Project location'),

                      SizedBox(height: 7),

                      _buildTextField(
                        controller: _locationController,
                        hint: 'Enter project location',
                        suffixIcon: Icons.location_on_outlined,
                      ),

                      SizedBox(height: 15),

                      // ==================================
                      // DESCRIPTION
                      // ==================================
                      _buildLabel('Tell us more'),

                      SizedBox(height: 7),

                      _buildTextField(
                        controller: _descriptionController,
                        hint: 'Describe your project...',
                        maxLines: 6,
                      ),

                      SizedBox(height: 15),

                      // ==================================
                      // REFERENCE FILES
                      // ==================================
                      _buildLabel('Reference files · optional'),

                      SizedBox(height: 8),

                      if (_selectedFile != null && _selectedImageBytes != null)
                        _buildAttachment(
                          fileName: _selectedFile!,
                          imageBytes: _selectedImageBytes!,
                        ),

                      SizedBox(height: 8),

                      GestureDetector(
                        onTap: _pickReferenceImage,

                        child: Text(
                          _selectedFile == null
                              ? '+ Choose an image'
                              : '+ Replace image',
                          style: TextStyle(
                            color: AppColors.of(context).primary,
                            fontSize: 9,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      SizedBox(height: 18),

                      // ==================================
                      // INFORMATION NOTICE
                      // ==================================
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),

                        decoration: BoxDecoration(
                          color: AppColors.of(context).surface,
                          borderRadius: BorderRadius.circular(12),
                        ),

                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.notifications_none,
                              color: AppColors.of(context).textSecondary,
                              size: 16,
                            ),

                            SizedBox(width: 9),

                            Expanded(
                              child: Text(
                                'Updates appear in your in-app inbox. '
                                'DND typically reviews inquiries within '
                                '1–2 business days.',
                                style: TextStyle(
                                  color: AppColors.of(context).textSecondary,
                                  fontSize: 9,
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 18),

                      // ==================================
                      // SUBMIT BUTTON
                      // ==================================
                      SizedBox(
                        width: double.infinity,
                        height: 46,

                        child: ElevatedButton(
                          onPressed: _isSubmitting ? null : _submitInquiry,

                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.of(context).primary,
                            foregroundColor: AppColors.of(context).black,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(7),
                            ),
                          ),

                          child: _isSubmitting
                              ? SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppColors.of(context).black,
                                  ),
                                )
                              : Row(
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

                      SizedBox(height: 12),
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
        currentIndex: 0,
        onTap: widget.onNavigate ??
            (_) => Navigator.of(context).popUntil((route) => route.isFirst),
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

      decoration: BoxDecoration(color: AppColors.of(context).background),

      child: Row(
        children: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },

            icon: Icon(
              Icons.arrow_back,
              color: AppColors.of(context).text,
              size: 19,
            ),

            padding: EdgeInsets.zero,
            constraints: BoxConstraints(minWidth: 32, minHeight: 40),
          ),

          SizedBox(width: 5),

          Expanded(
            child: Text(
              "Let's talk about your space",
              style: TextStyle(
                color: AppColors.of(context).text,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          IconButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                backgroundColor: AppColors.of(context).surface,
                builder: (context) {
                  return SafeArea(
                    child: ListTile(
                      leading: Icon(
                        Icons.help_outline,
                        color: AppColors.of(context).primary,
                      ),
                      title: Text(
                        'Inquiry help',
                        style: TextStyle(color: AppColors.of(context).text),
                      ),
                      onTap: () => Navigator.pop(context),
                    ),
                  );
                },
              );
            },

            icon: Icon(
              Icons.more_horiz,
              color: AppColors.of(context).text,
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
      style: TextStyle(
        color: AppColors.of(context).text,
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

      dropdownColor: AppColors.of(context).surface,

      icon: Icon(
        Icons.keyboard_arrow_down,
        color: AppColors.of(context).textSecondary,
        size: 19,
      ),

      style: TextStyle(color: AppColors.of(context).text, fontSize: 10),

      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.of(context).surface,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 11,
          vertical: 13,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.of(context).border),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.of(context).primary),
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

      style: TextStyle(color: AppColors.of(context).text, fontSize: 10),

      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'This field is required.';
        }
        return null;
      },

      decoration: InputDecoration(
        hintText: hint,

        hintStyle: TextStyle(
          color: AppColors.of(context).textSecondary,
          fontSize: 10,
        ),

        filled: true,
        fillColor: AppColors.of(context).surface,

        suffixIcon: suffixIcon != null
            ? Icon(suffixIcon, color: AppColors.of(context).textSecondary, size: 17)
            : null,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 11,
          vertical: 13,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.of(context).border),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.of(context).primary, width: 1),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.of(context).error),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.of(context).error),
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
        color: AppColors.of(context).surface,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: AppColors.of(context).border.withOpacity(0.5)),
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
          SizedBox(height: 5),
          Row(
            children: [
              Icon(
                Icons.image_outlined,
                color: AppColors.of(context).primary,
                size: 18,
              ),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  fileName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColors.of(context).text,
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
                icon: Icon(
                  Icons.close,
                  color: AppColors.of(context).textSecondary,
                  size: 16,
                ),
                constraints: BoxConstraints(minWidth: 25, minHeight: 25),
                padding: EdgeInsets.zero,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
