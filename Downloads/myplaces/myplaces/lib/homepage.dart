import 'package:flutter/material.dart';
import 'package:myplaces/detailPage.dart';
import 'package:myplaces/place.dart';
import 'package:http/http.dart' as http;

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late double screenWidth, screenHeight;

  String selectedState = 'All States';
  List<String> states = [];
  bool vis = true;
  String status = 'Fetching states...';
  List<Place> displayList = [];
  List<Place> allPlaces = [];

  final String apiUrl =
      "https://slumberjer.com/teaching/a251/locations.php?state=&category=&name=";

  @override
  void initState() {
    super.initState();
    _fetchStatesAndInitialData();
  }

  //fetch data from api
  void _fetchStatesAndInitialData() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        allPlaces = placeFromJson(response.body);
        states =
            ['All States'] + allPlaces.map((p) => p.state).toSet().toList();
        if (states.isNotEmpty) {
          selectedState = states.first;
          status = '';
          Future.delayed(const Duration(milliseconds: 10), () {
            applyFilter();
          });
        } else {
          status = 'No data found in API.';
        }
      }
    } catch (e) {
      status = 'Error loading states. Check connection.';
    }
    vis = false;
    setState(() {});
  }

  //filter
  void applyFilter() async {
    vis = true;
    status = 'Filtering by $selectedState...';
    setState(() {});
    await Future.delayed(const Duration(milliseconds: 700));
    if (selectedState == 'All States') {
      displayList = allPlaces;
    } else if (selectedState == 'Negeri Sembilan') {
      displayList = [];
    } else {
      displayList = allPlaces.where((place) {
        return place.state == selectedState;
      }).toList();
    }

    //handle empty state
    if (displayList.isEmpty) {
      status = 'No places found in $selectedState.';
    } else {
      status = 'Showing ${displayList.length} results for $selectedState.';
    }
    vis = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 8, 54, 114),
        title: const Text(
          'Tourism Places in Malaysia',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 246, 246, 246),
          ),
        ),
      ),

      backgroundColor: const Color.fromARGB(255, 188, 213, 246),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 600),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              //filter
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    fillColor: Color.fromARGB(255, 246, 246, 246),
                    filled: true,
                    labelText: 'Select State',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  value: states.isEmpty ? null : selectedState,
                  items: states.map((String state) {
                    return DropdownMenuItem<String>(
                      value: state,
                      child: Text(state),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    selectedState = newValue!;
                  },
                ),
              ),

              //button get state
              SizedBox(height: 10),
              SizedBox(
                width: 600,
                height: 50,
                child: ElevatedButton(
                  onPressed: states.isEmpty ? null : applyFilter,
                  child: const Text('Search Places'),
                ),
              ),

              SizedBox(height: 10),
              Visibility(
                visible: vis || states.isEmpty,
                child: const CircularProgressIndicator(),
              ),
              SizedBox(height: 10),

              //list view
              displayList.isEmpty && !vis
                  ? Center(
                      child: Text(status, style: const TextStyle(fontSize: 16)),
                    )
                  : Expanded(
                      child: ListView.builder(
                        itemCount: displayList.length,
                        itemBuilder: (context, index) {
                          final place = displayList[index];

                          return InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      DetailPage(place: place),
                                ),
                              );
                            },
                            child: Card(
                              margin: const EdgeInsets.symmetric(
                                vertical: 8,
                                horizontal: 16,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Gambar
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8.0),
                                      child: Image.network(
                                        place.imageUrl,
                                        width: 100,
                                        height: 100,
                                        fit: BoxFit.cover,
                                        errorBuilder: (c, e, s) => Container(
                                          width: 100,
                                          height: 100,
                                          color: Colors.grey[200],
                                          child: const Icon(
                                            Icons.image_not_supported,
                                            color: Colors.grey,
                                          ),
                                        ),
                                        loadingBuilder: (c, ch, lp) =>
                                            (lp == null)
                                            ? ch
                                            : SizedBox(
                                                width: 100,
                                                height: 100,
                                                child: Center(
                                                  child:
                                                      CircularProgressIndicator(),
                                                ),
                                              ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),

                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            place.name,
                                            style: const TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 4),

                                          Text(
                                            'Category: ${place.category}',
                                            style: const TextStyle(
                                              fontSize: 14,
                                              color: Colors.blueGrey,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Text(place.state),
                                          const SizedBox(height: 8),

                                          Text(
                                            'Rating: ${place.rating.toString()} / 5',
                                            style: TextStyle(
                                              color: Colors.grey[700],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
