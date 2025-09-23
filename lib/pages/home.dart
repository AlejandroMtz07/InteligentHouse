import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bluetooth_serial_plus/flutter_bluetooth_serial_plus.dart';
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

  // Función para enviar datos al HC-05
  void sendData(String data) async {
    if (connection != null && connection!.isConnected) {
      connection!.output.add(Uint8List.fromList(data.codeUnits));
      await connection!.output.allSent;
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: Duration(milliseconds: 70),
          content: Text(" ${(data == '1') ? 'Turned on' : 'Turned off'}"),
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
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
        title: const Text(
          'Intelligent \n Greenhouse',
          style: TextStyle(color: Colors.white, fontSize: 25),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(Colors.white),
              ),
              onPressed: selectDevice,
              child: const Text(
                'Seleccionar dispositivo',
                style: TextStyle(color: Colors.black),
              ),
            ),
            const SizedBox(height: 20),
            // Mostrar card solo si hay dispositivo conectado
            if (connectedDevice != null)
              Card(
                color: Colors.white,
                margin: const EdgeInsets.all(16),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        connectedDevice!.name ?? "Dispositivo sin nombre",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 300, height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 30,
                        children: [
                          ElevatedButton(
                            style: ButtonStyle(
                              backgroundColor: WidgetStatePropertyAll(
                                Colors.white,
                              ),
                            ),
                            onPressed: () => sendData('1'),
                            child: Text(
                              'Turn on',
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                          ElevatedButton(
                            style: ButtonStyle(
                              backgroundColor: WidgetStatePropertyAll(
                                Colors.black,
                              ),
                            ),
                            onPressed: () => sendData('0'),
                            child: Text(
                              'Turn off',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 300, height: 20),
                      ElevatedButton(
                        onPressed: disconnect,
                        style: ElevatedButton.styleFrom(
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
          ],
        ),
      ),
    );
  }
}
