import 'package:flutter/material.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({Key? key}) : super(key: key);

  @override
  _AnalyticsScreenState createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  String _selectedTimeFrame = 'Last 30 Days';
  int _selectedChart = 0;

  final List<Map<String, dynamic>> _behaviorData = [
    {'behavior': 'Social Withdrawal', 'percentage': 35, 'color': Colors.orange},
    {'behavior': 'Negative Language', 'percentage': 28, 'color': Colors.red},
    {'behavior': 'Sleep Changes', 'percentage': 22, 'color': Colors.purple},
    {'behavior': 'Academic Decline', 'percentage': 18, 'color': Colors.blue},
    {'behavior': 'Appetite Changes', 'percentage': 15, 'color': Colors.green},
  ];

  final List<Map<String, dynamic>> _riskData = [
    {'level': 'Low Risk', 'percentage': 45, 'color': Colors.green},
    {'level': 'Medium Risk', 'percentage': 30, 'color': Colors.orange},
    {'level': 'High Risk', 'percentage': 15, 'color': Colors.red},
    {'level': 'Critical', 'percentage': 10, 'color': Colors.purple},
  ];

  final List<Map<String, dynamic>> _monthlyData = [
    {'month': 'Jan', 'cases': 12, 'interventions': 8},
    {'month': 'Feb', 'cases': 15, 'interventions': 10},
    {'month': 'Mar', 'cases': 18, 'interventions': 12},
    {'month': 'Apr', 'cases': 22, 'interventions': 15},
    {'month': 'May', 'cases': 25, 'interventions': 18},
    {'month': 'Jun', 'cases': 28, 'interventions': 20},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: Colors.blue[900],
            expandedHeight: 120,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                'Analytics & Insights',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              centerTitle: true,
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTimeFrameSelector(),
                  SizedBox(height: 20),
                  _buildOverviewCards(),
                  SizedBox(height: 20),
                  _buildChartSelector(),
                  SizedBox(height: 20),
                  _buildSelectedChart(),
                  SizedBox(height: 20),
                  _buildKeyInsights(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeFrameSelector() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Time Frame',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.blue[900],
              ),
            ),
            DropdownButton<String>(
              value: _selectedTimeFrame,
              icon: Icon(Icons.arrow_drop_down, color: Colors.blue[700]),
              elevation: 16,
              style: TextStyle(color: Colors.blue[900]),
              underline: Container(height: 0),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedTimeFrame = newValue!;
                });
              },
              items: <String>[
                'Last 7 Days',
                'Last 30 Days',
                'Last 3 Months',
                'Last 6 Months',
                'Last Year'
              ].map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOverviewCards() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      children: [
        _buildOverviewCard('Total Cases', '156', Icons.people, Colors.blue),
        _buildOverviewCard('At Risk', '23', Icons.warning, Colors.orange),
        _buildOverviewCard('Interventions', '45', Icons.medical_services, Colors.green),
        _buildOverviewCard('Success Rate', '89%', Icons.trending_up, Colors.purple),
      ],
    );
  }

  Widget _buildOverviewCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blue[900],
              ),
            ),
            Text(
              title,
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChartSelector() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Chart Type',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.blue[900],
              ),
            ),
            SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildChartType('Behavior Patterns', 0),
                  SizedBox(width: 8),
                  _buildChartType('Risk Distribution', 1),
                  SizedBox(width: 8),
                  _buildChartType('Trend Analysis', 2),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChartType(String title, int index) {
    return ChoiceChip(
      label: Text(title),
      selected: _selectedChart == index,
      onSelected: (bool selected) {
        setState(() {
          _selectedChart = index;
        });
      },
      selectedColor: Colors.blue[700],
      labelStyle: TextStyle(
        color: _selectedChart == index ? Colors.white : Colors.blue[900],
      ),
    );
  }

  Widget _buildSelectedChart() {
    switch (_selectedChart) {
      case 0:
        return _buildBehaviorChart();
      case 1:
        return _buildRiskChart();
      case 2:
        return _buildTrendChart();
      default:
        return _buildBehaviorChart();
    }
  }

  Widget _buildBehaviorChart() {
    return Card(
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
              'Common Behavioral Patterns',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blue[900],
              ),
            ),
            SizedBox(height: 16),
            Container(
              height: 300,
              child: ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                itemCount: _behaviorData.length,
                itemBuilder: (context, index) {
                  final data = _behaviorData[index];
                  return _buildBehaviorItem(data);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBehaviorItem(Map<String, dynamic> data) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                data['behavior'],
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Colors.blue[900],
                ),
              ),
              Text(
                '${data['percentage']}%',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[900],
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Stack(
            children: [
              Container(
                height: 8,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              Container(
                height: 8,
                width: (MediaQuery.of(context).size.width - 64) * data['percentage'] / 100,
                decoration: BoxDecoration(
                  color: data['color'],
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRiskChart() {
    return Card(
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
            Container(
              height: 300,
              child: ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                itemCount: _riskData.length,
                itemBuilder: (context, index) {
                  final data = _riskData[index];
                  return _buildRiskItem(data);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRiskItem(Map<String, dynamic> data) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: data['color'],
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data['level'],
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.blue[900],
                  ),
                ),
                SizedBox(height: 4),
                Stack(
                  children: [
                    Container(
                      height: 8,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    Container(
                      height: 8,
                      width: (MediaQuery.of(context).size.width - 120) * data['percentage'] / 100,
                      decoration: BoxDecoration(
                        color: data['color'],
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(width: 12),
          Text(
            '${data['percentage']}%',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.blue[900],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendChart() {
    return Card(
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
              'Trend Analysis Over Time',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blue[900],
              ),
            ),
            SizedBox(height: 16),
            Container(
              height: 300,
              child: ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                itemCount: _monthlyData.length,
                itemBuilder: (context, index) {
                  final data = _monthlyData[index];
                  return _buildTrendItem(data, index);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTrendItem(Map<String, dynamic> data, int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.blue[700],
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                data['month'],
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 10,
                ),
              ),
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.people, size: 14, color: Colors.blue[700]),
                    SizedBox(width: 4),
                    Text(
                      'Cases: ${data['cases']}',
                      style: TextStyle(
                        color: Colors.blue[900],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.medical_services, size: 14, color: Colors.green),
                    SizedBox(width: 4),
                    Text(
                      'Interventions: ${data['interventions']}',
                      style: TextStyle(
                        color: Colors.green[700],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: data['cases'] > 20 ? Colors.orange[100] : Colors.green[100],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              data['cases'] > 20 ? 'High' : 'Normal',
              style: TextStyle(
                color: data['cases'] > 20 ? Colors.orange[800] : Colors.green[800],
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKeyInsights() {
    return Card(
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
              'Key Insights & Recommendations',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blue[900],
              ),
            ),
            SizedBox(height: 16),
            _buildInsightItem(
              Icons.trending_up,
              'Trend Analysis',
              '23% increase in cases requiring immediate intervention compared to last period',
              Colors.green,
            ),
            _buildInsightItem(
              Icons.schedule,
              'Peak Hours',
              'Most alerts occur between 10 PM - 2 AM. Consider extending support hours.',
              Colors.orange,
            ),
            _buildInsightItem(
              Icons.group,
              'Demographic Insight',
              'Students aged 18-22 show highest risk factors. Focus outreach efforts.',
              Colors.blue,
            ),
            _buildInsightItem(
              Icons.flag,
              'Success Metrics',
              'Early intervention has 89% success rate in preventing escalation.',
              Colors.purple,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInsightItem(IconData icon, String title, String description, Color color) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[900],
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}