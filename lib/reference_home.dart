import 'package:flutter/material.dart';

class ReferenceHome extends StatelessWidget {
  final ValueChanged<String> onFolder;
  final VoidCallback onMenu;
  final VoidCallback onShare;
  final VoidCallback onSearch;
  final VoidCallback onOther;

  const ReferenceHome({
    super.key,
    required this.onFolder,
    required this.onMenu,
    required this.onShare,
    required this.onSearch,
    required this.onOther,
  });

  static const imagePath = 'assets/images/aurad_reference_home.png';
  static const originalWidth = 1024.0;
  static const originalHeight = 1536.0;

  static const entries = <_HomeEntry>[
    _HomeEntry('quran', 'Quran'),
    _HomeEntry('dikr', 'Dikr'),
    _HomeEntry('swalath', 'Swalath'),
    _HomeEntry('dua', 'Dua'),
    _HomeEntry('mawlid', 'Moulid'),
    _HomeEntry('mala', 'Malappatt'),
    _HomeEntry('baith', 'Baith'),
    _HomeEntry('ratib', 'Raatheeb'),
    _HomeEntry('majlisunnoor', 'Majlisunoor'),
    _HomeEntry('other', 'Other'),
    _HomeEntry('search', 'Search'),
    _HomeEntry('counter', 'Counter'),
  ];

  static const icons = <IconData>[
    Icons.menu_book_rounded, Icons.radio_button_checked, Icons.favorite_border,
    Icons.volunteer_activism_outlined, Icons.auto_stories_outlined, Icons.music_note_outlined,
    Icons.library_books_outlined, Icons.repeat_rounded, Icons.light_mode_outlined,
    Icons.folder_open_outlined, Icons.search_rounded, Icons.calculate_outlined,
  ];
  void _open(String id) {
    if (id == 'search') { onSearch(); }
    else if (id == 'other') { onOther(); }
    else { onFolder(id); }
  }
  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final bg = dark ? const Color(0xFF101E29) : const Color(0xFFF7F5EF);
    final ink = dark ? const Color(0xFFE9E5D8) : const Color(0xFF173C35);
    final surface = dark ? const Color(0xFF192D38) : Colors.white;
    return ColoredBox(
      color: bg,
      child: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: Padding(
                  padding: const EdgeInsets.fromLTRB(18, 18, 18, 12),
                  child: Row(children: [
                    IconButton(onPressed: onMenu, tooltip: 'Menu', icon: Icon(Icons.menu, color: ink)),
                    Expanded(child: Text('رياض الأذكار', textAlign: TextAlign.center,
                      style: TextStyle(color: ink, fontSize: 30, fontWeight: FontWeight.w600))),
                    IconButton(onPressed: onShare, tooltip: 'Share', icon: Icon(Icons.ios_share, color: ink)),
                  ]),
                )),
                SliverToBoxAdapter(child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
                  child: Column(children: [
                    SizedBox(width: 66, height: 64, child: ClipRect(child: Stack(children: [
                      Positioned(left: -27.5, top: -16, width: 512, height: 768,
                        child: Image.asset(imagePath, fit: BoxFit.fill)),
                    ]))),
                    const SizedBox(height: 12),
                    Text('RIYADUL ADKAR', style: TextStyle(color: ink, letterSpacing: 2, fontSize: 12)),
                  ]),
                )),
                SliverPadding(padding: const EdgeInsets.symmetric(horizontal: 18),
                  sliver: SliverGrid(
                    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 165, mainAxisExtent: 108, crossAxisSpacing: 10, mainAxisSpacing: 10),
                    delegate: SliverChildBuilderDelegate((context, i) {
                      final entry = entries[i];
                      return Material(color: surface, borderRadius: BorderRadius.circular(14),
                        child: InkWell(borderRadius: BorderRadius.circular(14), onTap: () => _open(entry.id),
                          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                            Icon(icons[i], color: ink, size: 30),
                            const SizedBox(height: 10),
                            Text(entry.label, textAlign: TextAlign.center,
                              style: TextStyle(color: ink, fontSize: 13, fontWeight: FontWeight.w500)),
                          ]),
                        ));
                    }, childCount: entries.length),
                  )),
                SliverToBoxAdapter(child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(children: [
                    Text('POWERED BY', style: TextStyle(color: ink, fontSize: 10, letterSpacing: 2)),
                    const SizedBox(height: 5),
                    Text('JAMIA IMAM NAVAVI (RA)', style: TextStyle(color: ink, fontWeight: FontWeight.w600)),
                  ]),
                )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HomeEntry {
  final String id;
  final String label;
  const _HomeEntry(this.id, this.label);
}
