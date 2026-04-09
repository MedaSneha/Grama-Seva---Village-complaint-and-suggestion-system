import 'package:flutter/material.dart';

void main() {
  runApp(const GramaSeva());
}

// ─── DATA MODELS ────────────────────────────────────────────────────────────

enum ComplaintStatus { pending, inProgress, resolved }

enum ComplaintCategory { water, roads, electricity, sanitation, streetlights }

extension CategoryExt on ComplaintCategory {
  String get label {
    switch (this) {
      case ComplaintCategory.water:
        return 'Water';
      case ComplaintCategory.roads:
        return 'Roads';
      case ComplaintCategory.electricity:
        return 'Electricity';
      case ComplaintCategory.sanitation:
        return 'Sanitation';
      case ComplaintCategory.streetlights:
        return 'Street Lights';
    }
  }

  IconData get icon {
    switch (this) {
      case ComplaintCategory.water:
        return Icons.water_drop;
      case ComplaintCategory.roads:
        return Icons.add_road;
      case ComplaintCategory.electricity:
        return Icons.bolt;
      case ComplaintCategory.sanitation:
        return Icons.cleaning_services;
      case ComplaintCategory.streetlights:
        return Icons.light;
    }
  }

  Color get color {
    switch (this) {
      case ComplaintCategory.water:
        return const Color(0xFF29B6F6);
      case ComplaintCategory.roads:
        return const Color(0xFFFF7043);
      case ComplaintCategory.electricity:
        return const Color(0xFFFFCA28);
      case ComplaintCategory.sanitation:
        return const Color(0xFF66BB6A);
      case ComplaintCategory.streetlights:
        return const Color(0xFFAB47BC);
    }
  }
}

extension StatusExt on ComplaintStatus {
  String get label {
    switch (this) {
      case ComplaintStatus.pending:
        return 'Pending';
      case ComplaintStatus.inProgress:
        return 'In Progress';
      case ComplaintStatus.resolved:
        return 'Resolved';
    }
  }

  Color get color {
    switch (this) {
      case ComplaintStatus.pending:
        return const Color(0xFFFFB300);
      case ComplaintStatus.inProgress:
        return const Color(0xFF42A5F5);
      case ComplaintStatus.resolved:
        return const Color(0xFF66BB6A);
    }
  }

  IconData get icon {
    switch (this) {
      case ComplaintStatus.pending:
        return Icons.hourglass_empty;
      case ComplaintStatus.inProgress:
        return Icons.autorenew;
      case ComplaintStatus.resolved:
        return Icons.check_circle;
    }
  }
}

class Complaint {
  final String id;
  final String type;
  final String title;
  final ComplaintCategory category;
  final String description;
  final String location;
  final String name;
  final String phone;
  final bool isHighPriority;
  ComplaintStatus status;
  int assignedWorkers;
  String assignedLocation;

  Complaint({
    required this.id,
    required this.type,
    required this.title,
    required this.category,
    required this.description,
    required this.location,
    required this.name,
    required this.phone,
    this.isHighPriority = false,
    this.status = ComplaintStatus.pending,
    this.assignedWorkers = 0,
    this.assignedLocation = '',
  });
}

// ─── APP STATE ───────────────────────────────────────────────────────────────

class AppState extends ChangeNotifier {
  final List<Complaint> complaints = [
    Complaint(
      id: 'C001',
      type: 'complaint',
      title: 'Water supply disruption in main street',
      category: ComplaintCategory.water,
      description: 'No water supply for the past 3 days. Residents are severely affected.',
      location: 'Main Street, Ward 4',
      name: 'Ravi Kumar',
      phone: '9876543210',
      isHighPriority: true,
      status: ComplaintStatus.inProgress,
      assignedWorkers: 3,
      assignedLocation: 'Main Street Pump Station',
    ),
    Complaint(
      id: 'C002',
      type: 'complaint',
      title: 'Pothole on market road causing accidents',
      category: ComplaintCategory.roads,
      description: 'Large pothole near the vegetable market causing accidents every day.',
      location: 'Market Road, Ward 2',
      name: 'Lakshmi Devi',
      phone: '9988776655',
      isHighPriority: true,
      status: ComplaintStatus.pending,
    ),
    Complaint(
      id: 'C003',
      type: 'suggestion',
      title: 'Install solar street lights in Colony',
      category: ComplaintCategory.streetlights,
      description: 'Suggest installing solar-powered LED street lights for energy efficiency.',
      location: 'New Colony, Ward 7',
      name: 'Suresh Babu',
      phone: '9123456789',
      status: ComplaintStatus.resolved,
      assignedWorkers: 5,
    ),
    Complaint(
      id: 'C004',
      type: 'complaint',
      title: 'Power outage every evening',
      category: ComplaintCategory.electricity,
      description: 'Electricity goes off every day from 6 PM to 9 PM. Very inconvenient.',
      location: 'Gandhi Nagar, Ward 5',
      name: 'Priya Shankar',
      phone: '9000011111',
      status: ComplaintStatus.pending,
    ),
  ];

  void addComplaint(Complaint c) {
    complaints.insert(0, c);
    notifyListeners();
  }

  void updateStatus(String id, ComplaintStatus status) {
    final idx = complaints.indexWhere((c) => c.id == id);
    if (idx != -1) {
      complaints[idx].status = status;
      notifyListeners();
    }
  }

  void assignWorkers(String id, int workers, String location) {
    final idx = complaints.indexWhere((c) => c.id == id);
    if (idx != -1) {
      complaints[idx].assignedWorkers = workers;
      complaints[idx].assignedLocation = location;
      notifyListeners();
    }
  }

  int get total => complaints.length;
  int get pending => complaints.where((c) => c.status == ComplaintStatus.pending).length;
  int get resolved => complaints.where((c) => c.status == ComplaintStatus.resolved).length;
  int get highPriority => complaints.where((c) => c.isHighPriority).length;
}

// ─── MAIN APP ────────────────────────────────────────────────────────────────

class GramaSeva extends StatelessWidget {
  const GramaSeva({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppState(),
      child: MaterialApp(
        title: 'Grama Seva',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF1B5E20),
            primary: const Color(0xFF2E7D32),
          ),
          fontFamily: 'Roboto',
          useMaterial3: true,
        ),
        home: const SplashScreen(),
      ),
    );
  }
}

// ─── PROVIDER (simplified inline) ───────────────────────────────────────────

class ChangeNotifierProvider<T extends ChangeNotifier> extends StatefulWidget {
  final T Function(BuildContext) create;
  final Widget child;

  const ChangeNotifierProvider({
    super.key,
    required this.create,
    required this.child,
  });

  @override
  State<ChangeNotifierProvider<T>> createState() =>
      _ChangeNotifierProviderState<T>();

  static T of<T extends ChangeNotifier>(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<_InheritedProvider<T>>()!
        .notifier;
  }
}

class _ChangeNotifierProviderState<T extends ChangeNotifier>
    extends State<ChangeNotifierProvider<T>> {
  late T notifier;

  @override
  void initState() {
    super.initState();
    notifier = widget.create(context);
    notifier.addListener(_rebuild);
  }

  void _rebuild() => setState(() {});

  @override
  void dispose() {
    notifier.removeListener(_rebuild);
    notifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _InheritedProvider<T>(notifier: notifier, child: widget.child);
  }
}

class _InheritedProvider<T extends ChangeNotifier> extends InheritedWidget {
  final T notifier;

  const _InheritedProvider({required this.notifier, required super.child});

  @override
  bool updateShouldNotify(_InheritedProvider<T> old) => true;
}

// ─── SPLASH SCREEN ──────────────────────────────────────────────────────────

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fadeAnim;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800));
    _fadeAnim = CurvedAnimation(parent: _ctrl, curve: Curves.easeIn);
    _scaleAnim = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut),
    );
    _ctrl.forward();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainShell()));
      }
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1B5E20),
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnim,
          child: ScaleTransition(
            scale: _scaleAnim,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.account_balance, size: 60, color: Color(0xFF2E7D32)),
                ),
                const SizedBox(height: 28),
                const Text(
                  'గ్రామ సేవ',
                  style: TextStyle(fontSize: 22, color: Colors.white70, fontWeight: FontWeight.w300, letterSpacing: 4),
                ),
                const SizedBox(height: 6),
                const Text(
                  'GRAMA SEVA',
                  style: TextStyle(fontSize: 48, color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 3, height: 1.0),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Village Complaint & Suggestion System',
                    style: TextStyle(fontSize: 13, color: Colors.white, letterSpacing: 1),
                  ),
                ),
                const SizedBox(height: 48),
                const SizedBox(
                  width: 36,
                  height: 36,
                  child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── MAIN SHELL ──────────────────────────────────────────────────────────────

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  void navigateTo(int index) => setState(() => _currentIndex = index);

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      HomePage(onNavigate: navigateTo),
      const SubmitPage(),
      const AllComplaintsPage(),
      const AdminPage(),
    ];

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: pages),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 12,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFF2E7D32),
          unselectedItemColor: Colors.grey,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 11),
          unselectedLabelStyle: const TextStyle(fontSize: 11),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Submit'),
            BottomNavigationBarItem(icon: Icon(Icons.list_alt_outlined), activeIcon: Icon(Icons.list_alt), label: 'All Complaints'),
            BottomNavigationBarItem(icon: Icon(Icons.admin_panel_settings_outlined), activeIcon: Icon(Icons.admin_panel_settings), label: 'Admin'),
          ],
        ),
      ),
    );
  }
}

// ─── HOME PAGE ───────────────────────────────────────────────────────────────

class HomePage extends StatelessWidget {
  final void Function(int) onNavigate;
  const HomePage({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final state = ChangeNotifierProvider.of<AppState>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF1F8E9),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 180,
            pinned: true,
            backgroundColor: const Color(0xFF2E7D32),
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: const Text(
                'GRAMA SEVA',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 2),
              ),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF1B5E20), Color(0xFF388E3C)],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: -20, top: -20,
                      child: Container(
                        width: 150, height: 150,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.06),
                        ),
                      ),
                    ),
                    Positioned(
                      left: -30, bottom: -30,
                      child: Container(
                        width: 120, height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.06),
                        ),
                      ),
                    ),
                    const Align(
                      alignment: Alignment.topCenter,
                      child: Padding(
                        padding: EdgeInsets.only(top: 50),
                        child: Icon(Icons.account_balance, size: 44, color: Colors.white30),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(color: const Color(0xFF2E7D32), borderRadius: BorderRadius.circular(16)),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Village Complaint & Suggestion System',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
                        SizedBox(height: 4),
                        Text('Raise your voice. We listen.', style: TextStyle(fontSize: 12, color: Colors.white70)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      _StatCard(label: 'Total', value: state.total.toString(), icon: Icons.bar_chart, color: const Color(0xFF1565C0)),
                      const SizedBox(width: 10),
                      _StatCard(label: 'Pending', value: state.pending.toString(), icon: Icons.hourglass_empty, color: const Color(0xFFE65100)),
                      const SizedBox(width: 10),
                      _StatCard(label: 'Resolved', value: state.resolved.toString(), icon: Icons.check_circle, color: const Color(0xFF2E7D32)),
                      const SizedBox(width: 10),
                      _StatCard(label: 'High Priority', value: state.highPriority.toString(), icon: Icons.priority_high, color: const Color(0xFFC62828)),
                    ],
                  ),
                  const SizedBox(height: 22),
                  const Text('Quick Actions', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF1B5E20))),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(child: _ActionCard(icon: Icons.edit_note, label: 'Submit\nComplaint', color: const Color(0xFF2E7D32), onTap: () => onNavigate(1))),
                      const SizedBox(width: 12),
                      Expanded(child: _ActionCard(icon: Icons.list_alt, label: 'View\nComplaints', color: const Color(0xFF1565C0), onTap: () => onNavigate(2))),
                      const SizedBox(width: 12),
                      Expanded(child: _ActionCard(icon: Icons.admin_panel_settings, label: 'Admin\nPanel', color: const Color(0xFF6A1B9A), onTap: () => onNavigate(3))),
                    ],
                  ),
                  const SizedBox(height: 22),
                  const Text('Recent Complaints', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF1B5E20))),
                  const SizedBox(height: 10),
                  ...state.complaints.take(3).map((c) => _RecentComplaintTile(complaint: c)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label, value;
  final IconData icon;
  final Color color;

  const _StatCard({required this.label, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: color.withValues(alpha: 0.15), blurRadius: 8, offset: const Offset(0, 3))],
          border: Border(left: BorderSide(color: color, width: 3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 4),
            Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: color)),
            Text(label, style: const TextStyle(fontSize: 10, color: Colors.black54), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionCard({required this.icon, required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [color, color.withValues(alpha: 0.75)],
          ),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [BoxShadow(color: color.withValues(alpha: 0.35), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.white, size: 28),
            const SizedBox(height: 8),
            Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}

class _RecentComplaintTile extends StatelessWidget {
  final Complaint complaint;
  const _RecentComplaintTile({required this.complaint});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(
              color: complaint.category.color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(complaint.category.icon, color: complaint.category.color, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (complaint.isHighPriority)
                      Container(
                        margin: const EdgeInsets.only(right: 6),
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(color: Colors.red.shade100, borderRadius: BorderRadius.circular(4)),
                        child: const Text('🔴 HIGH', style: TextStyle(fontSize: 9, color: Colors.red, fontWeight: FontWeight.w700)),
                      ),
                    Expanded(
                      child: Text(complaint.title,
                          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text('${complaint.category.label} • ${complaint.location}',
                    style: const TextStyle(fontSize: 11, color: Colors.black54),
                    maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: complaint.status.color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(complaint.status.label,
                style: TextStyle(fontSize: 10, color: complaint.status.color, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}

// ─── SUBMIT PAGE ─────────────────────────────────────────────────────────────

class SubmitPage extends StatefulWidget {
  const SubmitPage({super.key});

  @override
  State<SubmitPage> createState() => _SubmitPageState();
}

class _SubmitPageState extends State<SubmitPage> {
  String _type = 'complaint';
  ComplaintCategory _category = ComplaintCategory.water;
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _locationCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  bool _isHighPriority = false;
  bool _submitted = false;
  String? _photoName;

  void _submit() {
    if (_titleCtrl.text.isEmpty || _descCtrl.text.isEmpty || _nameCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all required fields'), backgroundColor: Colors.red),
      );
      return;
    }
    final state = ChangeNotifierProvider.of<AppState>(context);
    final id = 'C${(state.complaints.length + 1).toString().padLeft(3, '0')}';
    state.addComplaint(Complaint(
      id: id, type: _type, title: _titleCtrl.text,
      category: _category, description: _descCtrl.text,
      location: _locationCtrl.text, name: _nameCtrl.text,
      phone: _phoneCtrl.text, isHighPriority: _isHighPriority,
    ));
    setState(() => _submitted = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _submitted = false;
          _titleCtrl.clear(); _descCtrl.clear(); _locationCtrl.clear();
          _nameCtrl.clear(); _phoneCtrl.clear();
          _photoName = null; _isHighPriority = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8E9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),
        title: const Text('GRAMA SEVA',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 2)),
        centerTitle: true,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(28),
          child: Padding(
            padding: EdgeInsets.only(bottom: 8),
            child: Text('👤  Submit Complaint / Suggestion', style: TextStyle(color: Colors.white70, fontSize: 13)),
          ),
        ),
      ),
      body: _submitted
          ? const _SuccessView()
          : SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SectionLabel('Type'),
            Row(
              children: [
                _TypeChip(label: '🚨 Complaint', selected: _type == 'complaint', onTap: () => setState(() => _type = 'complaint')),
                const SizedBox(width: 12),
                _TypeChip(label: '💡 Suggestion', selected: _type == 'suggestion', onTap: () => setState(() => _type = 'suggestion')),
              ],
            ),
            const SizedBox(height: 16),
            _SectionLabel('Title – Brief of the Issue *'),
            _InputField(controller: _titleCtrl, hint: 'e.g. No water supply in our street', icon: Icons.title),
            const SizedBox(height: 14),
            _SectionLabel('Category *'),
            _CategoryDropdown(value: _category, onChanged: (v) => setState(() => _category = v!)),
            const SizedBox(height: 14),
            _SectionLabel('Description *'),
            _InputField(controller: _descCtrl, hint: 'Describe the issue in detail...', icon: Icons.description, maxLines: 4),
            const SizedBox(height: 14),
            _SectionLabel('Location'),
            _InputField(controller: _locationCtrl, hint: 'Street, Ward, Area...', icon: Icons.location_on),
            const SizedBox(height: 14),
            _SectionLabel('Your Name *'),
            _InputField(controller: _nameCtrl, hint: 'Full Name', icon: Icons.person),
            const SizedBox(height: 14),
            _SectionLabel('Phone Number'),
            _InputField(controller: _phoneCtrl, hint: '10-digit mobile number', icon: Icons.phone, keyboardType: TextInputType.phone),
            const SizedBox(height: 14),
            _SectionLabel('Photo Upload (Proof)'),
            GestureDetector(
              onTap: () => setState(() => _photoName = 'photo_${DateTime.now().millisecondsSinceEpoch}.jpg'),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _photoName != null ? const Color(0xFF2E7D32) : Colors.grey.shade300,
                    width: 1.5,
                  ),
                ),
                child: _photoName != null
                    ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.check_circle, color: Color(0xFF2E7D32)),
                    const SizedBox(width: 8),
                    Flexible(child: Text(_photoName!, style: const TextStyle(color: Color(0xFF2E7D32), fontWeight: FontWeight.w600))),
                  ],
                )
                    : Column(
                  children: [
                    Icon(Icons.camera_alt_outlined, size: 36, color: Colors.grey.shade400),
                    const SizedBox(height: 8),
                    const Text('Tap to upload photo', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.red.shade200),
              ),
              child: Row(
                children: [
                  const Icon(Icons.priority_high, color: Colors.red),
                  const SizedBox(width: 10),
                  const Expanded(child: Text('Mark as High Priority', style: TextStyle(fontWeight: FontWeight.w600))),
                  Switch(value: _isHighPriority, activeColor: Colors.red, onChanged: (v) => setState(() => _isHighPriority = v)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.send, color: Colors.white),
                label: const Text('SUBMIT COMPLAINT',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: 1)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E7D32),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  elevation: 4,
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _SuccessView extends StatelessWidget {
  const _SuccessView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check_circle, color: Color(0xFF2E7D32), size: 80),
          SizedBox(height: 16),
          Text('Complaint Submitted!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xFF1B5E20))),
          SizedBox(height: 8),
          Text('Your complaint has been registered.\nWe will look into it soon.',
              textAlign: TextAlign.center, style: TextStyle(color: Colors.black54)),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF1B5E20))),
    );
  }
}

class _InputField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final int maxLines;
  final TextInputType keyboardType;

  const _InputField({
    required this.controller,
    required this.hint,
    required this.icon,
    this.maxLines = 1,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon, color: const Color(0xFF2E7D32)),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFF2E7D32), width: 2)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      ),
    );
  }
}

class _TypeChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _TypeChip({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF2E7D32) : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: selected ? const Color(0xFF2E7D32) : Colors.grey.shade300),
          boxShadow: selected
              ? [BoxShadow(color: const Color(0xFF2E7D32).withValues(alpha: 0.3), blurRadius: 8, offset: const Offset(0, 3))]
              : [],
        ),
        child: Text(label, style: TextStyle(fontWeight: FontWeight.w700, color: selected ? Colors.white : Colors.black54)),
      ),
    );
  }
}

class _CategoryDropdown extends StatelessWidget {
  final ComplaintCategory value;
  final ValueChanged<ComplaintCategory?> onChanged;

  const _CategoryDropdown({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<ComplaintCategory>(
          value: value,
          isExpanded: true,
          onChanged: onChanged,
          items: ComplaintCategory.values.map((cat) {
            return DropdownMenuItem(
              value: cat,
              child: Row(children: [Icon(cat.icon, color: cat.color, size: 20), const SizedBox(width: 10), Text(cat.label)]),
            );
          }).toList(),
        ),
      ),
    );
  }
}

// ─── ALL COMPLAINTS PAGE ──────────────────────────────────────────────────────

class AllComplaintsPage extends StatefulWidget {
  const AllComplaintsPage({super.key});

  @override
  State<AllComplaintsPage> createState() => _AllComplaintsPageState();
}

class _AllComplaintsPageState extends State<AllComplaintsPage> {
  ComplaintCategory? _filterCategory;

  @override
  Widget build(BuildContext context) {
    final state = ChangeNotifierProvider.of<AppState>(context);
    final filtered = _filterCategory == null
        ? state.complaints
        : state.complaints.where((c) => c.category == _filterCategory).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF1F8E9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),
        title: const Text('GRAMA SEVA',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 2)),
        centerTitle: true,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(28),
          child: Padding(
            padding: EdgeInsets.only(bottom: 8),
            child: Text('📝  All Complaints', style: TextStyle(color: Colors.white70, fontSize: 13)),
          ),
        ),
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  _FilterChip(label: 'All', selected: _filterCategory == null, onTap: () => setState(() => _filterCategory = null)),
                  ...ComplaintCategory.values.map((cat) => _FilterChip(
                    label: cat.label, icon: cat.icon, color: cat.color,
                    selected: _filterCategory == cat,
                    onTap: () => setState(() => _filterCategory = cat),
                  )),
                ],
              ),
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? const Center(child: Text('No complaints in this category', style: TextStyle(color: Colors.black38)))
                : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filtered.length,
              itemBuilder: (_, i) => _ComplaintCard(complaint: filtered[i]),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final IconData? icon;
  final Color? color;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({required this.label, this.icon, this.color, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? (color ?? const Color(0xFF2E7D32)) : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? (color ?? const Color(0xFF2E7D32)) : Colors.grey.shade300),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 14, color: selected ? Colors.white : (color ?? Colors.grey)),
              const SizedBox(width: 5),
            ],
            Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: selected ? Colors.white : Colors.black54)),
          ],
        ),
      ),
    );
  }
}

class _ComplaintCard extends StatelessWidget {
  final Complaint complaint;
  const _ComplaintCard({required this.complaint});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 10, offset: const Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: complaint.category.color.withValues(alpha: 0.08),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
            ),
            child: Row(
              children: [
                Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                    color: complaint.category.color.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(complaint.category.icon, color: complaint.category.color, size: 22),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          if (complaint.isHighPriority)
                            Container(
                              margin: const EdgeInsets.only(right: 6),
                              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                              decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(4)),
                              child: const Text('HIGH', style: TextStyle(fontSize: 9, color: Colors.white, fontWeight: FontWeight.w800)),
                            ),
                          Text(
                            complaint.type == 'suggestion' ? '💡 Suggestion' : '🚨 Complaint',
                            style: TextStyle(fontSize: 10, color: complaint.type == 'suggestion' ? Colors.amber.shade700 : Colors.red, fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                      Text(complaint.category.label, style: TextStyle(fontSize: 11, color: complaint.category.color, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: complaint.status.color.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(complaint.status.icon, color: complaint.status.color, size: 12),
                      const SizedBox(width: 4),
                      Text(complaint.status.label, style: TextStyle(fontSize: 10, color: complaint.status.color, fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(complaint.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: Colors.black87)),
                const SizedBox(height: 6),
                Text(complaint.description, style: const TextStyle(fontSize: 13, color: Colors.black54, height: 1.4)),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 12,
                  children: [
                    _InfoChip(icon: Icons.location_on, label: complaint.location),
                    _InfoChip(icon: Icons.person, label: complaint.name),
                    if (complaint.phone.isNotEmpty) _InfoChip(icon: Icons.phone, label: complaint.phone),
                  ],
                ),
                if (complaint.assignedWorkers > 0) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(8)),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.engineering, size: 14, color: Color(0xFF2E7D32)),
                        const SizedBox(width: 6),
                        Text('${complaint.assignedWorkers} workers assigned',
                            style: const TextStyle(fontSize: 11, color: Color(0xFF2E7D32), fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 10),
                Container(
                  height: 70,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.photo, color: Colors.grey.shade400, size: 22),
                      const SizedBox(width: 8),
                      Text('Proof Photo', style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
                    ],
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

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: Colors.grey),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
      ],
    );
  }
}

// ─── ADMIN PAGE ───────────────────────────────────────────────────────────────

class AdminPage extends StatefulWidget {
  const AdminPage({super.key});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  ComplaintStatus? _filterStatus;

  void _showAssignDialog(BuildContext context, Complaint complaint) {
    final state = ChangeNotifierProvider.of<AppState>(context);
    int workers = complaint.assignedWorkers;
    final locationCtrl = TextEditingController(text: complaint.assignedLocation);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.engineering, color: Color(0xFF2E7D32)),
            SizedBox(width: 8),
            Text('Assign Workers', style: TextStyle(fontWeight: FontWeight.w700)),
          ],
        ),
        content: StatefulBuilder(
          builder: (ctx2, setLocal) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(complaint.title, style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black54, fontSize: 13)),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove_circle_outline),
                    color: Colors.red,
                    onPressed: () { if (workers > 0) setLocal(() => workers--); },
                  ),
                  Container(
                    width: 52, height: 52,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2E7D32).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text('$workers',
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Color(0xFF2E7D32))),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add_circle_outline),
                    color: const Color(0xFF2E7D32),
                    onPressed: () => setLocal(() => workers++),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: locationCtrl,
                decoration: InputDecoration(
                  labelText: 'Issue Location',
                  prefixIcon: const Icon(Icons.location_on),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              state.assignWorkers(complaint.id, workers, locationCtrl.text);
              Navigator.pop(ctx);
            },
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2E7D32)),
            child: const Text('Assign', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ChangeNotifierProvider.of<AppState>(context);
    final filtered = _filterStatus == null
        ? state.complaints
        : state.complaints.where((c) => c.status == _filterStatus).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF1F8E9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),
        title: const Text('GRAMA SEVA',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 2)),
        centerTitle: true,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(28),
          child: Padding(
            padding: EdgeInsets.only(bottom: 8),
            child: Text('🧑‍💼  Admin Panel', style: TextStyle(color: Colors.white70, fontSize: 13)),
          ),
        ),
      ),
      body: Column(
        children: [
          Container(
            color: const Color(0xFF1B5E20),
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 14),
            child: Row(
              children: [
                _AdminStat('Total', '${state.total}', Icons.bar_chart),
                _AdminStat('Pending', '${state.pending}', Icons.pending_actions),
                _AdminStat('Resolved', '${state.resolved}', Icons.check_circle),
                _AdminStat('High Priority', '${state.highPriority}', Icons.warning),
              ],
            ),
          ),
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  _FilterChip(label: 'All', selected: _filterStatus == null, onTap: () => setState(() => _filterStatus = null)),
                  ...ComplaintStatus.values.map((s) => _FilterChip(
                    label: s.label, icon: s.icon, color: s.color,
                    selected: _filterStatus == s,
                    onTap: () => setState(() => _filterStatus = s),
                  )),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filtered.length,
              itemBuilder: (_, i) => _AdminComplaintCard(
                complaint: filtered[i],
                onAssign: () => _showAssignDialog(context, filtered[i]),
                onStatusChange: (s) => state.updateStatus(filtered[i].id, s!),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AdminStat extends StatelessWidget {
  final String label, value;
  final IconData icon;

  const _AdminStat(this.label, this.value, this.icon);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: Colors.white70, size: 18),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.white)),
          Text(label, style: const TextStyle(fontSize: 9, color: Colors.white54), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _AdminComplaintCard extends StatelessWidget {
  final Complaint complaint;
  final VoidCallback onAssign;
  final ValueChanged<ComplaintStatus?> onStatusChange;

  const _AdminComplaintCard({required this.complaint, required this.onAssign, required this.onStatusChange});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.07), blurRadius: 10, offset: const Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: complaint.category.color.withValues(alpha: 0.1),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
            ),
            child: Row(
              children: [
                Icon(complaint.category.icon, color: complaint.category.color, size: 20),
                const SizedBox(width: 8),
                Expanded(child: Text(complaint.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14), maxLines: 2)),
                if (complaint.isHighPriority) const Icon(Icons.priority_high, color: Colors.red, size: 18),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.person, size: 14, color: Colors.grey),
                    const SizedBox(width: 5),
                    Text(complaint.name, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    const SizedBox(width: 12),
                    const Icon(Icons.location_on, size: 14, color: Colors.grey),
                    const SizedBox(width: 5),
                    Expanded(child: Text(complaint.location, style: const TextStyle(fontSize: 12, color: Colors.grey), maxLines: 1, overflow: TextOverflow.ellipsis)),
                  ],
                ),
                const SizedBox(height: 10),
                const Text('Change Status:', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: Colors.black54)),
                const SizedBox(height: 6),
                Row(
                  children: ComplaintStatus.values.map((s) {
                    final selected = complaint.status == s;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: GestureDetector(
                        onTap: () => onStatusChange(s),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: selected ? s.color : s.color.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: s.color, width: selected ? 2 : 1),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(s.icon, size: 12, color: selected ? Colors.white : s.color),
                              const SizedBox(width: 4),
                              Text(s.label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: selected ? Colors.white : s.color)),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: onAssign,
                    icon: const Icon(Icons.engineering, size: 18, color: Color(0xFF2E7D32)),
                    label: Text(
                      complaint.assignedWorkers > 0 ? '${complaint.assignedWorkers} Workers Assigned – Edit' : 'Assign Workers',
                      style: const TextStyle(color: Color(0xFF2E7D32), fontWeight: FontWeight.w700, fontSize: 13),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF2E7D32)),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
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