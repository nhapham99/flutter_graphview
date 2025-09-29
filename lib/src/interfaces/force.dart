import '../../flutter_graphview.dart';

abstract class IForce<N extends Node> {
  IForce._();

  List<N>? nodes;

  void initialize(List<N> _nodes, LCG? random);
  void call([double alpha = 1]);
}

extension IForceX<N extends Node> on IForce<N> {
  int get n => nodes?.length ?? 0;
}
