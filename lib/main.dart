import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

void main() {
  runApp(const CompostAcceleratorApp());
}

class CompostAcceleratorApp extends StatelessWidget {
  const CompostAcceleratorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Compost Accelerator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF1E293B),
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        cardColor: const Color(0xFF1E293B),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF3B82F6),
          secondary: Color(0xFF10B981),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

// --- Login Screen ---
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
            radius: 1.5,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                const Text(
                  'IoT Compost Accelerator',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                const Text(
                  'Build Your Skills With Compost Intelligence',
                  style: TextStyle(fontSize: 18, color: Colors.blueAccent),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                Container(
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 10,
                      )
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Welcome!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                      const Text('Please login to your account.', style: TextStyle(color: Colors.grey)),
                      const SizedBox(height: 30),
                      const TextField(
                        decoration: InputDecoration(
                          labelText: 'Email or username',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const TextField(
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          border: OutlineInputBorder(),
                          suffixIcon: Icon(Icons.visibility_off),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(onPressed: () {}, child: const Text('Forgot Password?')),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => const MainNavigationShell()),
                            );
                          },
                          child: const Text('Login'),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Don't have an account?"),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const SignupScreen()),
                              );
                            },
                            child: const Text('Sign up'),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// --- Sign-up Screen ---
class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign Up'), backgroundColor: Colors.transparent, elevation: 0),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const TextField(decoration: InputDecoration(labelText: 'Full Name', border: OutlineInputBorder())),
            const SizedBox(height: 15),
            const TextField(decoration: InputDecoration(labelText: 'Email', border: OutlineInputBorder())),
            const SizedBox(height: 15),
            const TextField(obscureText: true, decoration: InputDecoration(labelText: 'Password', border: OutlineInputBorder())),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Account created successfully!'), backgroundColor: Colors.green),
                  );
                  Navigator.pop(context);
                },
                child: const Text('Register'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- Main Shell with Drawer ---
class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({super.key});

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const DashboardScreen(),
    const MonitoringScreen(),
    const ReportsScreen(),
    const NotificationsScreen(),
    const SettingsScreen(),
  ];

  final List<String> _titles = [
    'Dashboard',
    'Monitoring',
    'Reports',
    'Notifications',
    'Settings',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.person)),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF1E293B)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(backgroundColor: Colors.blueAccent, radius: 30, child: Icon(Icons.eco, color: Colors.white)),
                  SizedBox(height: 10),
                  Text('Compost Accelerator', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            _buildDrawerItem(0, Icons.dashboard, 'Dashboard'),
            _buildDrawerItem(1, Icons.monitor_heart, 'Monitoring'),
            _buildDrawerItem(2, Icons.bar_chart, 'Reports'),
            _buildDrawerItem(3, Icons.notifications, 'Notifications'),
            _buildDrawerItem(4, Icons.settings, 'Settings'),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginScreen())),
            ),
          ],
        ),
      ),
      body: _screens[_selectedIndex],
    );
  }

  Widget _buildDrawerItem(int index, IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: _selectedIndex == index ? Colors.blueAccent : null),
      title: Text(title, style: TextStyle(color: _selectedIndex == index ? Colors.blueAccent : null)),
      selected: _selectedIndex == index,
      onTap: () {
        setState(() => _selectedIndex = index);
        Navigator.pop(context);
      },
    );
  }
}

// --- Dashboard Screen ---
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Sensor Monitoring and Live System Status', style: TextStyle(color: Colors.grey)),
                  Text('Dashboard', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                ],
              ),
              Chip(
                label: const Text('Online'),
                backgroundColor: Colors.green.withOpacity(0.2),
                avatar: const CircleAvatar(backgroundColor: Colors.green, radius: 4),
              ),
            ],
          ),
          const SizedBox(height: 20),
          GridView.count(
            crossAxisCount: MediaQuery.of(context).size.width > 600 ? 4 : 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            children: [
              _buildSensorCard('Temp', 'Temperature', '29.2 °C', 'Low', Colors.blue),
              _buildSensorCard('H2O', 'Moisture', '37.7 %', 'Low', Colors.blue),
              _buildSensorCard('Gas', 'Gas Level', '1447.9 index', 'High', Colors.red),
              _buildSensorCard('RH', 'Humidity', '69.5 %', 'Optimal', Colors.green),
            ],
          ),
          const SizedBox(height: 20),
          _buildActuatorSection(),
        ],
      ),
    );
  }

  Widget _buildSensorCard(String short, String name, String value, String status, Color statusColor) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(short, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(name, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            const Spacer(),
            Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(color: statusColor.withOpacity(0.2), borderRadius: BorderRadius.circular(4)),
              child: Text(status, style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 10)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActuatorSection() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _buildSimpleCard('Fan', 'OFF', 'Triggered when gas > 1199')),
            const SizedBox(width: 16),
            Expanded(child: _buildSimpleCard('Water Spray', 'Cooldown', 'Triggered when moisture < 50%')),
          ],
        ),
        const SizedBox(height: 16),
        _buildSimpleCard('Latest Actuator Activity', 'WATER_SPRAY', 'MOISTURE value 37.7 crossed threshold 50'),
      ],
    );
  }

  Widget _buildSimpleCard(String title, String status, String sub) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(status, style: const TextStyle(fontSize: 18, color: Colors.blueAccent)),
            const SizedBox(height: 8),
            Text(sub, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

// --- Monitoring Screen ---
class MonitoringScreen extends StatelessWidget {
  const MonitoringScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ListView(
        children: const [
          ListTile(title: Text('Temperature'), trailing: Text('32.5 °C'), subtitle: Text('Stable')),
          ListTile(title: Text('Moisture'), trailing: Text('45.0 %'), subtitle: Text('Normal')),
          ListTile(title: Text('pH Level'), trailing: Text('6.8'), subtitle: Text('Optimal')),
        ],
      ),
    );
  }
}

// --- Reports Screen ---
class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          const Text('Weekly Compost Progress', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          SizedBox(
            height: 200,
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: false),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: true),
                lineBarsData: [
                  LineChartBarData(
                    spots: const [FlSpot(0, 3), FlSpot(1, 1), FlSpot(2, 4), FlSpot(3, 3), FlSpot(4, 5)],
                    isCurved: true,
                    color: Colors.blue,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 40),
          const Expanded(
            child: SingleChildScrollView(
              child: Text('Summary Report:\n\n'
                  '1. Average Temperature: 30.5°C\n'
                  '2. Average Moisture: 42%\n'
                  '3. Efficiency Increase: 12%\n'
                  '4. Alerts this week: 3'),
            ),
          )
        ],
      ),
    );
  }
}

// --- Notifications Screen ---
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        ListTile(
          leading: Icon(Icons.warning, color: Colors.orange),
          title: Text('High Gas Level Detected'),
          subtitle: Text('10:08 AM - Fan has been activated.'),
        ),
        ListTile(
          leading: Icon(Icons.info, color: Colors.blue),
          title: Text('System Update Successful'),
          subtitle: Text('Yesterday - Version 1.0.1 is now live.'),
        ),
        ListTile(
          leading: Icon(Icons.water_drop, color: Colors.blue),
          title: Text('Moisture Below Threshold'),
          subtitle: Text('Yesterday - Water spray initiated.'),
        ),
      ],
    );
  }
}

// --- Settings Screen ---
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        SwitchListTile(value: true, onChanged: (v) {}, title: const Text('Notifications')),
        SwitchListTile(value: false, onChanged: (v) {}, title: const Text('Dark Mode')),
        ListTile(title: const Text('Account Profile'), trailing: const Icon(Icons.chevron_right), onTap: () {}),
        ListTile(title: const Text('Sensor Calibration'), trailing: const Icon(Icons.chevron_right), onTap: () {}),
        ListTile(title: const Text('About App'), subtitle: const Text('v1.0.0'), onTap: () {}),
      ],
    );
  }
}
