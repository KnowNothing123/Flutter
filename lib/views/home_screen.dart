import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/dictionary_viewmodel.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => DictionaryViewModel(),
      child: const _DictionaryBody(),
    );
  }
}

class _DictionaryBody extends StatefulWidget {
  const _DictionaryBody();

  @override
  State<_DictionaryBody> createState() => _DictionaryBodyState();
}

class _DictionaryBodyState extends State<_DictionaryBody> {
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<DictionaryViewModel>(context);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            color: Colors.white,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: const Text(
              "Từ điển",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
          // const Text(
          //   "Từ điển",
          //   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          //   backgroundColor: Colors.white,
          // ),
          const SizedBox(height: 10),

          TextField(
            controller: _controller,
            style: const TextStyle(fontSize: 14),
            decoration: InputDecoration(
              hintText: "Tra từ...",
              prefixIcon: const Icon(Icons.search, color: Colors.blue),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 1,
                horizontal: 1,
              ),
              filled: true, // ✅ enable background fill
              fillColor: const Color.fromARGB(
                255,
                247,
                246,
                246,
              ), // ✅ light gray background
            ),
            onSubmitted: (value) => vm.searchWord(value),
          ),

          const SizedBox(height: 10),

          if (vm.isLoading) const Center(child: CircularProgressIndicator()),

          if (!vm.isLoading && vm.result.isNotEmpty)
            Text(vm.result, style: const TextStyle(fontSize: 18)),

          const SizedBox(height: 16),

          // ✅ Banner image
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              "assets/images/ielt8.0.jpg", // replace with your asset path
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),

          const SizedBox(height: 16),

          // ✅ CTA banner "Nếu bạn là người mới..."
          InkWell(
            onTap: () {
              // TODO: navigate to your placement test screen
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Đi tới kiểm tra trình độ...")),
              );
            },
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue),
              ),
              child: Row(
                children: [
                  const Icon(Icons.question_mark_rounded, color: Colors.blue, size: 32),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      "Nếu bạn là người mới?\nBấm vào đây để kiểm tra trình độ",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: Colors.blue),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
