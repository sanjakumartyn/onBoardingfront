import 'package:flutter/material.dart';

class Application {
  final String id;
  final String applicantName;
  final String email;
  final String userType;
  final String procurement;
  final String finance;
  final String legal;
  final String sourceDept;

  Application({
    required this.id,
    required this.applicantName,
    required this.email,
    required this.userType,
    required this.procurement,
    required this.finance,
    required this.legal,
    required this.sourceDept,
  });
}

class StatusHub extends StatefulWidget {
  const StatusHub({Key? key}) : super(key: key);

  @override
  State<StatusHub> createState() => _StatusHubState();
}

class _StatusHubState extends State<StatusHub> {
  String filter = 'all';
  Application? selectedApp;

  final List<Application> mockApplications = [
    Application(
      id: 'APP-2026-001',
      applicantName: 'John Smith',
      email: 'john.smith@email.com',
      userType: 'individual',
      procurement: 'completed',
      finance: 'completed',
      legal: 'pending',
      sourceDept: 'Legal',
    ),
    Application(
      id: 'APP-2026-002',
      applicantName: 'TechCorp Industries',
      email: 'office@techcorp.com',
      userType: 'organization',
      procurement: 'pending',
      finance: 'pending',
      legal: 'pending',
      sourceDept: 'Procurement',
    ),
  ];

  String getOverallStatus(Application app) {
    if (app.procurement == 'completed' &&
        app.finance == 'completed' &&
        app.legal == 'completed') {
      return 'completed';
    }
    return 'pending';
  }

  List<Application> get filteredApplications {
    if (filter == 'all') return mockApplications;
    return mockApplications
        .where((app) => getOverallStatus(app) == filter)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Departmental Status & Administration',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF0070C0),
                ),
              ),
              Row(
                children: [
                  _buildFilterButton('All', 'all', Colors.blue),
                  const SizedBox(width: 8),
                  _buildFilterButton('Pending', 'pending', Colors.orange),
                  const SizedBox(width: 8),
                  _buildFilterButton('Completed', 'completed', Colors.green),
                ],
              )
            ],
          ),

          const SizedBox(height: 24),

          /// TABLE CARD
          Card(
            elevation: 4,
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minWidth: 1000),
                child: Column(
                  children: [
                    /// HEADER ROW
                    Container(
                      color: const Color(0xFF0070C0),
                      child: Table(
                        columnWidths: const {
                          0: FixedColumnWidth(120),
                          1: FlexColumnWidth(),
                          2: FixedColumnWidth(80),
                          3: FlexColumnWidth(),
                          4: FixedColumnWidth(100),
                          5: FixedColumnWidth(100),
                          6: FixedColumnWidth(100),
                          7: FixedColumnWidth(120),
                          8: FixedColumnWidth(110),
                        },
                        children: [
                          TableRow(
                            children: [
                              _buildHeader('ID'),
                              _buildHeader('Applicant'),
                              _buildHeader('Type'),
                              _buildHeader('Email'),
                              _buildHeader('Proc'),
                              _buildHeader('Fin'),
                              _buildHeader('Legal'),
                              _buildHeader('Dept'),
                              _buildHeader('Action'),
                            ],
                          )
                        ],
                      ),
                    ),

                    /// DATA ROWS
                    ...filteredApplications.asMap().entries.map((entry) {
                      final index = entry.key;
                      final app = entry.value;
                      final isIndividual = app.userType == 'individual';

                      return Container(
                        color: index.isEven
                            ? Colors.white
                            : const Color(0xFFFFF3B0),
                        child: Table(
                          columnWidths: const {
                            0: FixedColumnWidth(120),
                            1: FlexColumnWidth(),
                            2: FixedColumnWidth(80),
                            3: FlexColumnWidth(),
                            4: FixedColumnWidth(100),
                            5: FixedColumnWidth(100),
                            6: FixedColumnWidth(100),
                            7: FixedColumnWidth(120),
                            8: FixedColumnWidth(110),
                          },
                          children: [
                            TableRow(
                              children: [
                                _cell(app.id, bold: true),
                                _cell(app.applicantName),

                                /// ICON TYPE
                                Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Icon(
                                    isIndividual
                                        ? Icons.person
                                        : Icons.business,
                                    color: Colors.blue,
                                  ),
                                ),

                                /// EMAIL + ICON
                                Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Row(
                                    children: [
                                      Icon(
                                        isIndividual
                                            ? Icons.person
                                            : Icons.business,
                                        size: 16,
                                      ),
                                      const SizedBox(width: 6),
                                      Expanded(child: Text(app.email)),
                                    ],
                                  ),
                                ),

                                _status(app.procurement),
                                _status(app.finance),
                                _status(app.legal),
                                _cell(app.sourceDept),

                                Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: ElevatedButton.icon(
                                    onPressed: () {},
                                    icon: const Icon(Icons.visibility, size: 16),
                                    label: const Text("View"),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  /// UI HELPERS

  Widget _buildFilterButton(String text, String value, Color color) {
    final active = filter == value;
    return ElevatedButton(
      onPressed: () => setState(() => filter = value),
      style: ElevatedButton.styleFrom(
        backgroundColor: active ? color : Colors.white,
        foregroundColor: active ? Colors.white : color,
        side: BorderSide(color: color),
      ),
      child: Text(text),
    );
  }

  Widget _buildHeader(String text) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white),
      ),
    );
  }

  Widget _cell(String text, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Text(
        text,
        style: TextStyle(fontWeight: bold ? FontWeight.bold : null),
      ),
    );
  }

  Widget _status(String status) {
    final done = status == 'completed';
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: done ? Colors.green : Colors.orange,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          done ? "✓ Done" : "Pending",
          style: const TextStyle(color: Colors.white, fontSize: 12),
        ),
      ),
    );
  }
}