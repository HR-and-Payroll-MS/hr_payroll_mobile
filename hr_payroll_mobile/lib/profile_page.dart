import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:open_file/open_file.dart';
import 'dart:io';
import 'app_colors.dart';
import 'profile_state.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _isEditingGeneral = false;
  late Map<String, dynamic> employeeData;
  String? _pickedProfileImagePath;

  // Controllers for general info
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _genderController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _maritalStatusController = TextEditingController();
  final TextEditingController _nationalityController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _taxIdController = TextEditingController();
  final TextEditingController _socialInsuranceController = TextEditingController();
  final TextEditingController _healthInsuranceController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Initialize data
    employeeData = {
      "id": "3",
      "general": {
        "fullname": ProfileState().fullName.value.isNotEmpty ? ProfileState().fullName.value : "Abel Teshome",
        "gender": "male",
        "dateofbirth": "1998-04-12",
        "maritalstatus": "single",
        "nationality": "Ethiopian",
        "personaltaxid": "TX-45213",
        "emailaddress": "abel.teshome-k6ln@example.com",
        "socialinsurance": "SI-99321",
        "healthinsurance": "Yes",
        "phonenumber": "+251912345678",
        "photo": "/media/employees/photos/3/Gemini_Generated_Image_bfuej6bfuej6bfue.png"
      },
       "job": {
      "employeeid": "E-00004",
      "serviceyear": "1",
      "joindate": "2024-02-15",
      "jobtitle": "Software Engineer",
      "positiontype": "Technical",
      "employmenttype": "Full-time",
      "linemanager": "",
      "contractnumber": "CNT-2024-0012",
      "contractname": "Full Time Developer Contract",
      "contracttype": "Permanent",
      "startdate": "2024-02-15",
      "enddate": "",
      "department": "ICT",
      "office": "Addis Ababa HQ",
      "timezone": "Africa/Addis_Ababa"
    },
    "payroll": {
      "employeestatus": "Active",
      "employmenttype": "Full-time",
      "jobdate": "2024-02-15",
      "lastworkingdate": "",
      "salary": "0.00",
      "offset": "0.00",
      "recurring": "0.00"
    },
    "documents": {
      "files": [
        {
          "name": "Kebele ID",
          "url": "/media/employees/documents/3/GOOGE252701765.pdf",
          "isLocal": false
        }
      ]
    }
    };
    _pickedProfileImagePath = ProfileState().profileImagePath.value;
    _initializeControllers();
  }

  void _initializeControllers() {
    final general = employeeData['general'];
    _fullNameController.text = general['fullname'];
    _genderController.text = general['gender'];
    _dobController.text = general['dateofbirth'];
    _maritalStatusController.text = general['maritalstatus'];
    _nationalityController.text = general['nationality'];
    _emailController.text = general['emailaddress'];
    _phoneController.text = general['phonenumber'];
    _taxIdController.text = general['personaltaxid'];
    _socialInsuranceController.text = general['socialinsurance'];
    _healthInsuranceController.text = general['healthinsurance'];
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _genderController.dispose();
    _dobController.dispose();
    _maritalStatusController.dispose();
    _nationalityController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _taxIdController.dispose();
    _socialInsuranceController.dispose();
    _healthInsuranceController.dispose();
    super.dispose();
  }

  void _saveGeneralInfo() {
    setState(() {
      employeeData['general']['fullname'] = _fullNameController.text;
      employeeData['general']['gender'] = _genderController.text;
      employeeData['general']['dateofbirth'] = _dobController.text;
      employeeData['general']['maritalstatus'] = _maritalStatusController.text;
      employeeData['general']['nationality'] = _nationalityController.text;
      employeeData['general']['emailaddress'] = _emailController.text;
      employeeData['general']['phonenumber'] = _phoneController.text;
      employeeData['general']['personaltaxid'] = _taxIdController.text;
      employeeData['general']['socialinsurance'] = _socialInsuranceController.text;
      employeeData['general']['healthinsurance'] = _healthInsuranceController.text;
      _isEditingGeneral = false;
    });

    ProfileState().updateFullName(_fullNameController.text);
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('General information updated successfully'),
        backgroundColor: AppColors.primary,
        duration: Duration(seconds: 2),
      ),
    );
  }

  Future<void> _pickProfileImage() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
    );

    if (result != null && result.files.single.path != null) {
      setState(() {
        _pickedProfileImagePath = result.files.single.path;
      });
      ProfileState().updateProfileImage(result.files.single.path!);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile picture updated!')),
      );
    }
  }

  Future<void> _pickDocument() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null) {
      if (result.files.single.path != null) {
        setState(() {
          (employeeData['documents']['files'] as List).add({
            "name": result.files.single.name,
            "url": result.files.single.path!,
            "isLocal": true,
          });
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('File added successfully!')),
        );
      }
    }
  }

  Future<void> _viewFile(Map<String, dynamic> doc) async {
    if (doc['isLocal'] == true && doc['url'] != null) {
      final result = await OpenFile.open(doc['url']);
      if (result.type != ResultType.done) {
         if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Could not open file: ${result.message}')),
          );
        }
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Cannot open mock remote file. Only locally added files can be opened in this demo.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final general = employeeData['general'];
    final job = employeeData['job'];
    final payroll = employeeData['payroll'];
    final documents = employeeData['documents']['files'] as List;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'My Profile',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Header
            Center(
              child: Column(
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: AppColors.primary,
                        backgroundImage: _pickedProfileImagePath != null
                            ? FileImage(File(_pickedProfileImagePath!))
                            : null,
                        child: _pickedProfileImagePath == null
                            ? Text(
                                general['fullname'].isNotEmpty ? general['fullname'][0] : '?',
                                style: const TextStyle(
                                  fontSize: 40,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              )
                            : null,
                      ),
                       Positioned(
                        bottom: 0,
                        right: 0,
                        child: GestureDetector(
                          onTap: _pickProfileImage,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.camera_alt,
                              color: AppColors.primary,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    general['fullname'],
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    job['jobtitle'],
                    style: const TextStyle(
                      fontSize: 16,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // General Information Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildSectionTitle('General Information'),
                IconButton(
                  icon: Icon(
                    _isEditingGeneral ? Icons.check : Icons.edit,
                    color: AppColors.primary,
                  ),
                  onPressed: () {
                    if (_isEditingGeneral) {
                      _saveGeneralInfo();
                    } else {
                      setState(() {
                        _isEditingGeneral = true;
                      });
                    }
                  },
                ),
              ],
            ),
            _buildInfoCard([
              _buildEditableInfoRow('Full Name', _fullNameController),
              _buildEditableInfoRow('Gender', _genderController),
              _buildEditableInfoRow('Date of Birth', _dobController),
              _buildEditableInfoRow('Marital Status', _maritalStatusController),
              _buildEditableInfoRow('Nationality', _nationalityController),
              _buildEditableInfoRow('Email', _emailController),
              _buildEditableInfoRow('Phone', _phoneController),
              _buildEditableInfoRow('Personal Tax ID', _taxIdController),
              _buildEditableInfoRow('Social Insurance', _socialInsuranceController),
              _buildEditableInfoRow('Health Insurance', _healthInsuranceController),
            ]),

            const SizedBox(height: 24),

            // Job Details Section
            _buildSectionTitle('Job Details'),
            _buildInfoCard([
              _buildInfoRow('Employee ID', job['employeeid']),
              _buildInfoRow('Job Title', job['jobtitle']),
              _buildInfoRow('Department', job['department']),
              _buildInfoRow('Office', job['office']),
              _buildInfoRow('Employment Type', job['employmenttype']),
              _buildInfoRow('Position Type', job['positiontype']),
              _buildInfoRow('Join Date', job['joindate']),
              _buildInfoRow('Service Year', job['serviceyear']),
              _buildInfoRow('Contract Type', job['contracttype']),
              _buildInfoRow('Contract Name', job['contractname']),
              _buildInfoRow('Start Date', job['startdate']),
              _buildInfoRow('Timezone', job['timezone']),
            ]),

            const SizedBox(height: 24),

            // Payroll Section
            _buildSectionTitle('Payroll Info'),
            _buildInfoCard([
              _buildInfoRow('Status', payroll['employeestatus']),
              _buildInfoRow('Salary', payroll['salary']),
              _buildInfoRow('Recurring', payroll['recurring']),
              _buildInfoRow('Offset', payroll['offset']),
            ]),

            const SizedBox(height: 24),

            // Documents Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildSectionTitle('Documents'),
                IconButton(
                  icon: const Icon(Icons.add_circle, color: AppColors.primary, size: 28),
                  onPressed: _pickDocument,
                  tooltip: 'Add File',
                ),
              ],
            ),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: documents.isEmpty 
              ? const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Center(child: Text("No documents found")),
                )
              : Column(
                children: documents.map<Widget>((doc) {
                  return ListTile(
                    leading: const Icon(Icons.description, color: AppColors.primary),
                    title: Text(
                      doc['name'],
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.visibility, color: AppColors.textSecondary),
                      onPressed: () => _viewFile(doc),
                      tooltip: 'View File',
                    ),
                  );
                }).toList(),
              ),
            ),
            
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0, left: 4),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }

  Widget _buildInfoCard(List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: children,
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value.isEmpty ? '-' : value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }

    Widget _buildEditableInfoRow(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: _isEditingGeneral
                ? SizedBox(
                    height: 40,
                    child: TextFormField(
                      controller: controller,
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                      decoration: const InputDecoration(
                        contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                        border: OutlineInputBorder(),
                      ),
                    ),
                  )
                : Text(
                    controller.text.isEmpty ? '-' : controller.text,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                    textAlign: TextAlign.right,
                  ),
          ),
        ],
      ),
    );
  }
}
