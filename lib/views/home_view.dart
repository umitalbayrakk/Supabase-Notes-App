import 'package:flutter/material.dart';
import 'package:notes_app_subabase/viewmodels/auth_viewmodel.dart';
import 'package:notes_app_subabase/views/login_view.dart';
import 'package:provider/provider.dart';
import '../viewmodels/note_viewmodel.dart';
import 'add_note_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<NoteViewmodel>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F4F0),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F4F0),
        elevation: 0,
        scrolledUnderElevation: 0,
        title: const Text(
          "Notlar",
          style: TextStyle(
            fontFamily: 'Georgia',
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A1A1A),
            letterSpacing: -0.5,
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: PopupMenuButton<String>(
              icon: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFEAE7E0), width: 1),
                ),
                child: const Icon(Icons.more_horiz_rounded, color: Color(0xFF1A1A1A), size: 20),
              ),
              color: Colors.white,
              elevation: 4,
              shadowColor: const Color(0xFF1A1A1A).withOpacity(0.08),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: const BorderSide(color: Color(0xFFEAE7E0), width: 1),
              ),
              offset: const Offset(0, 48),
              itemBuilder: (context) => [
                PopupMenuItem<String>(
                  value: "logout",
                  child: Row(
                    children: const [
                      Icon(Icons.logout_rounded, color: Color(0xFFCC4444), size: 18),
                      SizedBox(width: 10),
                      Text(
                        "Çıkış Yap",
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFFCC4444)),
                      ),
                    ],
                  ),
                ),
              ],
              onSelected: (value) async {
                if (value == "logout") {
                  await Provider.of<AuthViewModel>(context, listen: false).logout();

                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => LoginView()),
                    (route) => false,
                  );
                }
              },
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: const Color(0xFFE0DDD6)),
        ),
      ),

      body: vm.isLoading
          ? const Center(child: CircularProgressIndicator(color: Color(0xFF2D5016), strokeWidth: 2))
          : RefreshIndicator(
              color: const Color(0xFF2D5016),
              backgroundColor: Colors.white,
              onRefresh: vm.fetchNotes,
              child: vm.notes.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 72,
                            height: 72,
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8E5DE),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Icon(Icons.notes_rounded, size: 36, color: Color(0xFF9E9A91)),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            "Henüz not yok",
                            style: TextStyle(fontSize: 16, color: Color(0xFF9E9A91), letterSpacing: 0.2),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            "Yeni bir not eklemek için + düğmesine bas",
                            style: TextStyle(fontSize: 13, color: Color(0xFFB8B4AB)),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      itemCount: vm.notes.length,
                      itemBuilder: (context, index) {
                        final note = vm.notes[index];

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: const Color(0xFFEAE7E0), width: 1),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF1A1A1A).withOpacity(0.04),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                              title: Text(
                                note.title,
                                style: const TextStyle(
                                  fontFamily: 'Georgia',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF1A1A1A),
                                  letterSpacing: -0.2,
                                ),
                              ),
                              subtitle: Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  note.content,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 13.5, color: Color(0xFF7A7670), height: 1.5),
                                ),
                              ),

                              // 🗑️ Silme
                              trailing: IconButton(
                                icon: const Icon(Icons.delete_outline_rounded, color: Color(0xFFCC4444), size: 20),
                                onPressed: () {
                                  vm.deleteNote(note.id);
                                },
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),

      // ➕ Not ekleme
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => AddNoteView()));
        },
        backgroundColor: const Color(0xFF2D5016),
        foregroundColor: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.add, size: 26),
      ),
    );
  }
}
