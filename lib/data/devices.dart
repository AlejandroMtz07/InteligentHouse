
import 'package:flutter/material.dart';
import 'package:flutter_bluetooth_serial_plus/flutter_bluetooth_serial_plus.dart';
import 'package:permission_handler/permission_handler.dart';

class BluetoothDevicesPage extends StatefulWidget {
  const BluetoothDevicesPage({super.key});

  @override
  State<BluetoothDevicesPage> createState() => _BluetoothDevicesPageState();
}

class _BluetoothDevicesPageState extends State<BluetoothDevicesPage> {
  List<BluetoothDevice> devices = [];
  BluetoothConnection? connection;
  bool isConnecting = false;
  bool hasPermission = false;

  @override
  void initState() {
    super.initState();
    _checkPermissions();
  }

  Future<void> _checkPermissions() async {
    // Pedir permisos necesarios (Android 12+)
    Map<Permission, PermissionStatus> statuses = await [
      Permission.bluetoothScan,
      Permission.bluetoothConnect,
      Permission.location, // Necesario en Android < 12
    ].request();

    // Verificar si se otorgaron
    bool granted = statuses.values.every((status) => status.isGranted);

    if (granted) {
      setState(() => hasPermission = true);
      _getBondedDevices();
    } else {
      if(!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Permisos de Bluetooth denegados")),
      );
    }
  }

  //Function that set in the state the devices previously bounded
  Future<void> _getBondedDevices() async {
    List<BluetoothDevice> bondedDevices = await FlutterBluetoothSerial.instance.getBondedDevices();
    if (!mounted) return;
    setState(() {
      devices = bondedDevices;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!hasPermission) {
      return const Scaffold(body: Center(child: Text("Waiting for permises...")));
    }
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        centerTitle: true,
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: Colors.black),
        title: const Text("Bluetooth devices",style: TextStyle(color: Colors.white),)
      ),
      body: devices.isEmpty
          ? Center(
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10)
                ),
                alignment: Alignment.center,
                constraints: BoxConstraints(
                  maxHeight: 40,
                  maxWidth: 300
                ),
                child: Text('Theres no devices paired'),
              )
            )
          : ListView.builder(
            padding: EdgeInsets.all(10),
              itemCount: devices.length,
              itemBuilder: (context, index) {
                final device = devices[index];
                return ListTile(
                  title: Text(device.name ?? "Nameless device",style: TextStyle(color: Colors.black),),
                  trailing: ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(Colors.grey),
                      shape: WidgetStateProperty.all(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(10)
                        )
                      )
                    ),
                    onPressed: isConnecting
                        ? null
                        : () => Navigator.pop(context, device),
                    child: const Text("Connect",style: TextStyle(color: Colors.white),),
                  ),
                );
              },
            ),
    );
  }
}
