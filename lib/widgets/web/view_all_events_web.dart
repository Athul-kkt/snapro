import 'package:flutter/material.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/utils/event_provider.dart';
import 'package:snapro/widgets/web/add_event_page_web.dart';
import 'package:provider/provider.dart';

class ViewAllEventsWeb extends StatelessWidget {
  const ViewAllEventsWeb({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Consumer<EventProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          backgroundColor: CustomColor.scaffoldbg,
          appBar: AppBar(
            backgroundColor: CustomColor.bluePrimary,
            title: const Text(
              "View All Event",
              style: TextStyle(
                fontSize: 20,
                height: 1.5,
                fontWeight: FontWeight.bold,
                color: CustomColor.hintDark,
              ),
            ),
          ),
          body: GridView.count(
            crossAxisCount: (size.width / 350).floor(),
            mainAxisSpacing: 20,
            crossAxisSpacing: 20,
            childAspectRatio: 6,
            children: List.generate(provider.events.length, (index) {
              return Card(
                color: CustomColor.textFieldBg,
                child: Center(
                  child: ListTile(
                    leading: const Icon(Icons.link),
                    trailing: SizedBox(
                      width: 100,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => AddEventPageWeb(
                                    event: provider.events[index],
                                  ),
                                ),
                              );
                            },
                            child: const Text(
                              "Edit",
                              style: TextStyle(
                                color: CustomColor.hintDark,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    title: Text("provider.events[index].id"),
                  ),
                ),
              );
            }),
          ),
        );
      },
    );
  }
}
