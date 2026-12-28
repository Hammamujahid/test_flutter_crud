import 'package:flutter/material.dart';
import 'package:test_flutter_crud/models/asset_model.dart';
import 'package:test_flutter_crud/pages/asset_form.dart';
import 'package:test_flutter_crud/services/asset_service.dart';

class AssetsList extends StatefulWidget {
  const AssetsList({super.key});

  @override
  State<AssetsList> createState() => _AssetListState();
}

class _AssetListState extends State<AssetsList> {
  late Future<List<Asset>?> assets;

  @override
  void initState() {
    super.initState();
    assets = AssetService.fetchAssets();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Assets List Page"),
        backgroundColor: Colors.purpleAccent,
      ),
      body: Column(
        children: [
          Expanded(
            child: Card(
              child: FutureBuilder(
                future: assets,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return CircularProgressIndicator();
                  } else if (snapshot.hasError) {
                    return Text("Error: ${snapshot.error}");
                  } else if (!snapshot.hasData) {
                    return Text("No Data Available");
                  } else {
                    final data = snapshot.data!;
                    return ListView(
                      children: data
                          .map(
                            (data) => Column(
                              children: [
                                GestureDetector(
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(8),
                                        width: 40,
                                        child: Text(data.id),
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(data.asset_name),
                                          Text(data.category),
                                        ],
                                      ),
                                      Container(
                                        padding: EdgeInsets.all(8),
                                        width: 40,
                                        child: Text(
                                          (data.stock_quantity).toString(),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Divider(color: Colors.black),
                              ],
                            ),
                          )
                          .toList(),
                    );
                  }
                },
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => AssetForm()));
        },
        tooltip: 'Add Asset',
        child: const Icon(Icons.add),
      ),
    );
  }
}
