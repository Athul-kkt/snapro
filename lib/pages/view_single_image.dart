import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:snapro/constents/colors.dart';
import 'package:snapro/model/gridItem.dart';
import 'package:snapro/pages/loading_page.dart';
import 'package:snapro/services/user_service.dart';
import 'package:snapro/utils/cart_provider.dart';
import 'package:snapro/utils/user_provider.dart';
import 'package:provider/provider.dart';

class ViewSingleImage extends StatefulWidget {
  const ViewSingleImage({
    super.key,
    required this.gridItems,
    required this.index,
    required this.download,
    required this.isHighlight,
  });

  final List<GridItem> gridItems;
  final int index;
  final Function(String) download;
  final bool isHighlight;

  @override
  State<ViewSingleImage> createState() => _ViewSingleImageState();
}

class _ViewSingleImageState extends State<ViewSingleImage> {
  int index = -1;
  void next(int i) {
    setState(() {
      index = i + 1;
    });
  }

  void previous(int i) {
    setState(() {
      index = i - 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    MediaQuery.of(context).size.width < 600 && !widget.isHighlight
        ? Fluttertoast.showToast(
            msg: "Download to see full quality image",
            timeInSecForIosWeb: 4,
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.SNACKBAR,
            textColor: Colors.white,
            fontSize: 14.0,
            webPosition: "center",
            webBgColor: "linear-gradient(to left, #252734, #252734)",
          )
        : null;
    return Consumer<CartProvider>(
      builder: (context, cartState, _) {
        return Consumer<UserProvider>(
          builder: (context, userProvider, _) {
            return Scaffold(
              // backgroundColor: CustomColor.scaffoldbg,
              appBar: AppBar(
                leadingWidth: 100,
                leading: TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Row(
                    children: [
                      Icon(Icons.arrow_back, color: CustomColor.textblack),
                      Text(
                        " Back",
                        style: TextStyle(
                          color: CustomColor.textblack,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                // backgroundColor: CustomColor.bluePrimary,
              ),
              body: Center(
                child: Dismissible(
                  key: UniqueKey(),
                  direction: (index == -1 ? widget.index : index) == 0
                      ? DismissDirection.endToStart
                      : (index == -1 ? widget.index : index) ==
                            (widget.gridItems.length - 1)
                      ? DismissDirection.startToEnd
                      : DismissDirection.horizontal,
                  onDismissed: (direction) {
                    if (direction == DismissDirection.startToEnd) {
                      (index == -1 ? widget.index : index) != 0
                          ? previous(index == -1 ? widget.index : index)
                          : null;
                      // Swiped Right
                    } else {
                      ((index == -1 ? widget.index : index) !=
                              (widget.gridItems.length - 1)
                          ? next(index == -1 ? widget.index : index)
                          : null); // Swiped Left
                    }
                  },
                  child: InteractiveViewer(
                    maxScale: 3,
                    child: Image.network(
                      index == -1
                          ? widget.gridItems[widget.index].viewLink
                          : widget.gridItems[index].viewLink,
                      // fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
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
                    ),
                  ),
                ),
              ),
              floatingActionButtonLocation:
                  FloatingActionButtonLocation.endFloat,

              floatingActionButton: widget.isHighlight
                  ? SizedBox()
                  : MediaQuery.of(context).size.width < 600
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: <Widget>[
                        cartState.liked.contains(
                              index == -1
                                  ? widget.gridItems[widget.index].viewLink
                                        .split("id=")[1]
                                  : widget.gridItems[index].viewLink.split(
                                      "id=",
                                    )[1],
                            )
                            ? FloatingActionButton.small(
                                backgroundColor: CustomColor.textWhite,
                                onPressed: () {
                                  cartState.removeFromLiked(
                                    index == -1
                                        ? widget
                                              .gridItems[widget.index]
                                              .viewLink
                                              .split("id=")[1]
                                        : widget.gridItems[index].viewLink
                                              .split("id=")[1],
                                  );
                                },
                                child: const Icon(
                                  FontAwesomeIcons.solidHeart,
                                  color: CustomColor.bluePrimary,
                                ),
                              )
                            : FloatingActionButton.small(
                                backgroundColor: CustomColor.textWhite,
                                onPressed: () {
                                  cartState.addToLiked(
                                    index == -1
                                        ? widget
                                              .gridItems[widget.index]
                                              .viewLink
                                              .split("id=")[1]
                                        : widget.gridItems[index].viewLink
                                              .split("id=")[1],
                                  );
                                },
                                child: const Icon(FontAwesomeIcons.heart),
                              ),
                        const SizedBox(height: 10),
                        FloatingActionButton.small(
                          backgroundColor: CustomColor.textWhite,
                          onPressed: () async {
                            await widget.download(
                              index == -1
                                  ? widget.gridItems[widget.index].downoladLink
                                  : widget.gridItems[index].downoladLink,
                            );
                            // await downloadImage(imageUrls[index]);
                          },
                          child: const Icon(FontAwesomeIcons.download),
                        ),
                        const SizedBox(height: 10),
                        if (userProvider.userType == null)
                          const SizedBox()
                        else
                          cartState.cart.contains(
                                index == -1
                                    ? widget.gridItems[widget.index].viewLink
                                          .split("id=")[1]
                                    : widget.gridItems[index].viewLink.split(
                                        "id=",
                                      )[1],
                              )
                              ? FloatingActionButton.small(
                                  backgroundColor: CustomColor.textWhite,
                                  onPressed: () {
                                    UserService().removeItemFromAlbum(
                                      FirebaseAuth.instance.currentUser,
                                      index == -1
                                          ? widget
                                                .gridItems[widget.index]
                                                .viewLink
                                                .split("id=")[1]
                                          : widget.gridItems[index].viewLink
                                                .split("id=")[1],
                                    );
                                    cartState.removeFromCart(
                                      index == -1
                                          ? widget
                                                .gridItems[widget.index]
                                                .viewLink
                                                .split("id=")[1]
                                          : widget.gridItems[index].viewLink
                                                .split("id=")[1],
                                    );
                                  },
                                  child: const Icon(
                                    FontAwesomeIcons.cartShopping,
                                    color: CustomColor.blueButton,
                                  ),
                                )
                              : FloatingActionButton.small(
                                  backgroundColor: CustomColor.textWhite,
                                  onPressed: () {
                                    cartState.addToCart(
                                      index == -1
                                          ? widget
                                                .gridItems[widget.index]
                                                .viewLink
                                                .split("id=")[1]
                                          : widget.gridItems[index].viewLink
                                                .split("id=")[1],
                                    );
                                    UserService().addItemToAlbum(
                                      FirebaseAuth.instance.currentUser,
                                      index == -1
                                          ? widget
                                                .gridItems[widget.index]
                                                .viewLink
                                                .split("id=")[1]
                                          : widget.gridItems[index].viewLink
                                                .split("id=")[1],
                                    );
                                  },
                                  child: const Icon(FontAwesomeIcons.cartPlus),
                                ),
                      ],
                    )
                  :
                    // floatingActionButton:
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: CustomColor.textWhite,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                TextButton(
                                  child: const Padding(
                                    padding: EdgeInsets.all(8.0),
                                    child: Text(
                                      "   << Previous ",
                                      style: TextStyle(
                                        color: CustomColor.textblack,
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  onPressed: () =>
                                      (index == -1 ? widget.index : index) != 0
                                      ? previous(
                                          index == -1 ? widget.index : index,
                                        )
                                      : null,
                                ),
                                widget.isHighlight
                                    ? SizedBox()
                                    : TextButton(
                                        child: const Padding(
                                          padding: EdgeInsets.all(8.0),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                "Download ",
                                                style: TextStyle(
                                                  color: CustomColor.textblack,
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              Icon(
                                                Icons.download,
                                                color: CustomColor.textblack,
                                              ),
                                            ],
                                          ),
                                        ),
                                        onPressed: () async {
                                          await widget.download(
                                            index == -1
                                                ? widget
                                                      .gridItems[widget.index]
                                                      .downoladLink
                                                : widget
                                                      .gridItems[index]
                                                      .downoladLink,
                                          );
                                          // await downloadImage(imageUrls[index]);
                                        },
                                      ),
                                TextButton(
                                  child: const Padding(
                                    padding: EdgeInsets.all(8.0),
                                    child: Text(
                                      "Next >> ",
                                      style: TextStyle(
                                        color: CustomColor.textblack,
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  onPressed: () =>
                                      (index == -1 ? widget.index : index) !=
                                          (widget.gridItems.length - 1)
                                      ? next(index == -1 ? widget.index : index)
                                      : null,
                                ),
                              ],
                            ),
                            widget.isHighlight
                                ? SizedBox()
                                : const Text(
                                    "           Download to see full quality image",
                                    style: TextStyle(
                                      color: CustomColor.whiteSecondary,
                                      fontSize: 10,
                                    ),
                                  ),
                          ],
                        ),
                      ),
                    ),
            );
          },
        );
      },
    );
  }
}
