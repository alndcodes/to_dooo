import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'add_task.dart';

class Home extends StatefulWidget {
  final String username;

  Home({super.key, required this.username}); // getting username from prev. page

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Map<String, dynamic>> tasks = [
    // a list of map storing tasks.
    {
      "task": "Eat a snack",
      "time": "12:20",
      "date": "10/10/2020",
      "img": Image.asset(
        "imgs/eat.jpeg",
        width: 50,
        height: 50,
        fit: BoxFit.cover,
      ),
    },
    {
      "task": "study",
      "time": "13:20",
      "date": "30/10/2020",
      "img": Image.asset(
        "imgs/read_book.jpeg",
        width: 50,
        height: 50,
        fit: BoxFit.cover,
      ),
    },
    {
      "task": "Take Medications",
      "time": "14:20",
      "date": "10/11/2020",
      "img": Image.asset(
        "imgs/take_pill.jpeg",
        width: 50,
        height: 50,
        fit: BoxFit.cover,
      ),
    },
    {
      "task": "Eat dinner",
      "time": "15:20",
      "date": "10/04/2030",
      "img": Image.asset(
        "imgs/eat.jpeg",
        width: 50,
        height: 50,
        fit: BoxFit.cover,
      ),
    },
    {
      "task": "Play games",
      "time": "17:20",
      "date": "20/02/2024",
      "img": Image.asset(
        "imgs/other.png",
        width: 50,
        height: 50,
        fit: BoxFit.cover,
      ),
    },
  ];

  List<Map<String, dynamic>> completedTasks = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF9F7F2),
      body: CustomScrollView(
        slivers: [
          //for scrollable screen
          SliverAppBar(
            backgroundColor: Color(0xFF152E3D),
            pinned: true,
            expandedHeight: 150,
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Welcome to ToDooo, ${widget.username}!",
                  style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w700,
                    //fontSize: 18,
                    color: Color(0xFFE6CA9A),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(
                left: 14.0,
                right: 14,
                bottom: 14,
                top: 44,
              ),
              child: Text(
                "Upcoming Tasks",
                style: GoogleFonts.montserrat(
                  fontWeight: FontWeight.w500,
                  fontSize: 25,
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child:
                tasks
                    .isEmpty // if all tasks are complete, display "No task left..."
                ? Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,

                      children: [
                        Text(
                          "No task left, would you like to add a task?",
                          style: GoogleFonts.montserrat(
                            fontWeight: FontWeight.w500,
                            fontSize: 20,
                          ),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFFE6CA9A),
                            foregroundColor: Color(0xFF152E3D),
                          ),
                          onPressed: () async {
                            final addedTask = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (contex) =>
                                    AddTask(username: widget.username),
                              ),
                            );
                            if (addedTask != null) {
                              setState(() {
                                tasks.add(addedTask);
                              });
                            }
                          },
                          child: Text(
                            "Add task",
                            style: GoogleFonts.montserrat(
                              fontWeight: FontWeight.w500,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : Container(
                    constraints: BoxConstraints(maxHeight: 250),

                    //making sure the listview is visible (prevents infinite height)
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: tasks.length,
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 14),
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Color(0xFFE6CA9A),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black12,
                                  offset: Offset(2, 2),
                                  blurRadius: 20,
                                ),
                              ],
                            ),
                            width: 200, //listview cards width

                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              spacing: 6,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ClipOval(child: tasks[index]["img"]),
                                Text(
                                  tasks[index]["task"],
                                  style: GoogleFonts.montserrat(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),

                                Text(
                                  tasks[index]["date"],
                                  style: GoogleFonts.montserrat(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),

                                Text(
                                  tasks[index]["time"],
                                  style: GoogleFonts.montserrat(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Color(0xFFDBEBC0),
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      completedTasks.add(tasks[index]);
                                      tasks.removeAt(index);
                                    });
                                  },
                                  child: Icon(Icons.check),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(
                left: 14.0,
                right: 14,
                bottom: 14,
                top: 44,
              ),
              child: Text(
                "Completed Tasks",
                style: GoogleFonts.montserrat(
                  fontWeight: FontWeight.w500,
                  fontSize: 25,
                ),
              ),
            ),
          ),
          completedTasks
                  .isEmpty //similar to the listview, it checks if any all tasks are completed
              ? SliverToBoxAdapter(
                  child: Center(
                    child: Text("You haven't completed any tasks yet"),
                  ),
                )
              : SliverGrid.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    childAspectRatio: 0.75,
                    crossAxisCount: 2,
                  ),
                  itemCount: completedTasks.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Color(0xFFE6CA9A),
                        ),
                        width: 200,

                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: 6,

                          children: [
                            ClipOval(child: completedTasks[index]["img"]),
                            Text(
                              completedTasks[index]["task"],
                              style: GoogleFonts.montserrat(
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                              ),
                            ),

                            Text(
                              completedTasks[index]["date"],
                              style: GoogleFonts.montserrat(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),

                            Text(
                              completedTasks[index]["time"],
                              style: GoogleFonts.montserrat(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFFBD574A),
                                foregroundColor: Color(0xFFE6CA9A),
                              ),
                              onPressed: () {
                                setState(() {
                                  tasks.add(completedTasks[index]);
                                  completedTasks.removeAt(index);
                                });
                              },
                              child: Icon(Icons.redo_rounded),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Color(0xFF152E3D),
        labelTextStyle: WidgetStateProperty.all(
          TextStyle(color: Color(0xFFE6CA9A)),
        ),
        indicatorColor: Color(0xFFBD574A),

        destinations: [
          NavigationDestination(
            icon: IconButton(
              onPressed: () {},
              icon: Icon(Icons.toc, color: Color(0xFFE6CA9A), size: 30),
            ),
            label: "Home",
          ),
          NavigationDestination(
            icon: IconButton(
              onPressed: () async {
                //async/await is used to wait for AddTask page's result (checking if any tasks are added)
                final addedTask = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AddTask(username: widget.username),
                  ),
                );

                if (addedTask != null) {
                  setState(() {
                    tasks.add(addedTask);
                  });
                }
              },
              icon: Icon(Icons.add_rounded, color: Color(0xFFE6CA9A), size: 30),
            ),
            label: "Add",
          ),
        ],
      ),
    );
  }
}
