// import 'package:exam_final/code/models/restaurant_type.dart';
// import 'package:flutter/material.dart';

// import '../../models/restaurant.dart';
// import '../theme.dart';

// class RestaurantsView extends StatefulWidget {
//   const RestaurantsView({super.key, required this.restaurants});

//   final List<Restaurant> restaurants;

//   @override
//   State<RestaurantsView> createState() => _RestaurantsViewState();
// }

// class _RestaurantsViewState extends State<RestaurantsView> {
//   bool _showOnlyKhmer = false;

//   @override
//   Widget build(BuildContext context) {
//     final filteredRestaurants = _showOnlyKhmer
//         ? widget.restaurants
//             .where((r) => r.type == RestaurantType)
//             .toList()
//         : widget.restaurants;

//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: AppColors.main,
//         title: const Text('Miam'),
//         elevation: 0,
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Row(
//               children: [
//                 Checkbox(
//                   value: _showOnlyKhmer,
//                   onChanged: (value) {
//                     setState(() {
//                       _showOnlyKhmer = value ?? false;
//                     });
//                   },
//                 ),
//                 const Text('Show only Khmer restaurants'),
//               ],
//             ),
//           ),

//           Expanded(
//             child: ListView.builder(
//               padding: const EdgeInsets.symmetric(horizontal: 16.0),
//               itemCount: filteredRestaurants.length,
//               itemBuilder: (context, index) {
//                 final restaurant = filteredRestaurants[index];
//                 return Padding(
//                   padding: const EdgeInsets.only(bottom: 12.0),
//                   child: Container(
//                     decoration: BoxDecoration(
//                       color: Colors.grey[100],
//                       borderRadius: BorderRadius.circular(8.0),
//                     ),
//                     padding: const EdgeInsets.all(12.0),
//                     child: Row(
//                       children: [
//                         Container(
//                           decoration: BoxDecoration(
//                             border: Border.all(
//                               color: Colors.grey[300]!,
//                               width: 1.5,
//                             ),
//                             borderRadius: BorderRadius.circular(6.0),
//                           ),
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 12.0,
//                             vertical: 8.0,
//                           ),
//                           child: Row(
//                             children: [
//                               const Icon(
//                                 Icons.star,
//                                 color: Color.fromARGB(255, 101, 84, 192),
//                                 size: 18.0,
//                               ),
//                               const SizedBox(width: 4.0),
//                               // Text(
//                               //   restaurant..toString(),
//                               //   style: const TextStyle(
//                               //     fontSize: 14.0,
//                               //     fontWeight: FontWeight.w600,
//                               //   ),
//                               // ),
//                             ],
//                           ),
//                         ),
//                         const SizedBox(width: 12.0),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 restaurant.name,
//                                 style: const TextStyle(
//                                   fontSize: 16.0,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                                 maxLines: 2,
//                                 overflow: TextOverflow.ellipsis,
//                               ),
//                               const SizedBox(height: 8.0),
//                               Container(
//                                 decoration: BoxDecoration(
//                                   color: restaurant.type.color,
//                                   borderRadius: BorderRadius.circular(4.0),
//                                 ),
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 10.0,
//                                   vertical: 4.0,
//                                 ),
//                                 child: Text(
//                                   restaurant.type.name.toUpperCase(),
//                                   style: const TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 12.0,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:exam_final/code/models/restaurant_type.dart';
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';
import 'restaurant_comments_view.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool _showOnlyKhmer = false;

  @override
  Widget build(BuildContext context) {
    final filteredRestaurants = _showOnlyKhmer
        ? widget.restaurants
            .where((restaurant) => restaurant.type == RestaurantType)
            .toList()
        : widget.restaurants;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Checkbox(
                  value: _showOnlyKhmer,
                  onChanged: (value) {
                    setState(() {
                      _showOnlyKhmer = value ?? false;
                    });
                  },
                ),
                const Text('Show only Khmer restaurants'),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: filteredRestaurants.length,
              itemBuilder: (context, index) {
                final restaurant = filteredRestaurants[index];
                
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RestaurantCommentsForm(
                            restaurant: restaurant,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.grey[300]!,
                                width: 1.5,
                              ),
                              borderRadius: BorderRadius.circular(6.0),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12.0,
                              vertical: 8.0,
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.star,
                                  color: Color.fromARGB(255, 101, 84, 192),
                                  size: 18.0,
                                ),
                                const SizedBox(width: 4.0),
                               
                              ],
                            ),
                          ),
                          const SizedBox(width: 12.0),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  restaurant.name,
                                  style: const TextStyle(
                                    fontSize: 16.0,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 8.0),
                                Container(
                                  decoration: BoxDecoration(
                                    color: restaurant.type.color,
                                    borderRadius: BorderRadius.circular(4.0),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10.0,
                                    vertical: 4.0,
                                  ),
                                  child: Text(
                                    restaurant.type.name.toUpperCase(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12.0,
                                      fontWeight: FontWeight.bold,
                                    ),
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
    );
  }
}