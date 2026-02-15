import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/images_provider.dart';

class ApiIntegrationScreen extends StatefulWidget {
  const ApiIntegrationScreen({super.key});

  @override
  State<ApiIntegrationScreen> createState() =>
      _ApiIntegrationScreenState();
}

class _ApiIntegrationScreenState
    extends State<ApiIntegrationScreen> {
  final TextEditingController controller =
  TextEditingController(text: "nature");

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<ImagesProvider>().search("nature");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Shutterstock Search"),
      ),
      body: Row(
        children: [
          /// SIDE SIZE SELECTOR
          Container(
            width: 100,
            color: Colors.grey.shade100,
            child: Consumer<ImagesProvider>(
              builder: (context, provider, child) {
                return ListView(
                  children: provider.sizes.map((size) {
                    final isSelected =
                        provider.selectedSize == size;

                    return GestureDetector(
                      onTap: () =>
                          provider.changeSize(size),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        margin: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.blue
                              : Colors.white,
                          borderRadius:
                          BorderRadius.circular(8),
                        ),
                        child: Text(
                          size.replaceAll("_", " "),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : Colors.black,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ),

          /// MAIN CONTENT
          Expanded(
            child: Column(
              children: [
                /// SEARCH BAR
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: controller,
                          decoration: InputDecoration(
                            hintText: "Search images...",
                            border: OutlineInputBorder(
                              borderRadius:
                              BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {
                          context
                              .read<ImagesProvider>()
                              .search(controller.text);
                        },
                        child: const Text("Search"),
                      ),
                    ],
                  ),
                ),

                /// IMAGE LIST
                Expanded(
                  child: Consumer<ImagesProvider>(
                    builder: (context, provider, child) {
                      if (provider.isLoading) {
                        return const Center(
                          child:
                          CircularProgressIndicator(),
                        );
                      }

                      return ListView.builder(
                        itemCount: provider.images.length,
                        itemBuilder: (context, index) {
                          final image =
                          provider.images[index];

                          final url =
                          provider.getImageUrl(image);

                          return Card(
                            margin:
                            const EdgeInsets.all(10),
                            elevation: 3,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(12),
                            ),
                            child: Column(
                              children: [
                                ClipRRect(
                                  borderRadius:
                                  const BorderRadius
                                      .vertical(
                                      top:
                                      Radius.circular(
                                          12)),
                                  child: Image.network(
                                    url,
                                    height: 220,
                                    width:
                                    double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Padding(
                                  padding:
                                  const EdgeInsets
                                      .all(10),
                                  child: Text(
                                    image.description ??
                                        "",
                                    maxLines: 2,
                                    overflow:
                                    TextOverflow
                                        .ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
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
