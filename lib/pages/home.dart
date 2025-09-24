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
  bool isTurnedOn = false;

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
            child: Text(" ${(data == '1') ? 'Turned on' : 'Turned off'}")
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
                  borderRadius: BorderRadiusGeometry.circular(10)
                ),
                backgroundColor: Colors.white,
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
                elevation: 10,
                color: Colors.white,
                shadowColor: Colors.black,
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
                            style: ElevatedButton.styleFrom(
                              elevation: 5,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(10)
                              ),
                              backgroundColor: ((isTurnedOn) ? Colors.green : Colors.white),
                            ),
                            onPressed: () => {
                              setState(() {
                                isTurnedOn = true;
                              }),
                              sendData('1')
                            },
                            child: Text(
                              'Turn on',
                              style: TextStyle(color: (isTurnedOn)?Colors.white:Colors.black),
                            ),
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              elevation: 5,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(10)
                              ),
                              backgroundColor: (isTurnedOn == false) ? Colors.green : Colors.white,
                            ),
                            onPressed: () => {
                              setState(() {
                                isTurnedOn = false;
                              }),
                              sendData('0')
                            },
                            child: Text(
                              'Turn off',
                              style: TextStyle(color: (isTurnedOn)?Colors.black:Colors.white),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 300, height: 20),
                      ElevatedButton(
                        onPressed: disconnect,
                        style: ElevatedButton.styleFrom(
                          elevation: 5,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(10)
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
          ],
        ),
      ),
    );
  }
}
