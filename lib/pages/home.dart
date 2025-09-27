import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_bluetooth_serial_plus/flutter_bluetooth_serial_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uni_application/data/devices.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  BluetoothDevice? connectedDevice;
  BluetoothConnection? connection;
  bool isConnecting = false;
  bool isTurnedOn = false;
  bool isSwitched = false;
  final List<String> consoleMessages = [];

  // Función para enviar datos al HC-05
  void sendData(String data) async {
    if (connection != null && connection!.isConnected) {
      connection!.output.add(Uint8List.fromList(data.codeUnits));
      await connection!.output.allSent;
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: Duration(milliseconds: 110),
          content: Center(
            child: Text(" ${(data == '1') ? 'Turned on' : 'Turned off'}"),
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  // Función para desconectar
  void disconnect() async {
    await connection?.close();
    setState(() {
      connectedDevice = null;
      connection = null;
    });
  }

  // Función para navegar a dispositivos y seleccionar uno
  void selectDevice() async {
    disconnect();
    disconnect();
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const BluetoothDevicesPage()),
    );

    if (result != null && result is BluetoothDevice) {
      try {
        setState(() => isConnecting = true);
        final conn = await BluetoothConnection.toAddress(result.address);
        setState(() {
          connectedDevice = result;
          connection = conn;
          isConnecting = false;
        });
        listenData(conn);
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 2),
            content: Text('Conectado a ${result.name}'),
          ),
        );
      } catch (e) {
        setState(() => isConnecting = false);
        if (!mounted) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error al conectar')));
      }
    }
  }

  void listenData(BluetoothConnection conn) {
    conn.input
        ?.listen((Uint8List data) {
          final message = utf8.decode(data);
          setState(() {
            consoleMessages.add(message.trim());
          });
        })
        .onDone(() {
          if (mounted) {
            setState(() {
              consoleMessages.add("[Disconnected]");
            });
          }
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Intelligent\n   House',
          style: TextStyle(color: Colors.black, fontSize: 25),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                elevation: 10,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(10),
                ),
                backgroundColor: Colors.white,
              ),
              onPressed: selectDevice,
              child: const Text(
                'Select bounded device',
                style: TextStyle(color: Colors.black),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final prefs = await SharedPreferences.getInstance();
                await prefs.setBool('onboarding_completed', false);
              },
              child: const Text('Reiniciar wizard'),
            ),
            // Mostrar card solo si hay dispositivo conectado
            if (connectedDevice != null)
              Expanded(
                child: Card(
                  elevation: 15,
                  color: Colors.white,
                  shadowColor: Colors.black,
                  margin: const EdgeInsets.all(16),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: 40,
                          children: [
                            Column(
                              children: [
                                Text(
                                  connectedDevice!.name ??
                                      "Dispositivo sin nombre",
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Switch(
                                  value: isSwitched,
                                  activeThumbColor: Colors.amber,
                                  inactiveThumbColor: Colors.white,
                                  activeTrackColor: Colors.green,
                                  inactiveTrackColor: Colors.black,
                                  onChanged: (bool value) {
                                    setState(() {
                                      isSwitched = value;
                                      isTurnedOn = !isTurnedOn;
                                    });
                                    (isTurnedOn == false)
                                        ? sendData('0')
                                        : sendData('1');
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(width: 300, height: 20),
                        // Consola de datos recibidos
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: const EdgeInsets.all(8),
                            child: ListView.builder(
                              itemCount: consoleMessages.length,
                              itemBuilder: (context, index) {
                                return Text(
                                  consoleMessages[index],
                                  style: const TextStyle(
                                    color: Colors.greenAccent,
                                    fontFamily: 'monospace',
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(width: 300, height: 20),
                        ElevatedButton(
                          onPressed: () {
                            disconnect();
                            disconnect();
                          },
                          style: ElevatedButton.styleFrom(
                            elevation: 5,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(10),
                            ),
                            backgroundColor: Colors.red,
                          ),
                          child: const Text(
                            "Disconnect",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
