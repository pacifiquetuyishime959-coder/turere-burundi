import 'package:flutter/material.dart';
import 'data/turere_data.dart';

void main() {
  runApp(const TurereApp());
}

class TurereApp extends StatefulWidget {
  const TurereApp({super.key});

  @override
  State<TurereApp> createState() => _TurereAppState();
}

class _TurereAppState extends State<TurereApp> {
  bool _isKirundi = false;
  bool _entered = false;
  String _role = 'Travailleur social';
  final List<ChildCase> _cases = List.from(initialChildCases);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TURERE BURUNDI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
          primary: const Color(0xFF1565C0),
          secondary: const Color(0xFF2E7D32),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF4F7FB),
      ),
      home: !_entered
          ? TurereWelcomeScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onEnter: (role) {
                setState(() {
                  _role = role;
                  _entered = true;
                });
              },
            )
          : TurereMainShell(
              isKirundi: _isKirundi,
              role: _role,
              cases: _cases,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onAddCase: (c) => setState(() => _cases.insert(0, c)),
              onLogout: () => setState(() => _entered = false),
            ),
    );
  }
}

class TurereWelcomeScreen extends StatefulWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<String> onEnter;

  const TurereWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onEnter,
  });

  @override
  State<TurereWelcomeScreen> createState() => _TurereWelcomeScreenState();
}

class _TurereWelcomeScreenState extends State<TurereWelcomeScreen> {
  String _selectedRole = 'Travailleur social';

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final roles = [
      {'id': 'Volontaire autorisé', 'fr': '🤝 Volontaire autorisé', 'rn': '🤝 Umukorerabushake yemewe'},
      {'id': 'Travailleur social', 'fr': '🧑‍💼 Travailleur social', 'rn': '🧑‍💼 Umukozi w’imibano'},
      {'id': 'Organisation partenaire', 'fr': '🏥 Organisation partenaire', 'rn': '🏥 Ishirahamwe rikorana'},
    ];

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0D47A1), Color(0xFF2E7D32)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.shield_outlined, color: Colors.white, size: 34),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'TURERE BURUNDI',
                          style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? '« Buri mwana akwiye gukingirwa, iteka na kazoza keza. »'
                        : '« Chaque enfant mérite protection, dignité et un avenir. »',
                    style: const TextStyle(color: Colors.amberAccent, fontSize: 14.5, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? 'Prototype : Kumenyesha → Gusuzuma → Kurungika → Gukurikirana.'
                        : 'Prototype : Signaler → Évaluer → Orienter → Suivre (données de démo anonymisées).',
                    style: const TextStyle(color: Colors.white70, fontSize: 12.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? '1. Hitamwo ururimi' : '1. Choisir la langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => widget.onLanguageChanged(s.first),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? '2. Uruhara rwawe (Démo)' : '2. Choisir votre rôle (Démo)',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            ...roles.map((r) {
              final selected = _selectedRole == r['id'];
              return Card(
                color: selected ? const Color(0xFFE3F2FD) : Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: selected ? const BorderSide(color: Color(0xFF1565C0), width: 1.5) : BorderSide.none,
                ),
                child: ListTile(
                  title: Text(rn ? r['rn']! : r['fr']!, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                  trailing: selected ? const Icon(Icons.check_circle, color: Color(0xFF1565C0)) : null,
                  onTap: () => setState(() => _selectedRole = r['id']!),
                ),
              );
            }),
            const SizedBox(height: 20),
            SizedBox(
              height: 52,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1565C0),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.arrow_forward),
                label: Text(
                  rn ? 'Tangura' : 'Commencer',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                onPressed: () => widget.onEnter(_selectedRole),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TurereMainShell extends StatefulWidget {
  final bool isKirundi;
  final String role;
  final List<ChildCase> cases;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<ChildCase> onAddCase;
  final VoidCallback onLogout;

  const TurereMainShell({
    super.key,
    required this.isKirundi,
    required this.role,
    required this.cases,
    required this.onLanguageChanged,
    required this.onAddCase,
    required this.onLogout,
  });

  @override
  State<TurereMainShell> createState() => _TurereMainShellState();
}

class _TurereMainShellState extends State<TurereMainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      ConfidentialReportScreen(isKirundi: rn, cases: widget.cases, onAddCase: widget.onAddCase),
      CasesFollowUpScreen(isKirundi: rn, cases: widget.cases),
      PartnersOrientationScreen(isKirundi: rn),
      VolunteerGuideScreen(isKirundi: rn),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('TURERE BURUNDI', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Text(widget.role, style: const TextStyle(fontSize: 11, color: Colors.white70)),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.logout), onPressed: widget.onLogout),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF1565C0), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.assignment_late_outlined),
            selectedIcon: const Icon(Icons.assignment_late),
            label: rn ? 'Menyesha' : 'Signaler',
          ),
          NavigationDestination(
            icon: const Icon(Icons.folder_shared_outlined),
            selectedIcon: const Icon(Icons.folder_shared),
            label: rn ? 'Dossiers' : 'Suivre',
          ),
          NavigationDestination(
            icon: const Icon(Icons.hub_outlined),
            selectedIcon: const Icon(Icons.hub),
            label: rn ? 'Kurungika' : 'Orienter',
          ),
          NavigationDestination(
            icon: const Icon(Icons.menu_book_outlined),
            selectedIcon: const Icon(Icons.menu_book),
            label: rn ? 'Inyigisho' : 'Guide',
          ),
        ],
      ),
    );
  }
}

class ConfidentialReportScreen extends StatefulWidget {
  final bool isKirundi;
  final List<ChildCase> cases;
  final ValueChanged<ChildCase> onAddCase;

  const ConfidentialReportScreen({
    super.key,
    required this.isKirundi,
    required this.cases,
    required this.onAddCase,
  });

  @override
  State<ConfidentialReportScreen> createState() => _ConfidentialReportScreenState();
}

class _ConfidentialReportScreenState extends State<ConfidentialReportScreen> {
  String _situation = 'Enfant vivant dans la rue';
  String _urgency = 'Élevée';
  final _zoneCtrl = TextEditingController(text: 'Bujumbura — Zone pilote');
  final _noteCtrl = TextEditingController();
  String? _lastRef;

  @override
  void dispose() {
    _zoneCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final situations = [
      'Enfant vivant dans la rue',
      'Enfant sans accompagnement adapté',
      'Enfant ayant besoin de soins',
      'Enfant ayant besoin d’assistance alimentaire',
      'Enfant ayant besoin d’un hébergement sûr',
      'Autre situation nécessitant évaluation',
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: const Color(0xFFE3F2FD), borderRadius: BorderRadius.circular(10)),
          child: Text(
            rn
                ? '🔒 Ibanga : Ntushireko izina canke ifoto y’umwana. Dosiye zose zigira inomero y’ibanga.'
                : '🔒 Confidentialité : n’incluez ni nom complet ni photo identifiable de l’enfant. Aucun signalement n’est publié sur une carte publique.',
            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: Color(0xFF0D47A1)),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          rn ? 'Menyesha mu ibanga (Démo)' : 'Signaler une situation (Confidentiel)',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15.5, color: Color(0xFF0D47A1)),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: _situation,
          decoration: InputDecoration(
            labelText: rn ? 'Ubwoko bw’ingorane' : 'Type de situation observée',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          items: situations.map((s) => DropdownMenuItem(value: s, child: Text(s, style: const TextStyle(fontSize: 13)))).toList(),
          onChanged: (v) => setState(() => _situation = v ?? _situation),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _zoneCtrl,
          decoration: InputDecoration(
            labelText: rn ? 'Komine canke ahantu rusangi' : 'Commune ou zone générale',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: _urgency,
          decoration: InputDecoration(
            labelText: rn ? 'Urugero rw’ukwihuta' : 'Niveau d’urgence présumé',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          items: const [
            DropdownMenuItem(value: 'Faible', child: Text('Faible / Gito')),
            DropdownMenuItem(value: 'Moyenne', child: Text('Moyenne / Gisanzwe')),
            DropdownMenuItem(value: 'Élevée', child: Text('Élevée / Gikomeye')),
          ],
          onChanged: (v) => setState(() => _urgency = v ?? _urgency),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _noteCtrl,
          maxLines: 3,
          decoration: InputDecoration(
            labelText: rn ? 'Ibisobanuro bike kandi vy’ukuri' : 'Description factuelle et limitée (sans nom)',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1565C0),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
          ),
          icon: const Icon(Icons.lock_outline),
          label: Text(rn ? 'RUNGIKA MU IBANGA' : 'TRANSMETTRE LE SIGNALEMENT'),
          onPressed: () {
            if (_noteCtrl.text.trim().isEmpty) return;
            final ref = 'TB-000${widget.cases.length + 1}';
            widget.onAddCase(
              ChildCase(
                caseId: ref,
                zone: _zoneCtrl.text.trim().isEmpty ? 'Bujumbura' : _zoneCtrl.text.trim(),
                situationTypeFr: _situation,
                situationTypeRn: _situation,
                urgencyFr: _urgency,
                urgencyRn: _urgency,
                statusFr: 'Nouveau dossier — Évaluation requise',
                statusRn: 'Gishasha — Gikeneye gusuzumwa',
                note: _noteCtrl.text.trim(),
                needsSummary: 'À évaluer par un travailleur social.',
                referredTo: 'Non encore orienté',
                date: 'Aujourd’hui',
              ),
            );
            setState(() {
              _lastRef = ref;
              _noteCtrl.clear();
            });
          },
        ),
        if (_lastRef != null) ...[
          const SizedBox(height: 12),
          Card(
            color: const Color(0xFFE8F5E9),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                rn
                    ? 'Imenyesha ryawe ryarungitswe mu ibanga. Inomero : $_lastRef'
                    : 'Votre signalement a été transmis à l’équipe autorisée (démo hors-ligne). Réf : $_lastRef',
                style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B5E20)),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class CasesFollowUpScreen extends StatelessWidget {
  final bool isKirundi;
  final List<ChildCase> cases;

  const CasesFollowUpScreen({super.key, required this.isKirundi, required this.cases});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: cases.length,
      itemBuilder: (context, i) {
        final c = cases[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(color: const Color(0xFF1565C0), borderRadius: BorderRadius.circular(6)),
                      child: Text(c.caseId, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                    ),
                    const Spacer(),
                    Text(c.date, style: const TextStyle(fontSize: 11.5, color: Colors.black54)),
                  ],
                ),
                const SizedBox(height: 8),
                Text(rn ? c.situationTypeRn : c.situationTypeFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5)),
                Text('📍 ${c.zone}', style: const TextStyle(fontSize: 12, color: Colors.black54)),
                const SizedBox(height: 6),
                Text(c.note, style: const TextStyle(fontSize: 13)),
                const SizedBox(height: 6),
                Text('${rn ? "Ibikenewe" : "Besoins"} : ${c.needsSummary}', style: const TextStyle(fontSize: 12.5)),
                Text('${rn ? "Yarungitswe" : "Orientation"} : ${c.referredTo}', style: const TextStyle(fontSize: 12.5, color: Color(0xFF2E7D32), fontWeight: FontWeight.w600)),
                Text('• ${rn ? c.statusRn : c.statusFr}', style: const TextStyle(fontSize: 12, color: Colors.black54)),
              ],
            ),
          ),
        );
      },
    );
  }
}

class PartnersOrientationScreen extends StatefulWidget {
  final bool isKirundi;
  const PartnersOrientationScreen({super.key, required this.isKirundi});

  @override
  State<PartnersOrientationScreen> createState() => _PartnersOrientationScreenState();
}

class _PartnersOrientationScreenState extends State<PartnersOrientationScreen> {
  final Set<String> _sent = {};

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: partnerStructuresList.length,
      itemBuilder: (context, i) {
        final p = partnerStructuresList[i];
        final isSent = _sent.contains(p.id);
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rn ? p.categoryRn : p.categoryFr, style: const TextStyle(fontSize: 11, color: Color(0xFF2E7D32), fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(rn ? p.nameRn : p.nameFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                Text('📍 ${p.zone}', style: const TextStyle(fontSize: 12, color: Colors.black54)),
                const SizedBox(height: 6),
                Text(rn ? p.servicesRn : p.servicesFr, style: const TextStyle(fontSize: 13)),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isSent ? Colors.grey : const Color(0xFF2E7D32),
                      foregroundColor: Colors.white,
                    ),
                    icon: Icon(isSent ? Icons.check : Icons.send, size: 16),
                    label: Text(isSent ? (rn ? 'Vyarungitswe ✓' : 'Demande envoyée ✓') : (rn ? 'Rungika dosiye' : 'Envoyer une orientation')),
                    onPressed: () => setState(() => _sent.add(p.id)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class VolunteerGuideScreen extends StatelessWidget {
  final bool isKirundi;
  const VolunteerGuideScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: volunteerGuidesList.length,
      itemBuilder: (context, i) {
        final g = volunteerGuidesList[i];
        final pts = rn ? g.pointsRn : g.pointsFr;
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ExpansionTile(
            initiallyExpanded: i == 0,
            leading: CircleAvatar(
              backgroundColor: const Color(0xFF1565C0),
              child: Text('${g.number}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
            title: Text(rn ? g.titleRn : g.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5)),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: pts.map((p) => Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text('• $p', style: const TextStyle(fontSize: 13.5, height: 1.35)),
                      )).toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
