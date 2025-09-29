import 'package:d3_quadtree_flutter/d3_quadtree_flutter.dart';
import 'package:quiver/core.dart';

class Node implements IPoint {
  Node({
    required this.id,
    required this.name,
    this.x = double.nan,
    this.y = double.nan,
    this.index,
    this.vx = 0,
    this.vy = 0,
    this.fx,
    this.fy,
  }) {
    if (vx.isNaN) vx = 0;
    if (vy.isNaN) vy = 0;
  }

  final String id; // ID của node
  final String name; // Tên hiển thị

  int? index;
  double x, y, vx, vy;
  double? fx, fy;

  @override
  Node get copy =>
      Node(id: id, name: name, x: x, y: y, index: index, vx: vx, vy: vy);

  @override
  bool get isNaN => x.isNaN || y.isNaN;

  @override
  bool operator ==(Object o) =>
      o is Node &&
      id == o.id &&
      x == o.x &&
      y == o.y &&
      index == o.index &&
      vx == o.vx &&
      vy == o.vy;

  @override
  int get hashCode => hashObjects([id, x, y, index, vx, vy]);

  @override
  String toString() {
    return {
      'id': id,
      'name': name,
      'index': index,
      'position': '($x, $y)',
      'velocity': '($vx, $vy)',
    }.toString();
  }
}
