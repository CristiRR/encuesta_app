import 'package:encuestas/models/encuesta.dart';
import 'package:encuestas/presentation/providers/encuestas/socket_service.dart';
import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Encuesta> preguntas = [];

  @override
  void initState() {
    final socketService = Provider.of<SocketService>(context, listen: false);

    socketService.socket.on('active-bands', (payload) {
      preguntas = (payload as List).map((e) => Encuesta.fromMap(e)).toList();
      setState(() {});
    });

    super.initState();
  }

  @override
  void dispose() {
    final socketService = Provider.of<SocketService>(context, listen: false);
    socketService.socket.off('active-bands');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final socketService = Provider.of<SocketService>(context);

    final hasQuestions = preguntas.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Encuesta'),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 10),
            child: socketService.serverStatus == ServerStatus.Online
                ? Icon(Icons.check_circle, color: Colors.green)
                : const Icon(Icons.offline_bolt, color: Colors.red),
          ),
        ],
      ),
      body: hasQuestions
          ? Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _showGraph(),

              SizedBox(height: 30),


              Expanded(
                child: ListView.builder(
                    itemCount: preguntas.length,
                    itemBuilder: (context, index) {
                      final pregunta = preguntas[index];
                      return ListTile(
                        title: Text(pregunta.nombre, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                        subtitle: Text('Tap para votar'),
                        trailing: Text('${pregunta.votos} votes'),
                        onTap: () => socketService.emit('vote-band', {'id': pregunta.id}),
                      );
                    },
                  ),
              ),
            ],
          )
          : const Center(
              child: Text('No hay preguntas disponibles'),
            ),
    );
  }



  Widget _showGraph() {

    final dataMap = <String, double>{
      for (final band in preguntas) band.nombre: band.votos.toDouble(),
    };

    final colorList = [
      Colors.blue.shade50,
      Colors.blue.shade200,
      Colors.pink.shade50,
      Colors.pink.shade200,
      Colors.yellow.shade50,
      Colors.yellow.shade200,
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: PieChart(
        dataMap: dataMap,
        animationDuration: const Duration(milliseconds: 800),
        chartValuesOptions: ChartValuesOptions(
          showChartValuesInPercentage: true,
          showChartValues: true,
          showChartValuesOutside: false,
          chartValueBackgroundColor: Colors.grey.shade200,
          decimalPlaces: 0,
        ),
        legendOptions: LegendOptions(
          showLegendsInRow: false,
          legendPosition: LegendPosition.right,
          showLegends: true,
          legendTextStyle: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        colorList: colorList,
        chartType: ChartType.ring,
      ),
    );
  }



}
