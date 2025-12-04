import 'package:flutter/material.dart';
class ProfilePage extends StatefulWidget{
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  TextEditingController controller = TextEditingController();
bool? isChecked = false;
bool switched = false;
double sliderval = 0.0;
  @override
  Widget build(BuildContext context){
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
              ),
           onEditingComplete: (){
                setState(() {
      
                });
           },
            ),
      Text(controller.text,style: TextStyle(color: Colors.green),),
            Checkbox(
              tristate: true,
              value: isChecked, onChanged:(bool? value) {
              setState(() {
                isChecked = value;
              });
            },),
            CheckboxListTile(
              tristate: true,
                title: Text('click me'),
                value: isChecked, onChanged: (bool? value) {
              
              setState(() {
                isChecked = value;
              });
            }
              ),
            Slider.adaptive(
                max:10.0,
                divisions: 10,
                value: sliderval,
                onChanged: (double val){
              setState(() {
                sliderval = val;
              });
              print(sliderval);
            }),
            Switch.adaptive(value: switched,
                onChanged: (bool value){
                 setState(() {
                   switched = value;
                 });
                }
            ),
            SwitchListTile.adaptive(
                title:  Text('damn'),
                value: switched, onChanged: (bool value){
        setState(() {
          switched = value;
        });
      }),
            Image.asset("assets/images/god-of-high-school-jin-mori-han-daewi-yoo-mira-uhdpaper.com-4K-5.2296.jpg"),
            Image.asset("assets/images/god-of-high-school-jin-mori-han-daewi-yoo-mira-uhdpaper.com-4K-5.2296.jpg")
          ],
        ),
      ),
    );
  }
}

