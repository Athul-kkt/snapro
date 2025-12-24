import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/model/gridItem.dart';
import 'package:snapro/pages/loading_page.dart';
import 'package:snapro/pages/view_single_image.dart';
import 'package:snapro/services/file_download_service.dart';

class ViewAllImages extends StatefulWidget {
  const ViewAllImages({
    super.key,
    required this.gridItems,
    required this.foldername,
    required this.isHighlight,
  });

  final List<GridItem> gridItems;
  final bool isHighlight;
  final String foldername;

  @override
  State<ViewAllImages> createState() => _ViewAllImagesState();
}

class _ViewAllImagesState extends State<ViewAllImages> {
  bool selectPhotos = false;
  bool selectAll = true;
  download(url) {
    getFileDownloadService().download(url, filename: "resume");
  }

  selectall(bool select) {
    if (select) {
      setState(() {
        for (var element in widget.gridItems) {
          element.isSelected = true;
        }
        selectAll = !selectAll;
      });
    } else {
      setState(() {
        for (var element in widget.gridItems) {
          element.isSelected = false;
        }
        selectAll = !selectAll;
      });
    }
  }

  void downloadFile(String url, String filename) {
    getFileDownloadService().download(url, filename: filename);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: CustomColor.scaffoldbg,
      appBar: AppBar(
        // backgroundColor: CustomColor.bluePrimary,
        title: Text(
          widget.foldername,
          style: const TextStyle(
            fontSize: 20,
            height: 1.5,
            fontWeight: FontWeight.bold,
            color: CustomColor.hintDark,
          ),
        ),
        actions: [
          widget.isHighlight
              ? const SizedBox()
              : Row(
                  children: [
                    selectPhotos
                        ? TextButton(
                            onPressed: () => selectall(selectAll),
                            child: selectAll
                                ? const Text("select all")
                                : const Text("deselect all"),
                          )
                        : const SizedBox(),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          selectPhotos = !selectPhotos;
                        });
                      },
                      child: selectPhotos
                          ? const Text("Cancel")
                          : const Text("Select"),
                    ),
                  ],
                ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: widget.gridItems.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: (MediaQuery.of(context).size.width / 350)
                .ceil(), // Number of columns
            crossAxisSpacing: 10.0, // Spacing between columns
            mainAxisSpacing: 10.0, // Spacing between rows
          ),
          itemBuilder: (context, index) {
            return InkWell(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.0),
                  color: selectPhotos
                      ? widget.gridItems[index].isSelected
                            ? Colors.blue
                            : CustomColor.bgLight1
                      : null,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: GridTile(
                    footer: widget.isHighlight
                        ? const SizedBox()
                        : GridTileBar(
                            backgroundColor: Colors.black45,
                            // title: Text('Image $index'),
                            trailing: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                TextButton(
                                  // icon: const Icon(
                                  //   Icons.download,
                                  //   color: CustomColor.bluePrimary,
                                  // ),
                                  child: const Padding(
                                    padding: EdgeInsets.all(8.0),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          "Download ",
                                          style: TextStyle(
                                            color: CustomColor.whitePrimary,
                                          ),
                                        ),
                                        Icon(
                                          Icons.download,
                                          color: CustomColor.whitePrimary,
                                        ),
                                      ],
                                    ),
                                  ),
                                  onPressed: () async {
                                    await download(
                                      widget.gridItems[index].downoladLink,
                                    );
                                    // await downloadImage(imageUrls[index]);
                                  },
                                ),
                              ],
                            ),
                          ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12.0),
                      child: Image.network(
                        widget.gridItems[index].thublineLink,
                        loadingBuilder:
                            (
                              BuildContext context,
                              Widget child,
                              ImageChunkEvent? loadingProgress,
                            ) {
                              if (loadingProgress == null) {
                                return child;
                              }
                              return const LoadingPage();
                            },
                        // height: 120,
                        // width: 130,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
              onTap: () {
                selectPhotos
                    ? setState(() {
                        widget.gridItems[index].isSelected =
                            !widget.gridItems[index].isSelected;
                      })
                    : Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ViewSingleImage(
                            index: index,
                            gridItems: widget.gridItems,
                            download: (url) => download(url),
                            isHighlight: widget.isHighlight,
                          ),
                        ),
                      );
              },
            );
          },
        ),
      ),
      floatingActionButton: selectPhotos
          ? FloatingActionButton.small(
              child: const Icon(FontAwesomeIcons.download),
              onPressed: () async {
                for (int i = 0; i < widget.gridItems.length; i++) {
                  if (widget.gridItems[i].isSelected) {
                    final item = widget.gridItems[i];
                    print("downloading: ${item.downoladLink}");
                    downloadFile(
                      item.downoladLink,
                      "file_$i",
                    ); // Or use item.name
                    await Future.delayed(Duration(seconds: 15));
                  }
                }
              },
            )
          : null,
    );
  }
}
