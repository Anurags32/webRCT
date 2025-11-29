class SdpModel {
  final String type;
  final String sdp;
  SdpModel({required this.type,required this.sdp});
  Map<String, dynamic> toJson()=>{"type":type,"sdp":sdp};
  factory SdpModel.fromJson(Map<String, dynamic> json) {
    return SdpModel(type: json['type'], sdp: json['sdp']);
  }
}