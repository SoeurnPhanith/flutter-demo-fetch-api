import 'dart:convert';

import 'package:api/model/products.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  final urlProduct = "https://fakestoreapi.com/products"; // API

  Future<List<Product>> getProduct() async {
    final url = Uri.parse(urlProduct); //convert urlProduct tv jea uri object
    final respone = await http.get(url); //getData pii api
    List<dynamic> data = jsonDecode(
      respone.body,
    ); //convert pii JSON tv jea String
    return data.map((json) => Product.fromMap(json)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Fetch API',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: Colors.black,
            fontSize: 27,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.grey[300],
      ),
      body: FutureBuilder(
        future: getProduct(),
        builder: (context, snapshot) {
          //data get pii API mk pel builder vea store ler snapshot sin
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  Text(
                    'Please waiting.....',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w500,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            );
            //pel waiting pii API oy vea lort ah vil vil nos
          }
          if (snapshot.hasError) {
            return Center(child: Text('${snapshot.error}'));
          }
          return ListView.builder(
            scrollDirection: Axis.vertical,
            itemCount: snapshot.data!.length, //(!) mean ney tha trov tea mean
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(left: 7, right: 7, top: 5),
                child: Container(
                  width: 450,
                  height: 150,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.grey[300],
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(1, 2),
                        blurRadius: 1,
                        color: Colors.white,
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 15),
                    child: Row(
                      children: [
                        Image.network(
                          '${snapshot.data![index].image}',
                          width: 110,
                          height: 110,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Container(
                            width: 230,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${snapshot.data![index].title}',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  'Price \$ : ${snapshot.data![index].price} ⭐',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black,
                                  ),
                                ),
                                Text(
                                  'Rating : ${snapshot.data![index].rating.rate} ⭐',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.red,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ), //Future builder vea doch tv ng builder tomda dea,
    );
  }
}
