import 'package:flutter/material.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/pages/loading_page.dart';
import 'package:snapro/widgets/mobile/add_event_page.dart';
import 'package:snapro/utils/event_provider.dart';
import 'package:provider/provider.dart';

class ViewAllEvents extends StatelessWidget {
  const ViewAllEvents({super.key});

  @override
  Widget build(BuildContext context) {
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
          body: provider.events.isEmpty
              ? LoadingPage()
              : ListView.builder(
                  itemCount: provider.events.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Card(
                      color: CustomColor.textFieldBg,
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
                                      builder: (context) => AddEventPage(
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
                        title: Text("provider.events[index].id)"),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}
