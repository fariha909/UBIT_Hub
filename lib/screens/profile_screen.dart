import 'package:flutter/material.dart';
import 'package:project/screens/app_drawer.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String? _selectedDept;
  String? _gender;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Widget _buildCard({required Widget child, Color? color}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color ?? Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: child,
    );
  }

  Widget _buildGreyField({required Widget child}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(6),
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
        title: const Text(
          "UBIT Hub",
          style: TextStyle(
            color: Color.fromRGBO(30, 58, 138, 1),
            fontWeight: FontWeight.w800,
          ),
        ),
        actions: [
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: Image.asset('assets/images/Profile.png', width: 40),
          ),
          const SizedBox(width: 10),
        ],
      ),
      drawer: AppDrawer(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 🔹 TOP PROFILE SECTION
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'STUDENT ACCOUNT',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                    color: Color.fromRGBO(0, 49, 120, 1),
                  ),
                ),
                const Text(
                  'Alex Harrison',
                  style: TextStyle(fontSize: 36, fontWeight: FontWeight.w800),
                ),
                const Text(
                  'Computer Science & Engineering · Class of 2025',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color.fromRGBO(67, 70, 82, 1),
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  height: 40,
                  width: 170,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: const Color.fromRGBO(209, 225, 244, 1),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.check_circle_outline_outlined, size: 14),
                      SizedBox(width: 6),
                      Text('Verified Student'),
                    ],
                  ),
                ),
              ],
            ),
          ),

          /// 🔹 TAB BAR
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: TabBar(
              controller: _tabController,
              indicatorColor: const Color.fromRGBO(0, 49, 120, 1),
              indicatorWeight: 3,
              labelColor: const Color.fromRGBO(0, 49, 120, 1),
              unselectedLabelColor: Colors.grey,
              tabs: const [
                Tab(text: "Personal Info"),
                Tab(text: "My Listings"),
                Tab(text: "Settings"),
              ],
            ),
          ),

          /// 🔹 TAB CONTENT
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                /// PERSONAL INFO TAB
                SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // Profile Identity (editable form with grey fields)
                      _buildCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Profile Identity",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),

                            // Full Name
                            const Text(
                              "Full Name",
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            _buildGreyField(
                              child: TextFormField(
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  hintText: "Alex Harrison",
                                ),
                              ),
                            ),
                            SizedBox(height: 12),
                            // Student ID
                            const Text(
                              "Student ID",
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            _buildGreyField(
                              child: TextFormField(
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  hintText: "UB-9283471",
                                ),
                              ),
                            ),
                            SizedBox(height: 12),
                            // Department Selection
                            const Text(
                              "Department Selection",
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            _buildGreyField(
                              child: DropdownButtonFormField<String>(
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                ),
                                value: _selectedDept,
                                items:
                                    [
                                          "Computer Science & Engineering",
                                          "IT",
                                          "Software Engineering",
                                        ]
                                        .map(
                                          (dept) => DropdownMenuItem(
                                            value: dept,
                                            child: Text(dept),
                                          ),
                                        )
                                        .toList(),
                                onChanged: (value) {
                                  setState(() {
                                    _selectedDept = value;
                                  });
                                },
                              ),
                            ),
                            SizedBox(height: 12),
                            // Gender Identification
                            const Text(
                              "Gender Identification",
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            Column(
                              children: [
                                RadioListTile<String>(
                                  value: "Male",
                                  groupValue: _gender,
                                  onChanged: (val) {
                                    setState(() => _gender = val);
                                  },
                                  title: const Text("Male"),
                                ),
                                RadioListTile<String>(
                                  value: "Female",
                                  groupValue: _gender,
                                  onChanged: (val) {
                                    setState(() => _gender = val);
                                  },
                                  title: const Text("Female"),
                                ),
                                RadioListTile<String>(
                                  value: "Non-binary",
                                  groupValue: _gender,
                                  onChanged: (val) {
                                    setState(() => _gender = val);
                                  },
                                  title: const Text("Non-binary"),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          OutlinedButton(
                            onPressed: () {},
                            child: Text(
                              "Cancel",
                              style: TextStyle(
                                color: Color.fromRGBO(0, 49, 120, 1),
                              ),
                            ),
                          ),
                          const SizedBox(width: 30),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color.fromRGBO(
                                  0,
                                  49,
                                  120,
                                  1,
                                ),
                              ),
                              child: const Text(
                                "Save Changes",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Profile Strength with progress bar
                      _buildCard(
                        color: const Color.fromRGBO(0, 49, 120, 1),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Profile Strength",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              '85%',
                              style: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 8),
                            LinearProgressIndicator(
                              value: 0.85,
                              backgroundColor: Colors.white.withOpacity(0.3),
                              color: Colors.white,
                              minHeight: 8,
                              borderRadius: BorderRadius.circular(50),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              "Complete your profile to unlock premium marketplace recommendations and campus discounts.",
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Privacy Note
                      _buildCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Privacy Note',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              "Your department information helps us tailor marketplace recommendations and campus alerts.",
                              style: TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                /// MY LISTINGS TAB
                const Center(child: Text("My Listings")),

                /// SETTINGS TAB
                const Center(child: Text("Settings")),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
