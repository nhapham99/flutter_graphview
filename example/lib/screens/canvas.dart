import 'dart:async';
import 'dart:convert';

import 'package:example/widgets/node_hit_test.dart';
import 'package:example/widgets/simulation_canvas.dart';
import 'package:example/widgets/simulation_canvas_object.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_graphview/flutter_graphview.dart' as f;

class CanvasScreen extends StatefulWidget {
  const CanvasScreen({Key? key}) : super(key: key);

  @override
  _CanvasScreenState createState() => _CanvasScreenState();
}

class _CanvasScreenState extends State<CanvasScreen>
    with TickerProviderStateMixin {
  late final Ticker _ticker;
  late final f.ForceSimulation simulation;
  late final List<f.Edge> edges;
  late final Map<String, int> edgeCountsMap;
  late final int maxEdgeCount;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final size = MediaQuery.of(context).size;

    final jsonData = r'''
[
        {
            "_id": "6642cc7d594c7cd3614fdb57",
            "unitName": "Tập hợp số tự nhiên",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfb995736244389f47be3",
                    "gradeName": "Lớp 10",
                    "unitId": "68008358a78dd299a0aba9ae",
                    "unitName": "Mệnh đề và tập hợp",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "6645c2ca594c7cd3614fdc0c",
            "unitName": "Làm quen với biến cố và xác suất",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfb995736244389f47be3",
                    "gradeName": "Lớp 10",
                    "unitId": "68008470a78dd299a0aba9b4",
                    "unitName": "Đại số tổ hợp",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "6645c314d452e68fbfc1a1b1",
            "unitName": "Quan hệ giữa các yếu tố trong một tam giác",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfb995736244389f47be3",
                    "gradeName": "Lớp 10",
                    "unitId": "680083b4a78dd299a0aba9b0",
                    "unitName": "Hệ thức lượng trong tam giác",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "6646cf741df51cfe1aece64c",
            "unitName": "Góc và đường thẳng song song",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfb995736244389f47be3",
                    "gradeName": "Lớp 10",
                    "unitId": "67ed0a8a3817a3c208d37981",
                    "unitName": "Vectơ",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "665988d01df51cfe1aece71c",
            "unitName": "Những hình hình học cơ bản",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfb995736244389f47be3",
                    "gradeName": "Lớp 10",
                    "unitId": "67ed0a8a3817a3c208d37981",
                    "unitName": "Vectơ",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "665d30331df51cfe1aece7c3",
            "unitName": "Một số hình khối trong thực tiễn",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfba75736244389f47be4",
                    "gradeName": "Lớp 11",
                    "unitId": "6800852ea78dd299a0aba9b9",
                    "unitName": "Quan hệ song song trong không gian",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "66753f49babcce151ff82290",
            "unitName": "Phương trình bậc nhất và hàm số bậc nhất",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfb995736244389f47be3",
                    "gradeName": "Lớp 10",
                    "unitId": "68008437a78dd299a0aba9b2",
                    "unitName": "Hàm số, đồ thị và ứng dụng",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "66753fe93c03cf351d8358f5",
            "unitName": "Mở đầu về tính xác suất của biến cố",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfb995736244389f47be3",
                    "gradeName": "Lớp 10",
                    "unitId": "68008470a78dd299a0aba9b4",
                    "unitName": "Đại số tổ hợp",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "6675431a3c03cf351d8358f6",
            "unitName": "Hàm số$$y = ax^{2}.$$Phương trình bậc hai một ẩn",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfb995736244389f47be3",
                    "gradeName": "Lớp 10",
                    "unitId": "68008437a78dd299a0aba9b2",
                    "unitName": "Hàm số, đồ thị và ứng dụng",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "6675438cbabcce151ff82291",
            "unitName": "Xác suất của biến cố trong một số mô hình xác suất đơn giản",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfb995736244389f47be3",
                    "gradeName": "Lớp 10",
                    "unitId": "68008470a78dd299a0aba9b4",
                    "unitName": "Đại số tổ hợp",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "6683aabb84a58e2685a133cc",
            "unitName": "Hệ thức lượng trong tam giác",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfb995736244389f47be3",
                    "gradeName": "Lớp 10",
                    "unitId": "680083b4a78dd299a0aba9b0",
                    "unitName": "Hệ thức lượng trong tam giác",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "6683aaddcd16b455b9be6e48",
            "unitName": "Một số hình khối trong thực tiễn",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfba75736244389f47be4",
                    "gradeName": "Lớp 11",
                    "unitId": "6800852ea78dd299a0aba9b9",
                    "unitName": "Quan hệ song song trong không gian",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "6690f0b5cd16b455b9be6ee6",
            "unitName": "Định lí Thales",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfb995736244389f47be3",
                    "gradeName": "Lớp 10",
                    "unitId": "67ed0a8a3817a3c208d37981",
                    "unitName": "Vectơ",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "6690f121cd16b455b9be6ee7",
            "unitName": "Tần số và tần số tương đối",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfb995736244389f47be3",
                    "gradeName": "Lớp 10",
                    "unitId": "6800840ca78dd299a0aba9b1",
                    "unitName": "Các số đặc trưng của mẫu số liệu không ghép nhóm",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "669882d884a58e2685a1354f",
            "unitName": "Căn bậc hai và căn bậc ba",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfb995736244389f47be3",
                    "gradeName": "Lớp 10",
                    "unitId": "68008398a78dd299a0aba9af",
                    "unitName": "BPT và hệ BPT bậc nhất hai ẩn",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "669dc8469a7d3489dd406689",
            "unitName": "Tứ giác",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfb995736244389f47be3",
                    "gradeName": "Lớp 10",
                    "unitId": "67ed0a8a3817a3c208d37981",
                    "unitName": "Vectơ",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "669f659a9a7d3489dd406726",
            "unitName": "Phương trình và bất phương trình bậc nhất một ẩn",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfb995736244389f47be3",
                    "gradeName": "Lớp 10",
                    "unitId": "68008398a78dd299a0aba9af",
                    "unitName": "BPT và hệ BPT bậc nhất hai ẩn",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "66a311a89a7d3489dd4067db",
            "unitName": "Phương trình và hệ phương trình bậc nhất hai ẩn",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfb995736244389f47be3",
                    "gradeName": "Lớp 10",
                    "unitId": "68008398a78dd299a0aba9af",
                    "unitName": "BPT và hệ BPT bậc nhất hai ẩn",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "67ed0a8a3817a3c208d37981",
            "unitName": "Vectơ",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfb995736244389f47be3",
                    "gradeName": "Lớp 10",
                    "unitId": "68008453a78dd299a0aba9b3",
                    "unitName": "Phương pháp toạ độ trong mặt phẳng",
                    "type": "next"
                },
                {
                    "gradeId": "67ecfbbf5736244389f47be5",
                    "gradeName": "Lớp 12",
                    "unitId": "680085f4a78dd299a0aba9c0",
                    "unitName": "Véctơ và hệ trục toạ độ trong không gian",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "68008358a78dd299a0aba9ae",
            "unitName": "Mệnh đề và tập hợp",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfb995736244389f47be3",
                    "gradeName": "Lớp 10",
                    "unitId": "68008398a78dd299a0aba9af",
                    "unitName": "BPT và hệ BPT bậc nhất hai ẩn",
                    "type": "next"
                },
                {
                    "gradeId": "67ecfb995736244389f47be3",
                    "gradeName": "Lớp 10",
                    "unitId": "68008470a78dd299a0aba9b4",
                    "unitName": "Đại số tổ hợp",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "680083b4a78dd299a0aba9b0",
            "unitName": "Hệ thức lượng trong tam giác",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfb995736244389f47be3",
                    "gradeName": "Lớp 10",
                    "unitId": "67ed0a8a3817a3c208d37981",
                    "unitName": "Vectơ",
                    "type": "next"
                },
                {
                    "gradeId": "67ecfba75736244389f47be4",
                    "gradeName": "Lớp 11",
                    "unitId": "680084c1a78dd299a0aba9b6",
                    "unitName": "Hàm số lượng giác và phương trình lượng giác",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "6800840ca78dd299a0aba9b1",
            "unitName": "Các số đặc trưng của mẫu số liệu không ghép nhóm",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfba75736244389f47be4",
                    "gradeName": "Lớp 11",
                    "unitId": "6800850da78dd299a0aba9b8",
                    "unitName": "Các số đặc trưng đo xu thê trung tâm của mẫu số liệu ghép nhóm",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "68008437a78dd299a0aba9b2",
            "unitName": "Hàm số, đồ thị và ứng dụng",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfba75736244389f47be4",
                    "gradeName": "Lớp 11",
                    "unitId": "680084c1a78dd299a0aba9b6",
                    "unitName": "Hàm số lượng giác và phương trình lượng giác",
                    "type": "next"
                },
                {
                    "gradeId": "67ecfba75736244389f47be4",
                    "gradeName": "Lớp 11",
                    "unitId": "6800854ca78dd299a0aba9ba",
                    "unitName": "Giới hạn. Hàm số liên tục",
                    "type": "next"
                },
                {
                    "gradeId": "67ecfba75736244389f47be4",
                    "gradeName": "Lớp 11",
                    "unitId": "6800856ba78dd299a0aba9bb",
                    "unitName": "Hàm số mũ và hàm số lôgarit",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "68008453a78dd299a0aba9b3",
            "unitName": "Phương pháp toạ độ trong mặt phẳng",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfbbf5736244389f47be5",
                    "gradeName": "Lớp 12",
                    "unitId": "6800864aa78dd299a0aba9c3",
                    "unitName": "Phương pháp toạ độ trong không gian",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "68008470a78dd299a0aba9b4",
            "unitName": "Đại số tổ hợp",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfb995736244389f47be3",
                    "gradeName": "Lớp 10",
                    "unitId": "68008494a78dd299a0aba9b5",
                    "unitName": "Tính xác suất theo định nghĩa cổ điển",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "68008494a78dd299a0aba9b5",
            "unitName": "Tính xác suất theo định nghĩa cổ điển",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfba75736244389f47be4",
                    "gradeName": "Lớp 11",
                    "unitId": "680085a1a78dd299a0aba9bd",
                    "unitName": "Các quy tắc tính xác suất",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "680084c1a78dd299a0aba9b6",
            "unitName": "Hàm số lượng giác và phương trình lượng giác",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfba75736244389f47be4",
                    "gradeName": "Lớp 11",
                    "unitId": "680085bea78dd299a0aba9be",
                    "unitName": "Đạo hàm",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "680084efa78dd299a0aba9b7",
            "unitName": "Dãy số. Cấp số cộng và cấp số nhân",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfba75736244389f47be4",
                    "gradeName": "Lớp 11",
                    "unitId": "6800854ca78dd299a0aba9ba",
                    "unitName": "Giới hạn. Hàm số liên tục",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "6800850da78dd299a0aba9b8",
            "unitName": "Các số đặc trưng đo xu thê trung tâm của mẫu số liệu ghép nhóm",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfbbf5736244389f47be5",
                    "gradeName": "Lớp 12",
                    "unitId": "68008613a78dd299a0aba9c1",
                    "unitName": "Các số đặc trưng đo mức độ phân tán của mẫu số liệu ghép nhóm",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "6800852ea78dd299a0aba9b9",
            "unitName": "Quan hệ song song trong không gian",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfba75736244389f47be4",
                    "gradeName": "Lớp 11",
                    "unitId": "68008589a78dd299a0aba9bc",
                    "unitName": "Quan hệ vuông góc trong không gian",
                    "type": "next"
                },
                {
                    "gradeId": "67ecfbbf5736244389f47be5",
                    "gradeName": "Lớp 12",
                    "unitId": "680085f4a78dd299a0aba9c0",
                    "unitName": "Véctơ và hệ trục toạ độ trong không gian",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "6800854ca78dd299a0aba9ba",
            "unitName": "Giới hạn. Hàm số liên tục",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfba75736244389f47be4",
                    "gradeName": "Lớp 11",
                    "unitId": "680085bea78dd299a0aba9be",
                    "unitName": "Đạo hàm",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "6800856ba78dd299a0aba9bb",
            "unitName": "Hàm số mũ và hàm số lôgarit",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfba75736244389f47be4",
                    "gradeName": "Lớp 11",
                    "unitId": "680085bea78dd299a0aba9be",
                    "unitName": "Đạo hàm",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "68008589a78dd299a0aba9bc",
            "unitName": "Quan hệ vuông góc trong không gian",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfbbf5736244389f47be5",
                    "gradeName": "Lớp 12",
                    "unitId": "680085f4a78dd299a0aba9c0",
                    "unitName": "Véctơ và hệ trục toạ độ trong không gian",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "680085a1a78dd299a0aba9bd",
            "unitName": "Các quy tắc tính xác suất",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfbbf5736244389f47be5",
                    "gradeName": "Lớp 12",
                    "unitId": "68008660a78dd299a0aba9c4",
                    "unitName": "Xác suất có điều kiện",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "680085bea78dd299a0aba9be",
            "unitName": "Đạo hàm",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfbbf5736244389f47be5",
                    "gradeName": "Lớp 12",
                    "unitId": "680085d8a78dd299a0aba9bf",
                    "unitName": "Ứng dụng của đạo hàm để khảo sát và vẽ đồ thị hàm số",
                    "type": "next"
                },
                {
                    "gradeId": "67ecfbbf5736244389f47be5",
                    "gradeName": "Lớp 12",
                    "unitId": "6800862fa78dd299a0aba9c2",
                    "unitName": "Nguyên hàm và tích phân",
                    "type": "next"
                }
            ]
        },
        {
            "_id": "680085f4a78dd299a0aba9c0",
            "unitName": "Véctơ và hệ trục toạ độ trong không gian",
            "tags": null,
            "destinations": [
                {
                    "gradeId": "67ecfbbf5736244389f47be5",
                    "gradeName": "Lớp 12",
                    "unitId": "6800864aa78dd299a0aba9c3",
                    "unitName": "Phương pháp toạ độ trong không gian",
                    "type": "next"
                }
            ]
        }
    ]
''';
    final data = json.decode(jsonData) as List<dynamic>;

    // Tạo node map
    final nodeMap = <String, f.Node>{};
    for (var item in data) {
      nodeMap[item['_id']] = f.Node(id: item['_id'], name: item['unitName']);
    }

    // Tạo edgeCounts map dựa trên destinations gốc (dùng để tính weight)
    edgeCountsMap = {};
    for (var item in data) {
      edgeCountsMap[item['_id']] = (item['destinations'] as List).length;
    }

    // maxEdgeCount
    maxEdgeCount =
        edgeCountsMap.values.fold(0, (prev, e) => e > prev ? e : prev);

    // Tạo edges chỉ với target tồn tại
    edges = [];
    for (var item in data) {
      final sourceNode = nodeMap[item['_id']]!;
      final destinations = item['destinations'] as List<dynamic>;
      for (var dest in destinations) {
        final targetNode = nodeMap[dest['unitId']];
        if (targetNode != null) {
          edges.add(f.Edge(source: sourceNode, target: targetNode));
        }
      }
    }

    // Tạo simulation
    simulation = f.ForceSimulation(
      phyllotaxisX: size.width / 2,
      phyllotaxisY: size.height / 2,
      phyllotaxisRadius: 120,
    )
      ..nodes = nodeMap.values.toList()
      ..setForce('collide', f.Collide(radius: 20))
      ..setForce('manyBody', f.ManyBody(strength: -200))
      ..setForce(
          'edges', f.Edges(edges: edges, distance: 100) as f.IForce<f.Node>?)
      ..setForce('x', f.XPositioning(x: size.width / 2, strength: 0.02))
      ..setForce('y', f.YPositioning(y: size.height / 2, strength: 0.02))
      ..alphaDecay = 0.01
      ..alpha = 1;

    _ticker = createTicker((_) {
      setState(() {
        simulation.tick();
      });
    })
      ..start();
  }

  final TransformationController _transformationController =
      TransformationController();
  late AnimationController _animationController;
  Animation<Matrix4>? _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800));
  }

  @override
  void dispose() {
    _ticker.dispose();
    _animationController.dispose();
    _transformationController.dispose();
    super.dispose();
  }

  Future<void> moveToNode(String nodeId) async {
    final target = simulation.nodes.firstWhere((n) => n.id == nodeId);
    final size = MediaQuery.of(context).size;
    final centerOffset = size.center(Offset.zero);

    final currentMatrix = _transformationController.value.clone();

    // Zoom cuối cố định
    const finalScale = 1.5;
    // Zoom out tạm thời trước khi pan
    const zoomOutScale = 1.0;

    // Tọa độ node hiện tại
    final nodeOffset = Offset(target.x, target.y);

    // Matrix zoom out + pan tới node (tỉ lệ zoomOutScale)
    final zoomOutOffset = Offset(
      centerOffset.dx - nodeOffset.dx * zoomOutScale,
      centerOffset.dy - nodeOffset.dy * zoomOutScale,
    );
    final zoomOutMatrix = Matrix4.identity()
      ..translate(zoomOutOffset.dx, zoomOutOffset.dy)
      ..scale(zoomOutScale);

    // Matrix cuối: pan tới node + scale cố định
    final finalOffset = Offset(
      centerOffset.dx - nodeOffset.dx * finalScale,
      centerOffset.dy - nodeOffset.dy * finalScale,
    );
    final finalMatrix = Matrix4.identity()
      ..translate(finalOffset.dx, finalOffset.dy)
      ..scale(finalScale);

    // Animation tween: currentMatrix → zoomOut → finalMatrix
    final tween = TweenSequence<Matrix4>([
      TweenSequenceItem(
        tween: Matrix4Tween(begin: currentMatrix, end: zoomOutMatrix)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Matrix4Tween(begin: zoomOutMatrix, end: finalMatrix)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 50,
      ),
    ]);

    final animation = tween.animate(_animationController);

    void listener() {
      _transformationController.value = animation.value;
    }

    _animationController
      ..duration = const Duration(milliseconds: 1000)
      ..reset()
      ..addListener(listener)
      ..forward();

    await _animationController.forward().orCancel;
    _animationController.removeListener(listener);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        color: Colors.white,
        width: size.width,
        height: size.height,
        child: Stack(
          children: [
            InteractiveViewer(
              transformationController: _transformationController,
              boundaryMargin: const EdgeInsets.all(double.infinity),
              minScale: 0.1,
              maxScale: 5.0,
              panEnabled: true,
              scaleEnabled: true,
              child: SimulationCanvas(
                children: [
                  for (final node in simulation.nodes)
                    if (!node.isNaN)
                      Builder(builder: (_) {
                        final weight = maxEdgeCount == 0
                            ? 0.5
                            : edgeCountsMap[node.id]! / maxEdgeCount;
                        final size = 10 + 20 * weight;
                        return SimulationCanvasObject(
                          node: node,
                          edges: edges.where((e) => e.source == node).toList(),
                          weight: maxEdgeCount == 0
                              ? 0.5
                              : edgeCountsMap[node.id]! / maxEdgeCount,
                          constraints: BoxConstraints.tight(Size(size, size)),
                          child: NodeHitTester(
                            node,
                            onDragUpdate: (update) {
                              node
                                ..fx = update.globalPosition.dx
                                ..fy = update.globalPosition.dy;
                              simulation.alphaTarget = 0.5;
                            },
                            onDragEnd: (_) {
                              node
                                ..fx = null
                                ..fy = null;
                              simulation.alphaTarget = 0;
                            },
                            child: Builder(builder: (context) {
                              return Stack(
                                clipBehavior: Clip.none,
                                alignment: Alignment.center,
                                children: [
                                  Container(
                                    width: size,
                                    height: size,
                                    decoration: BoxDecoration(
                                      color: Colors.blue,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  Positioned(
                                    top: size,
                                    child: SizedBox(
                                      width: 100,
                                      child: Text(
                                        node.name,
                                        maxLines: 2,
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            }),
                          ),
                        );
                      })
                ],
              ),
            ),
            SizedBox(
              width: 300.0,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                itemBuilder: (_, index) => GestureDetector(
                  onTap: () {
                    moveToNode(simulation.nodes[index].id);
                  },
                  child: Text(simulation.nodes[index].name),
                ),
                separatorBuilder: (_, index) => SizedBox(
                  height: 20.0,
                ),
                itemCount: simulation.nodes.length,
                shrinkWrap: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
