class HtmlColor {
  final String name;
  final String hex;
  final String rgb;

  HtmlColor(this.name, this.hex, this.rgb);

  factory HtmlColor.fromJson(Map<String, dynamic> json) {
    return HtmlColor(json['name'], json['hex'], json['rgb']);
  }
}
