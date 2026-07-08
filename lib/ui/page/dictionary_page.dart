import 'package:engineering_dictionary/dbService/databaseModel/databaseModel.dart';
import 'package:engineering_dictionary/provider/engineering_provider.dart';
import 'package:engineering_dictionary/ui/widget/dictionaryListWidget.dart';
import 'package:flutter/cupertino.dart';

import 'package:provider/provider.dart';

class DictionaryPage extends StatefulWidget {
  const DictionaryPage({super.key});

  @override
  State<DictionaryPage> createState() =>
      _DictionaryPageState();
}

class _DictionaryPageState
    extends State<DictionaryPage> {
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: NestedScrollView(
        headerSliverBuilder: (_, __) {
          return [
            CupertinoSliverNavigationBar(
              largeTitle: Text(
                "Engineering Dictionary",
              ),
            ),
          ];
        },
        body: Column(
          children: [
            CupertinoSearchTextField(
              onChanged: (v) {
                Provider.of<EngineeringProvider>(
                  context,
                  listen: false,
                ).search(v);
              },
              padding: EdgeInsetsGeometry.all(8),
              placeholder: "Search English World",
            ),
            Expanded(
              child: Consumer<EngineeringProvider>(
                builder: (_, provider, child) {
                  final List<Databasemodel>
                  models = provider.models;
                  if (models.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment
                                .center,
                        children: [
                          Icon(
                            CupertinoIcons
                                .doc_text_search,
                          ),
                          SizedBox(height: 16),
                          Text(
                            "Search for English word",
                          ),
                        ],
                      ),
                    );
                  }
                  return dictionaryListWidget(models: models);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}


