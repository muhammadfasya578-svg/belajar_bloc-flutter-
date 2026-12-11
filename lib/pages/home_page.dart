import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        children: [
          Card(
            child: InkWell(
              onTap: () {
                context.go('/jadwal-matakuliah');
              },
              child: const Center(child: Text('Jadwal Matakuliah List')),
            ),
          ),
          Card(
            child: InkWell(
              onTap: () {
                context.go('/add-jadwal-matakuliah');
              },
              child: const Center(child: Text('Add Jadwal Matakuliah')),
            ),
          ),
        ],
      ),
    );
  }
}
