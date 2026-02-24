import 'dart:io';
import 'package:app_report_city_problems/controller/post_controller.dart';
import 'package:app_report_city_problems/exception/connection_exception.dart';
import 'package:app_report_city_problems/exception/internal_server_exception.dart';
import 'package:app_report_city_problems/exception/unauthorized_exception.dart';
import 'package:app_report_city_problems/model/post.dart';
import 'package:app_report_city_problems/view/home/navbar_view.dart';
import 'package:app_report_city_problems/view/post/edit_post.dart';
import 'package:app_report_city_problems/view/utils.dart';
import 'package:app_report_city_problems/view/widgets/alerts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';

class UserPostList extends StatefulWidget {
  const UserPostList({super.key});

  @override
  State<UserPostList> createState() => _UserPostListState();
}

class _UserPostListState extends State<UserPostList> {

  int? filterSelected = null;
  final PostController _postController = PostController();

  late Future<List<PostCard>> _postCards;

  @override
  void initState() {
    super.initState();
    _refreshPosts();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text(
          "Suas Postagens",
          style: TextStyle(
              fontSize: 20
          ),
        ),
        backgroundColor: Colors.white,
        border: null,
      ),

      child: Material(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center, // Alinhamento horizontal
          children: [
            navbarWidget(context, null),
            FutureBuilder<List<PostCard>>(
              future: _postCards,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Expanded(
                    child: RefreshIndicator(
                      onRefresh: _refreshPosts,
                      child: ListView(
                        children: const [
                          Center(child: Text("Erro ao carregar postagens")),
                        ],
                      ),
                    ),
                  );
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Expanded(
                    child: RefreshIndicator(
                      onRefresh: _refreshPosts,
                      child: ListView(
                        children: const [
                          Center(child: Text("Sem Postagens Ainda!")),
                        ],
                      ),
                    ),
                  );
                } else {
                  return Expanded(
                    child:  RefreshIndicator(
                      onRefresh: _refreshPosts,
                      child: ListView(
                        padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                        children: snapshot.data!
                            .map((postCard) => postCard.card,
                        ).toList(),
                      ),
                    ),
                  );
                }
              },
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget createPostCard(Post post){

    Future<File>? futureFile;
    try{
      futureFile = _postController.downloadImage(post.imagePath!);
    }catch(e){
      futureFile = null;
    }

    return Card(
        child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              double containerWidth = constraints.maxWidth - 100;
              return Stack(
                  children: [
                    Positioned(
                      child: Container(
                        height: 170,
                        width: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                              5.0),
                        ),
                        child: FutureBuilder<File>(
                          future: futureFile,
                          builder: (BuildContext context, AsyncSnapshot<File> snapshot) {
                            if (snapshot.connectionState == ConnectionState.waiting) {
                              return const Center(child: CircularProgressIndicator());
                            }
                            if (snapshot.hasError || !snapshot.hasData) {
                              return const Center(child:Icon(Icons.camera_alt_outlined));
                            }
                            File file = File(snapshot.data!.path);
                            if (!file.existsSync() || file.lengthSync() <= 0) {
                              return const Center(child:Icon(Icons.camera_alt_outlined));
                            }
                            return Image.file(
                              file,
                              fit: BoxFit.cover,
                              height: 170,
                              width: 100,
                            );
                          },
                        )
                      )
                    ),
                    Positioned(
                        top: 0,
                        left: 100,
                        child: Container(
                            height: 30,
                            width: constraints.maxWidth - 100,
                            decoration: const BoxDecoration(
                              borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(10)),
                              color: Color.fromRGBO(
                                  36, 161, 156, 1),
                            ),
                            padding: const EdgeInsets.symmetric(
                                vertical: 5.0, horizontal: 12.0),
                            child: Text(
                                style: const TextStyle(
                                  color: Colors.white,
                                ),
                                post.problemTypeName ?? ''
                            )
                        )
                    ),
                    Positioned(
                      top: 30,
                      left: 100,
                      child: Container(
                        height: 30,
                        width: constraints.maxWidth - 100,
                        padding: const EdgeInsets.symmetric(
                            vertical: 3.0, horizontal: 12.0),
                        child: Text(
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          post.address,
                          style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12),
                        )
                      )
                    ),
                    Positioned(
                      top: 45,
                      left: 100,
                      child: Container(
                        height: 80,
                        width: constraints.maxWidth - 100,
                        padding: const EdgeInsets.symmetric(
                            vertical: 5.0, horizontal: 12.0),
                        child: Text(
                          post.description,
                          maxLines: 4,
                          style: const TextStyle(
                              color: Colors.black,
                              fontSize: 11,
                              overflow: TextOverflow.ellipsis
                          ),
                        )
                      )
                    ),
                    Positioned(
                      top:112,
                      left:112,
                      child: Text(
                        Utils.formatDateAsDDMMYYYY(DateTime.parse(post.date)),
                        style: TextStyle(fontSize: 11,  color: Colors.grey),
                      )

                    ),
                    Positioned(
                      top:120,
                      left:185,
                      child: Container(
                        width: constraints.maxWidth - 200,
                        height: 0.5,
                        color: Colors.grey,
                      ),
                    ),
                    Positioned(
                      top:125,
                      left:112,
                      width: constraints.maxWidth - 112,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.fromLTRB(0,0,3,0),
                                child: const Icon(
                                  CupertinoIcons.chevron_up,
                                  size: 14,
                                  color: Colors.lightGreen,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.fromLTRB(0,0,7,0),
                                child: Text(
                                  "${post.upVotes ?? 0}",
                                  style: const TextStyle(
                                      fontSize: 11
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.fromLTRB(0,0,3,0),
                                child: const Icon(
                                  CupertinoIcons.chevron_down,
                                  size: 14,
                                  color: Colors.redAccent,
                                ),
                              ),
                              Container(
                                child: Text(
                                  "${post.downVotes ?? 0}",
                                  style: const TextStyle(
                                      fontSize: 11
                                  ),
                                ),
                              ),

                            ],
                          ),
                          Row(
                            children: [
                              CupertinoButton(
                                onPressed: () {
                                  Navigator.of(context, rootNavigator: true).push(
                                      CupertinoPageRoute(builder: (context) => EditPost(post: post))
                                  );
                                },
                                padding: EdgeInsets.zero,
                                child: const Icon(
                                  CupertinoIcons.pen,
                                  size: 20,
                                  color: Colors.grey,
                                ),
                              ),
                              CupertinoButton(
                                padding: EdgeInsets.zero,

                                onPressed: post.isResolved() ? null : () => _resolvePostAlert(post.id),
                                child: Icon(
                                  CupertinoIcons.checkmark_alt_circle,
                                  size: 20,
                                  color: post.isResolved() ? Colors.green[400] : Colors.redAccent,
                                ),
                              ),
                              CupertinoButton(
                                padding: EdgeInsets.zero,
                                onPressed: () => _deletePost(post.id),
                                child: const Icon(
                                  CupertinoIcons.trash,
                                  size: 20,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    )
                  ]
              );
            })
    );
  }

  Future<void> _refreshPosts() async{
    _postCards = _fetchPosts();
    setState(() {});
  }


  Future<List<PostCard>> _fetchPosts() async{

    try{
      List userPosts = await _postController.getUsersPost();

      List<PostCard> postCards;

      postCards = userPosts.map((post) {
        var card = createPostCard(post);
        return  PostCard(post: post, card: card);
      }).toList();

      return postCards;
    }on UnauthorizedException catch(e){
      Alerts.expiredUserSession(context);
    }on ConnectionException catch(e){
      Alerts.generalDialog(context, e.message);
    }on InternalServerException catch(e){
      Alerts.generalDialog(context, e.message);
    }
    return [];
  }

  _resolvePostAlert(int id) async{

    bool isLoading = false;

    showGeneralDialog(
        context: context,
        pageBuilder: (context, animation1, animation2) {
          return Container();
        },
        transitionBuilder: (context, a1, a2, widget){
          return AlertDialog(
            backgroundColor: Colors.white,
            title: const Text("Marcar Post como resolvido?", textAlign: TextAlign.center),
            content: isLoading ? const Center(child: CupertinoActivityIndicator(radius: 20.0)) : null,
            actions: [
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text("Cancelar"),
                    ),
                    const Spacer(),
                    ElevatedButton(
                      onPressed: () async {
                        setState(() { isLoading = true; });

                        await _postController.resolvePost(id);

                        //This way it doesnt needs to fecth everytime the elements
                        _postCards = _postCards.then((List<PostCard> postCardsList) {
                          final updatedList = List<PostCard>.from(postCardsList);
                          updatedList.where((postCard) => postCard.post.id == id).forEach((postCard) {postCard.post.resolved = true;});
                          return updatedList;
                        });

                        setState(() { isLoading = false; });
                        Navigator.pop(context);
                      },
                      child: const Text("Resolvido", style: TextStyle(color: Colors.green),),
                    ),
                  ],
                ),
              ),
            ],
          );
        }
    );
  }

  _deletePost(int id) async{

    bool isLoading = false;

    showGeneralDialog(
        context: context,
        pageBuilder: (context, animation1, animation2) {
          return Container();
        },
        transitionBuilder: (context, a1, a2, widget){
          return AlertDialog(
            backgroundColor: Colors.white,
            title: const Text("Deletar essa Postagem?", textAlign: TextAlign.center),
            content: isLoading ? const Center(child: CupertinoActivityIndicator(radius: 20.0)) : null,
            actions: [
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text("Cancelar"),
                    ),
                    const Spacer(),
                    ElevatedButton(
                      onPressed: () async {
                        setState(() { isLoading = true; });

                        await _postController.deletePost(id);

                        _postCards = _postCards.then((List<PostCard> postCardsList) {
                          final updatedList = List<PostCard>.from(postCardsList);
                          updatedList.removeWhere((postCard) => postCard.post.id == id);
                          return updatedList;
                        });

                        isLoading = false;
                        setState(() {});
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red[300],
                        elevation: 0
                      ),
                      child: const Text("Deletar", style: TextStyle(color: Colors.white),),
                    ),
                  ],
                ),
              ),
            ],
          );
        }
    );
  }
}

class PostCard{

  Post post;
  Widget card;

  PostCard({required this.post, required this.card});

}