import 'package:flutter/material.dart';
import 'package:graphview/GraphView.dart';

class AlternatePage extends StatelessWidget {
  final Graph graph = Graph()..isTree = true;
  final BuchheimWalkerConfiguration builder = BuchheimWalkerConfiguration();
  AlternatePage() {
    final direkturUtama = Node.Id('Direktur Utama');

    final direktur1 = Node.Id('Direktur 1');
    final direktur2 = Node.Id('Direktur 2');
    final direktur3 = Node.Id('Direktur 3');
    final direktur4 = Node.Id('Direktur 4');
    final direktur5 = Node.Id('Direktur 5');
    final direktur6 = Node.Id('Direktur 6');
    final direktur7 = Node.Id('Direktur 7');

    graph.addEdge(direkturUtama, direktur1);
    graph.addEdge(direkturUtama, direktur2);
    graph.addEdge(direkturUtama, direktur3);
    graph.addEdge(direkturUtama, direktur4);
    graph.addEdge(direkturUtama, direktur5);
    graph.addEdge(direkturUtama, direktur6);
    graph.addEdge(direkturUtama, direktur7);

    graph.addEdge(direktur1, Node.Id('Kepala Divisi 1.1'));
    graph.addEdge(direktur1, Node.Id('Kepala Divisi 1.2'));

    graph.addEdge(direktur2, Node.Id('Kepala Divisi 2.1'));
    graph.addEdge(direktur2, Node.Id('Kepala Divisi 2.2'));

    graph.addEdge(direktur3, Node.Id('Kepala Divisi 3.1'));
    graph.addEdge(direktur3, Node.Id('Kepala Divisi 3.2'));

    graph.addEdge(direktur4, Node.Id('Kepala Divisi 4.1'));
    graph.addEdge(direktur4, Node.Id('Kepala Divisi 4.2'));

    graph.addEdge(direktur5, Node.Id('Kepala Divisi 5.1'));
    graph.addEdge(direktur5, Node.Id('Kepala Divisi 5.2'));

    graph.addEdge(direktur6, Node.Id('Kepala Divisi 6.1'));
    graph.addEdge(direktur6, Node.Id('Kepala Divisi 6.2'));

    graph.addEdge(direktur7, Node.Id('Kepala Divisi 7.1'));
    graph.addEdge(direktur7, Node.Id('Kepala Divisi 7.2'));

    builder
      ..siblingSeparation = (20)
      ..levelSeparation = (40)
      ..subtreeSeparation = (20)
      ..orientation = BuchheimWalkerConfiguration.ORIENTATION_LEFT_RIGHT;
  }

  @override
  Widget build(BuildContext context) {
     return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Struktur Organisasi')),
        body: InteractiveViewer(
          constrained: true,
          boundaryMargin: EdgeInsets.all(100),
          minScale: 0.01,
          maxScale: 5.0,
          child: GraphView(
            graph: graph,
            algorithm: BuchheimWalkerAlgorithm(builder, TreeEdgeRenderer(builder)),
            builder: (Node node) {
              return orgBox(node.key!.value as String);
            },
          ),
        ),
      ),
    );
  }
   Widget orgBox(String title) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.indigo.shade400,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        title,
        style: TextStyle(color: Colors.white),
      ),
    );
  }
}
