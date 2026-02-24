class MapFilter{
  bool? resolved;
  bool? notResolved;
  bool? usersPosts;
  bool? generalPosts;

  MapFilter({
    this.resolved,
    this.notResolved,
    this.usersPosts,
    this.generalPosts,
  });

  //Sending to API
  Map<String, dynamic> toMap(){
    return{
      "resolved": resolved,
      "notResolved": notResolved,
      "usersPosts": usersPosts,
      "generalPosts": generalPosts,
    };
  }
}