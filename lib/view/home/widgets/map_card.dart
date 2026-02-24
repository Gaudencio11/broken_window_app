import 'package:app_report_city_problems/controller/post_controller.dart';
import 'package:app_report_city_problems/model/post_votes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:image_picker/image_picker.dart';
import 'package:latlong2/latlong.dart';
import 'dart:io';

import '../../../model/post.dart';

class MapCard {
  /*static Marker createCardMark({required LatLng position, required Function() closeIssueCard, required Post post}) {
    int upVotes;
    int downVotes;

    Future<PostVotes> postVotes;
    PostController postController = PostController();

    postController.getVotes(postId, userSession)

    return Marker(
      width: 250.0,
      height: 280.0,
      point: position,
      alignment: Alignment.topCenter,
      child: Card(
        elevation: 0.0,
        child: Stack(
          children: [
            Positioned(
              left: 0,
              top: 0,
              child: Container(
                height: 100,
                width: 250,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5.0),
                ),
                child: post.imageFile != null
                  ? Image.file(
                  File(post.imageFile!.path),
                  fit: BoxFit.cover,
                  height: 100,
                  width: 250,
                )
                  : const Icon(
                  Icons.camera_alt_outlined
                )
              ),
            ),
            Positioned(
              top: 0,
              right: 0,
              child: CupertinoButton(
                onPressed: closeIssueCard,
                child: const Icon(CupertinoIcons.xmark_circle, color: Colors.white),
              ),
            ),
            Positioned(
              left: 0,
              top: 100,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 5.0),
                child: Text(
                  post.problemTypeName,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              )
            ),
            Positioned(
              left: 0,
              top: 120,
              child: Container(
                width: 250,
                padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 5.0),
                child: Text(
                  post.address,
                  maxLines: 1,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              )
            ),
            Positioned(
              left: 0,
              top: 140,
              child: Container(
                height: 80,
                width: 250,
                padding: EdgeInsets.symmetric(vertical: 5.0, horizontal: 5.0),
                child: Text(
                  post.description,
                  maxLines: 4,
                  style: const TextStyle(
                      color: Colors.black,
                      fontSize: 12,
                      overflow: TextOverflow.ellipsis
                  ),
                )
              )
            ),
            Positioned(
              left: 0,
              bottom: 0,
              child: Container(
                width: 240,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    FutureBuilder<PostVotes>(
                      future: postVotes,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const Center(child: CircularProgressIndicator());
                        } else if (snapshot.hasError) {
                          return const Center(child: Text('Erro ao Buscar Votos'));
                        } else {
                          return Row(
                            children: [
                              Container(
                                child: TextButton.icon(
                                  onPressed: () {},
                                  label: Text(
                                    "200",
                                    style: TextStyle(fontSize: 11),
                                  ),
                                  icon: Icon(
                                    CupertinoIcons.chevron_up,
                                    size: 14,
                                    color: Colors.lightGreen,
                                  ),
                                ),
                              ),
                              Container(
                                child: TextButton.icon(
                                  onPressed: () {},
                                  label: Text(
                                    "200",
                                    style: TextStyle(fontSize: 11),
                                  ),
                                  icon: Icon(
                                    CupertinoIcons.chevron_down,
                                    size: 14,
                                    color: Colors.redAccent,
                                  ),
                                  style: TextButton.styleFrom(
                                      padding: EdgeInsets.zero
                                  ),
                                ),
                              ),
                            ],
                          );
                        }
                      },
                    ),

                    Container(
                      padding: EdgeInsets.fromLTRB(3, 0, 3, 0),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: post.resolved ? Colors.green[400] : Colors.redAccent),
                      child: Text(
                        post.resolved ? "Resolvido" : "Não Resolvido",
                        style: const TextStyle(
                          color: Colors.white,
                        ),
                      )
                    ),
                  ],
                ),
              )
            ),
          ],
        ),
      ),
    );
  }*/
}
