import 'package:flutter/material.dart';

class PatientsScreen extends StatefulWidget {
  const PatientsScreen({Key? key}) : super(key: key);

  @override
  _PatientsScreenState createState() => _PatientsScreenState();
}

class _PatientsScreenState extends State<PatientsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _searchQuery = '';
  String _filterStatus = 'All';

  final List<Map<String, dynamic>> _patients = [
    {
      'id': 'P001',
      'name': 'John Mwangi',
      'age': 21,
      'riskLevel': 'High',
      'status': 'Active Monitoring',
      'lastCheck': '2 hours ago',
      'behavior': 'Social withdrawal, negative posts',
      'contact': '0712 345 678',
      'department': 'Computer Science',
      'year': '3rd Year',
      'color': Colors.red,
      'avatar': 'JM',
      'progress': 0.8,
    },
    {
      'id': 'P002',
      'name': 'Sarah Akinyi',
      'age': 20,
      'riskLevel': 'Medium',
      'status': 'Under Review',
      'lastCheck': '5 hours ago',
      'behavior': 'Academic decline, sleep issues',
      'contact': '0713 456 789',
      'department': 'Medicine',
      'year': '2nd Year',
      'color': Colors.orange,
      'avatar': 'SA',
      'progress': 0.6,
    },
    {
      'id': 'P003',
      'name': 'Mike Omondi',
      'age': 22,
      'riskLevel': 'Low',
      'status': 'Stable',
      'lastCheck': '1 day ago',
      'behavior': 'Mild anxiety, adjusting well',
      'contact': '0714 567 890',
      'department': 'Engineering',
      'year': '4th Year',
      'color': Colors.blue,
      'avatar': 'MO',
      'progress': 0.3,
    },
    {
      'id': 'P004',
      'name': 'Grace Wambui',
      'age': 19,
      'riskLevel': 'Critical',
      'status': 'Immediate Intervention',
      'lastCheck': '30 minutes ago',
      'behavior': 'Self-harm thoughts, isolation',
      'contact': '0715 678 901',
      'department': 'Education',
      'year': '1st Year',
      'color': Colors.purple,
      'avatar': 'GW',
      'progress': 0.9,
    },
    {
      'id': 'P005',
      'name': 'David Kimani',
      'age': 23,
      'riskLevel': 'Medium',
      'status': 'Counseling',
      'lastCheck': '3 days ago',
      'behavior': 'Relationship issues, stress',
      'contact': '0716 789 012',
      'department': 'Business',
      'year': '3rd Year',
      'color': Colors.orange,
      'avatar': 'DK',
      'progress': 0.5,
    },
  ];

  final List<Map<String, dynamic>> _interventionHistory = [
    {
      'patient': 'John Mwangi',
      'type': 'Professional Counseling',
      'date': '2024-01-15',
      'status': 'Completed',
      'therapist': 'Dr. Wanjiku',
      'notes': 'Showed improvement in mood and engagement'
    },
    {
      'patient': 'Sarah Akinyi',
      'type': 'Peer Support',
      'date': '2024-01-14',
      'status': 'Ongoing',
      'therapist': 'Student Support',
      'notes': 'Regular check-ins scheduled'
    },
    {
      'patient': 'Grace Wambui',
      'type': 'Emergency Session',
      'date': '2024-01-15',
      'status': 'Urgent',
      'therapist': 'Dr. Otieno',
      'notes': 'Immediate intervention required'
    },
  ];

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

  List<Map<String, dynamic>> get _filteredPatients {
    var filtered = _patients;
    
    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((patient) =>
        patient['name'].toLowerCase().contains(_searchQuery.toLowerCase()) ||
        patient['id'].toLowerCase().contains(_searchQuery.toLowerCase()) ||
        patient['department'].toLowerCase().contains(_searchQuery.toLowerCase())
      ).toList();
    }
    
    // Apply status filter
    if (_filterStatus != 'All') {
      filtered = filtered.where((patient) =>
        patient['riskLevel'] == _filterStatus
      ).toList();
    }
    
    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: Column(
        children: [
          // Header
          Container(
            color: Colors.blue[900],
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Patient Management',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Monitor and support individuals at risk',
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Search and Filter
          _buildSearchFilter(),

          // Tabs
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              labelColor: Colors.blue[700],
              unselectedLabelColor: Colors.grey[600],
              indicatorColor: Colors.blue[700],
              tabs: [
                Tab(text: 'All Patients (${_filteredPatients.length})'),
                Tab(text: 'Interventions (${_interventionHistory.length})'),
                Tab(text: 'Analytics'),
              ],
            ),
          ),

          // Tab Content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildPatientsList(),
                _buildInterventionsList(),
                _buildAnalytics(),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddPatientDialog,
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
        child: Icon(Icons.person_add),
      ),
    );
  }

  Widget _buildSearchFilter() {
    return Card(
      margin: EdgeInsets.all(16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Search patients by name, ID, or department...',
                prefixIcon: Icon(Icons.search, color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Colors.grey[50],
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
            SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterChip('All', 'All'),
                  _buildFilterChip('Critical', 'Critical'),
                  _buildFilterChip('High', 'High'),
                  _buildFilterChip('Medium', 'Medium'),
                  _buildFilterChip('Low', 'Low'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, String value) {
    return Container(
      margin: EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: _filterStatus == value,
        onSelected: (selected) {
          setState(() {
            _filterStatus = selected ? value : 'All';
          });
        },
        selectedColor: Colors.blue[700],
        labelStyle: TextStyle(
          color: _filterStatus == value ? Colors.white : Colors.blue[900],
        ),
      ),
    );
  }

  Widget _buildPatientsList() {
    if (_filteredPatients.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.people_outline, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'No patients found',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: _filteredPatients.length,
      itemBuilder: (context, index) {
        final patient = _filteredPatients[index];
        return _buildPatientCard(patient);
      },
    );
  }

  Widget _buildPatientCard(Map<String, dynamic> patient) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: () {
          _showPatientDetails(patient);
        },
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              // Avatar
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: patient['color'].withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    patient['avatar'],
                    style: TextStyle(
                      color: patient['color'],
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 16),

              // Patient Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          patient['name'],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue[900],
                          ),
                        ),
                        SizedBox(width: 8),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: patient['color'].withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            patient['riskLevel'],
                            style: TextStyle(
                              color: patient['color'],
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Text(
                      '${patient['department']} • ${patient['year']}',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 12,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      patient['behavior'],
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontSize: 12,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.schedule, size: 12, color: Colors.grey),
                        SizedBox(width: 4),
                        Text(
                          'Last check: ${patient['lastCheck']}',
                          style: TextStyle(
                            color: Colors.grey[500],
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Progress and Actions
              Column(
                children: [
                  // Progress indicator
                  Stack(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        child: CircularProgressIndicator(
                          value: patient['progress'],
                          backgroundColor: Colors.grey[200],
                          valueColor: AlwaysStoppedAnimation<Color>(patient['color']),
                          strokeWidth: 4,
                        ),
                      ),
                      Positioned.fill(
                        child: Center(
                          child: Text(
                            '${(patient['progress'] * 100).toInt()}%',
                            style: TextStyle(
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                              color: patient['color'],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  IconButton(
                    icon: Icon(Icons.visibility, size: 20),
                    onPressed: () {
                      _showPatientDetails(patient);
                    },
                    color: Colors.blue[700],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInterventionsList() {
    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: _interventionHistory.length,
      itemBuilder: (context, index) {
        final intervention = _interventionHistory[index];
        return _buildInterventionCard(intervention);
      },
    );
  }

  Widget _buildInterventionCard(Map<String, dynamic> intervention) {
    Color statusColor = intervention['status'] == 'Completed' ? Colors.green :
                        intervention['status'] == 'Urgent' ? Colors.red : Colors.orange;

    return Card(
      margin: EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  intervention['patient'],
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[900],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    intervention['status'],
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            Text(
              intervention['type'],
              style: TextStyle(
                color: Colors.grey[700],
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.person, size: 14, color: Colors.grey),
                SizedBox(width: 4),
                Text(
                  'Therapist: ${intervention['therapist']}',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
                SizedBox(width: 16),
                Icon(Icons.calendar_today, size: 14, color: Colors.grey),
                SizedBox(width: 4),
                Text(
                  intervention['date'],
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            Text(
              intervention['notes'],
              style: TextStyle(
                color: Colors.grey[700],
                fontSize: 12,
              ),
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      _showInterventionDetails(intervention);
                    },
                    child: Text('View Details'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.blue[700],
                      side: BorderSide(color: Colors.blue[700]!),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      _scheduleFollowUp(intervention);
                    },
                    child: Text('Follow Up'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[700],
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnalytics() {
    final riskDistribution = _calculateRiskDistribution();
    
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Risk Distribution
          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Risk Level Distribution',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue[900],
                    ),
                  ),
                  SizedBox(height: 16),
                  ...riskDistribution.entries.map((entry) {
                    return _buildRiskDistributionItem(entry.key, entry.value);
                  }).toList(),
                ],
              ),
            ),
          ),
          SizedBox(height: 20),

          // Department Statistics
          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Department Statistics',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue[900],
                    ),
                  ),
                  SizedBox(height: 16),
                  _buildDepartmentStats(),
                ],
              ),
            ),
          ),
          SizedBox(height: 20),

          // Quick Actions
          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quick Actions',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue[900],
                    ),
                  ),
                  SizedBox(height: 16),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    children: [
                      _buildQuickAction('Generate Report', Icons.assessment, Colors.purple),
                      _buildQuickAction('Export Data', Icons.download, Colors.green),
                      _buildQuickAction('Schedule Review', Icons.calendar_today, Colors.orange),
                      _buildQuickAction('Staff Assignment', Icons.assignment, Colors.blue),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRiskDistributionItem(String risk, int count) {
    Color color = risk == 'Critical' ? Colors.purple :
                 risk == 'High' ? Colors.red :
                 risk == 'Medium' ? Colors.orange : Colors.blue;
    
    double percentage = (count / _patients.length) * 100;
    
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: 8),
                  Text(
                    risk,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: Colors.blue[900],
                    ),
                  ),
                ],
              ),
              Text(
                '$count patients (${percentage.toStringAsFixed(1)}%)',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[900],
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          LinearProgressIndicator(
            value: percentage / 100,
            backgroundColor: Colors.grey[200],
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ],
      ),
    );
  }

  Widget _buildDepartmentStats() {
    final departmentStats = _calculateDepartmentStats();
    
    return Column(
      children: departmentStats.entries.map((entry) {
        return Container(
          margin: EdgeInsets.only(bottom: 12),
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  entry.key,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.blue[900],
                  ),
                ),
              ),
              Text(
                '${entry.value} students',
                style: TextStyle(
                  color: Colors.grey[700],
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildQuickAction(String title, IconData icon, Color color) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          _handleQuickAction(title);
        },
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 24),
              SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.blue[900],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Map<String, int> _calculateRiskDistribution() {
    Map<String, int> distribution = {
      'Critical': 0,
      'High': 0,
      'Medium': 0,
      'Low': 0,
    };
    
    for (var patient in _patients) {
      distribution[patient['riskLevel']] = distribution[patient['riskLevel']]! + 1;
    }
    
    return distribution;
  }

  Map<String, int> _calculateDepartmentStats() {
    Map<String, int> stats = {};
    
    for (var patient in _patients) {
      String dept = patient['department'];
      stats[dept] = (stats[dept] ?? 0) + 1;
    }
    
    return stats;
  }

  void _showAddPatientDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add New Patient'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                decoration: InputDecoration(labelText: 'Full Name'),
              ),
              TextField(
                decoration: InputDecoration(labelText: 'Student ID'),
              ),
              TextField(
                decoration: InputDecoration(labelText: 'Department'),
              ),
              TextField(
                decoration: InputDecoration(labelText: 'Contact'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // Add patient logic
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Patient added successfully'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: Text('Add Patient'),
          ),
        ],
      ),
    );
  }

  void _showPatientDetails(Map<String, dynamic> patient) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Container(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 60,
                height: 4,
                margin: EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: patient['color'].withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      patient['avatar'],
                      style: TextStyle(
                        color: patient['color'],
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        patient['name'],
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[900],
                        ),
                      ),
                      Text(
                        '${patient['department']} • ${patient['year']}',
                        style: TextStyle(
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            _buildDetailItem('Student ID', patient['id']),
            _buildDetailItem('Age', '${patient['age']} years'),
            _buildDetailItem('Contact', patient['contact']),
            _buildDetailItem('Risk Level', patient['riskLevel']),
            _buildDetailItem('Status', patient['status']),
            _buildDetailItem('Last Check', patient['lastCheck']),
            SizedBox(height: 16),
            Text(
              'Behavioral Notes:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.blue[900],
              ),
            ),
            SizedBox(height: 8),
            Text(patient['behavior']),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // Schedule intervention
                    },
                    child: Text('Schedule Intervention'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[700],
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      // Contact patient
                    },
                    child: Text('Contact'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.blue[700],
                      side: BorderSide(color: Colors.blue[700]!),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.blue[900],
            ),
          ),
          Text(value),
        ],
      ),
    );
  }

  void _showInterventionDetails(Map<String, dynamic> intervention) {
    // Implementation for showing intervention details
  }

  void _scheduleFollowUp(Map<String, dynamic> intervention) {
    // Implementation for scheduling follow-up
  }

  void _handleQuickAction(String action) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$action initiated'),
        backgroundColor: Colors.blue[700],
      ),
    );
  }
}