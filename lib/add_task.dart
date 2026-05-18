import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/cupertino.dart';
import 'package:to_do/home.dart';

class AddTask extends StatefulWidget {
  late String username;

  AddTask({super.key, required this.username});

  List<Map<String, dynamic>> tasks = [];

  @override
  State<AddTask> createState() => _AddTaskState();
}

class _AddTaskState extends State<AddTask> {
  late DateTime selectedDate;
  late String selectedTime;
  late IconData selectedIcon;
  late Image selectedImage;

  int _selectedImageIndex = 0;

  final List<IconData> _categoryIcons = [
    // a list of icons that can be used instead of images
    Icons.work,
    Icons.school,
    Icons.sports_gymnastics,
    Icons.accessible_forward_outlined,
  ];

  final List<Image> images = [
    Image.asset("imgs/eat.jpeg", width: 50, height: 50, fit: BoxFit.cover),
    Image.asset("imgs/code.jpeg", width: 50, height: 50, fit: BoxFit.cover),
    Image.asset(
      "imgs/read_book.jpeg",
      width: 50,
      height: 50,
      fit: BoxFit.cover,
    ),
    Image.asset(
      "imgs/take_pill.jpeg",
      width: 50,
      height: 50,
      fit: BoxFit.cover,
    ),
    Image.asset("other.png", width: 50, height: 50, fit: BoxFit.cover),
  ];

  TextEditingController _taskNameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF9F7F2),
      body: Column(
        children: [
          Container(
            color: Color(0xFF152E3D),
            padding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Add Task",
                  style: GoogleFonts.montserrat(
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFE6CA9A),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    final addedTask = {
                      "task": _taskNameController.text,
                      "time": selectedTime,
                      "date":
                          "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
                      "img": selectedImage,
                    };
                    Navigator.pop(context, addedTask);
                  },
                  icon: Icon(
                    Icons.add_rounded,
                    size: 40,
                    color: Color(0xFFE6CA9A),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                ListTile(
                  leading: Text(
                    "Task name",
                    style: GoogleFonts.montserrat(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  title: TextField(controller: _taskNameController),
                ),
                ListTile(
                  leading: Text(
                    "Task Date",
                    style: GoogleFonts.montserrat(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  title: CalendarDatePicker(
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2030),
                    onDateChanged: (newDate) {
                      setState(() {
                        selectedDate = newDate;
                      });
                    },
                  ),
                ),
                ListTile(
                  leading: Text(
                    "Task Time",
                    style: GoogleFonts.montserrat(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  title: SizedBox(
                    height: 150,
                    child: CupertinoDatePicker(
                      mode: CupertinoDatePickerMode.time,
                      initialDateTime: DateTime.now(),
                      onDateTimeChanged: (newTime) {
                        selectedTime = "${newTime.hour}:${newTime.minute}";
                      },
                    ),
                  ),
                ),
                ListTile(
                  leading: Text(
                    "Task Image",
                    style: GoogleFonts.montserrat(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  title: Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 60,
                          child: ListView.builder(
                            // a list that shows images user can choose
                            scrollDirection: Axis.horizontal,
                            itemCount: images.length,
                            itemBuilder: (context, index) {
                              bool isSelected =
                                  _selectedImageIndex ==
                                  index; // checking which image from the image list is currently selected
                              return IconButton(
                                onPressed: () {
                                  setState(() {
                                    _selectedImageIndex = index;
                                    selectedImage = images[index];
                                  });
                                },
                                icon: ClipOval(child: images[index]),
                                //wrapping the image in a circular container for better visuals
                                iconSize: 20,
                                style: IconButton.styleFrom(
                                  backgroundColor: isSelected
                                      ? Color(
                                          0xFFAACD7C,
                                        ) //change the background color of the selected image
                                      : Colors
                                            .transparent, //keeping background color of unselected images transparent
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 1,
        backgroundColor: Color(0xFF152E3D),
        labelTextStyle: WidgetStateProperty.all(
          TextStyle(color: Color(0xFFE6CA9A)),
        ),
        indicatorColor: Color(0xFFBD574A),

        destinations: [
          NavigationDestination(
            icon: IconButton(
              onPressed: () {
                final addedTask = null;
                Navigator.pop(context, addedTask);
              },
              icon: Icon(Icons.toc, color: Color(0xFFE6CA9A), size: 30),
            ),
            label: "Home",
          ),
          NavigationDestination(
            icon: IconButton(
              onPressed: () {},
              icon: Icon(Icons.add_rounded, color: Color(0xFFE6CA9A), size: 30),
            ),
            label: "Add",
          ),
        ],
      ),
    );
  }
}
