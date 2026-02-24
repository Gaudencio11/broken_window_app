import 'package:app_report_city_problems/model/enums/vote_type.dart';

class PostVotes{
  int voteUpNumber;
  int voteDownNumber;
  VoteType? userVote;

  PostVotes({
    required this.voteUpNumber,
    required this.voteDownNumber,
    this.userVote,
  });

  PostVotes.fromMap(Map<String, dynamic> map)
      : voteUpNumber = map["voteUpNumber"],
        voteDownNumber = map["voteDownNumber"],
        userVote =  map["userVote"] != null
            ? VoteType.values.firstWhere((e) => e.value == map["userVote"])
            : null;

  //Sending to API
  Map<String, dynamic> toMap(){
    return{
      "voteUpNumber": voteUpNumber,
      "voteDownNumber": voteDownNumber,
      "userVote": userVote,
    };
  }
}