import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_bluetooth_serial_plus/flutter_bluetooth_serial_plus.dart';
import 'package:uni_application/data/devices.dart';
import 'package:uni_application/data/graphic.dart';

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
  bool isEnabled = true;
  List<String> consoleMessages = [];
  String? deviceType;

  //Send data to the HC05 function
  void sendData(String data) async {
    if (connection != null && connection!.isConnected) {
      connection!.output.add(Uint8List.fromList(data.codeUnits));
      await connection!.output.allSent;
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: Duration(milliseconds: 110),
          content: Center(
            child: Text(
              " ${(data == '1') ? 'Turned on' : (data == '0' ? 'Turned off' : 'Refreshed')}",
            ),
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  // Disconnect function
  void disconnect() async {
    await connection?.close();
    setState(() {
      connectedDevice = null;
      connection = null;
      clearData();
    });
  }

  //Select device function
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
        sendData('I');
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

  //Read HC05 data
  void listenData(BluetoothConnection conn) {
    conn.input
        ?.listen((Uint8List data) {
          final message = utf8.decode(data).trim();
          if (message == "SWITCH" || message == "SENSOR") {
            setState(() {
              deviceType = message;
            });
          } else {
            setState(() {
              consoleMessages.add(message.trim());
            });
          }
        })
        .onDone(() {
          if (mounted) {
            setState(() {
              consoleMessages.add("0");
            });
          }
        });
  }

  //Clear the log data when the device is disconnected
  void clearData() {
    consoleMessages = [];
  }

  //Method that disable the button when its pressed
  void handleClick() {
    sendData('2');
    setState(() {
      isEnabled = false;
    });
    Future.delayed(
      Duration(milliseconds: 1500),
      () => {
        setState(() {
          isEnabled = true;
        }),
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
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
            //Select device button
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
            // Mostrar card solo si hay dispositivo conectado
            if (connectedDevice != null)
              SizedBox(
                child: Card(
                  elevation: 15,
                  color: Colors.white,
                  shadowColor: Colors.black,
                  margin: const EdgeInsets.all(16),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        //Devices name and switch button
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
                                const SizedBox(width: 290, height: 20),
                                (deviceType == "SWITCH")
                                    ? Switch(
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
                                      )
                                    :
                                      //Graphic of data received
                                      Column(
                                        children: [
                                          SizedBox(
                                            height: 200,
                                            width: 290,
                                            child: DataGraphic(
                                              data: consoleMessages,
                                            ),
                                          ),
                                          ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              elevation: 5,
                                              backgroundColor: (isEnabled)?Colors.white : Colors.grey,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadiusGeometry.circular(
                                                      10,
                                                    ),
                                              ),
                                            ),
                                            onPressed: () => isEnabled ? handleClick() : null,
                                            child: Text(
                                              'Refresh',
                                              style: TextStyle(
                                                color: (isEnabled)?Colors.black : Colors.white,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(width: 300, height: 20),
                        //Disconnect button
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
