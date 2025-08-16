import 'package:app_openweathermap_flutter/Quiz.dart';
import 'package:app_openweathermap_flutter/Weather.dart';
import 'package:app_openweathermap_flutter/camera.dart';
import 'package:app_openweathermap_flutter/gallery.dart';
import 'package:flutter/material.dart';
//import './quiz.dart';
//import './weather.dart';
void main() => runApp(MaterialApp(
  home: MyApp(),
));
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('First App'),
          backgroundColor: Colors.orange,
        ),
        body: Center(
            child: Text(
              'Hello',
              style: TextStyle(fontSize: 30),
              textAlign: TextAlign.center,
            )),
        drawer: Drawer(
          child: ListView(
            children: <Widget>[
               DrawerHeader(
                child: Center(
                  child: CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage("./images/profile.jpg"),
                  ),
                ),
                decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [Colors.orange, Colors.white])),
              ),
              ListTile(
                  title: Text(
                    'Quiz', style: TextStyle(fontSize: 18),
                  ),
                  trailing: Icon(Icons.arrow_right),
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.push(
                        context, MaterialPageRoute(builder: (context) => Quiz(5)));
                  }),
              ListTile(
                  title: Text(
                    'Weather',style: TextStyle(fontSize: 18),
                  ),
                  trailing: Icon(Icons.arrow_right),
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Weather("Marrakech")));
                  }),
              ListTile(
                  title: Text(
                    'Gallery',style: TextStyle(fontSize: 18),
                  ),
                  trailing: Icon(Icons.arrow_right),
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Gallery()));
                  }),
              ListTile(
                  title: Text(
                    'Camera',style: TextStyle(fontSize: 18),
                  ),
                  trailing: Icon(Icons.arrow_right),
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.push(context, MaterialPageRoute(builder: (context) => CameraPage()));
                  })
            ],
          ),
        )
    );
  }
}