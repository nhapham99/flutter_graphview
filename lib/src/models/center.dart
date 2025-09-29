// ignore_for_file: public_member_api_docs, avoid_setters_without_getters

import 'package:d3_force_flutter/src/interfaces/force.dart';
import 'package:d3_force_flutter/src/models/node.dart';

class Center<N extends Node> implements IForce<N> {
  Center(
    this.x,
    this.y, {
    double strength = 1,
  }) : _strength = strength;

  @override
  List<N>? nodes;

  double _strength;
  set strength(double strength) => _strength = strength;

  double x, y;

  @override
  void call([double alpha = 1]) {
    double sx = 0;
    double sy = 0;

    for (final node in nodes!) {
      sx += node.x;
      sy += node.y;
    }
    if (n == 0) return;
    sx = (sx / n - x) * _strength;
    sy = (sy / n - y) * _strength;
    for (final node in nodes!) {
      node.x -= sx;
      node.y -= sy;
    }
  }

  @override
  void initialize(List<N> _nodes, _) {
    nodes = _nodes;
  }
}
