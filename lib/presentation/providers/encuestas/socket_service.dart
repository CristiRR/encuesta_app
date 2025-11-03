
import 'package:flutter/material.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;


enum ServerStatus {
  Online,
  Offline,
  Connecting
}


class SocketService with  ChangeNotifier {

  ServerStatus _serverStatus = ServerStatus.Connecting;
  ServerStatus get serverStatus => _serverStatus;

  late io.Socket _socket;
   io.Socket get socket => this._socket;
  Function get emit => this._socket.emit;

  SocketService() {
    _initConfig();
  }

  void _initConfig() {
    _socket = io.io('https://3e62bb927a10.ngrok-free.app/', <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': true,
    });


    this._socket.on('connect', (_) {
      this._serverStatus = ServerStatus.Online;
      notifyListeners();
    });

    this._socket.on('disconnect', (_) {
      this._serverStatus = ServerStatus.Offline;
      notifyListeners();
    });
  }


}
