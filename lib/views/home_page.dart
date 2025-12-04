import 'package:doctor/widgets/cardio_widget.dart';
import 'package:doctor/widgets/image_widget.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Localisation',
              style: TextStyle(fontSize: 10),
            ),
            Row(
              children: [
                Icon(Icons.location_on, color: Colors.blue),
                SizedBox(width: 4),
                Text(
                  'New York, USA',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 4),
                Icon(Icons.check, size: 15),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications),
          ),
        ],
      ),
      body: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                      child: TextField(
                            decoration: InputDecoration(
                              labelText: "Search ",
                              prefixIcon: Icon(Icons.search),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                      ),
                  ),
                  SizedBox(width: 10,),
                  Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.blue,
                    ),
                    child: Icon(Icons.tune, color: Colors.white,),
                  )
                ],
              ),
              SizedBox(height: 10,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        'Upcoming Schedule',
                        style: TextStyle(

                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      SizedBox(width: 5,),
                      CircleAvatar(
                        radius: 10,
                        backgroundColor: Colors.blue,
                        child: Text("8", style: TextStyle(color: Colors.white,fontSize: 10),),
                      )
                    ],
                  ),
                  TextButton(
                      onPressed: (){},
                      child: Text(
                        'See All',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.blueGrey,
                        ),
                      ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.lightBlueAccent,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 20,
                              backgroundImage: NetworkImage(
                                'https://media.istockphoto.com/id/1329569957/photo/happy-young-female-doctor-looking-at-camera.jpg?s=2048x2048&w=is&k=20&c=lLDip_snF-yOYrYLufFC4_-bcKqjK0jeKoekLGmDQcY=',
                              ),
                            ),
                            SizedBox(width: 6),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Dr Alana Rueler',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Dentist Consultation',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: Colors.white,
                          child: Icon(Icons.phone, color: Colors.blue),
                        ),
                      ],
                    ),

                    SizedBox(height: 4),
                    Container(
                      width: double.infinity,
                      height: 30,
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.deepPurple,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.calendar_month, color: Colors.white),
                              SizedBox(width: 5),
                              Text(
                                'Monday, 26 July',
                                style: TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                          Container(
                            width: 2,
                            height: 12,
                            decoration: BoxDecoration(
                              color: Colors.white,
                            ),
                          ),
                          Row(
                            children: [
                              Icon(Icons.access_time, color: Colors.white),
                              SizedBox(width: 5),
                              Text(
                                '10:00 - 11:00',
                                style: TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Doctor Speciality',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  TextButton(
                      onPressed: () {},
                      child:Text(
                        'See All',
                        style: TextStyle(
                          color: Colors.blueGrey,
                          fontSize: 15,
                        ),
                      ),
                  ),
                ],
              ),
              SizedBox(height: 10,),
              Container(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        CardioWidget(icon: Icons.diamond_outlined),
                        Text(
                          'Dentist',
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        CardioWidget(icon: Icons.heart_broken_rounded),
                        Text(
                          'Cardiologies',
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        CardioWidget(icon: Icons.rice_bowl),
                        Text(
                          'Orthopedie',
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        CardioWidget(icon: Icons.hive),
                        Text(
                          'Neurologie',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Nearby Hospitais',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  TextButton(
                      onPressed: () {},
                      child:Text(
                        'Seel All',
                        style: TextStyle(
                          color: Colors.blueGrey,
                          fontSize: 15,
                        ),
                      ),
                  ),
                ],
              ),
              GridView.count(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                crossAxisSpacing: 10.0,
                children: [
                  ImageWidget(
                      imageUrl: Image(image: AssetImage("assets/images/salle1.jpg",
                      ),
                        fit: BoxFit.cover,
                        //width: double.infinity,
                        //height: 20,
                      ),
                      icon: Icons.star,
                      num: "4.8",
                      couleur: Colors.white,
                      couleur1: Colors.yellow,
                      title: "ElevateDental",
                  ),
                  ImageWidget(
                    imageUrl: Image(image: AssetImage("assets/images/hap.jpg",
                    ),
                      fit: BoxFit.cover,
                      //width: double.infinity,
                      //height: 20,
                    ),
                    icon: Icons.star,
                    num: "4.8",
                    couleur: Colors.white,
                    couleur1: Colors.yellow,
                    title: "DentaCare Clinic",
                  ),
                ],

              ),
            ],
          ),
      ),
      bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.blue,
          items: [
            BottomNavigationBarItem(
              icon: Icon(
                Icons.home,
              ),
              label:'acceuil',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.pin_drop,
              ),
              label: 'Explorer',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.calendar_month,
              ),
              label: 'calendrier',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.pin,
              ),
              label: 'outils',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.person,
              ),
              label: 'patient',
            ),
          ]),
    );
  }
}
