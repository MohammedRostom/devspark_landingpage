import 'package:devspark_landingpage/core/json_services/jsonReader.dart';
import 'package:devspark_landingpage/features/landingpageFeature/model/datasourse/data_dataSourse_impl.dart';
import 'package:devspark_landingpage/features/landingpageFeature/presentation/view/landinpageView/landipageView.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // DataDatasourseImpl(jsonReader: JsonReader()).fetchData();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(1440, 1024), // Mobile design
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        theme: ThemeData.light().copyWith(
          textTheme: ThemeData.light().textTheme.apply(
            fontFamily: 'cairo',

            bodyColor: Colors.white,
            displayColor: Colors.white,
          ),
        ),
        debugShowCheckedModeBanner: false,
        home: ResponsiveLandipageView(),
      ),
    );
  }
}

// class ResponsivePage extends StatelessWidget {
//   const ResponsivePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Responsive Example')),
//       body: LayoutBuilder(
//         builder: (context, constraints) {
//           final width = constraints.maxWidth;

//           if (width < 600) {
//             return mobileLayout();
//           } else if (width < 1000) {
//             return tabletLayout();
//           } else {
//             return webLayout();
//           }
//         },
//       ),
//     );
//   }

//   /* ================= MOBILE ================= */

//   Widget mobileLayout() {
//     return ListView(
//       padding: const EdgeInsets.all(16),
//       children: [
//         header('Mobile View'),
//         const SizedBox(height: 16),
//         card('Gym Access', 'Use one app to access nearby gyms'),
//         card('Flexible Plans', 'Pay only for what you use'),
//         card('No Contracts', 'Train freely without commitments'),
//       ],
//     );
//   }

//   /* ================= TABLET ================= */

//   Widget tabletLayout() {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         children: [
//           header('Tablet View'),
//           const SizedBox(height: 16),
//           Expanded(
//             child: GridView.count(
//               crossAxisCount: 2,
//               mainAxisSpacing: 16,
//               crossAxisSpacing: 16,
//               children: [
//                 card('Gym Access', 'Use one app to access nearby gyms'),
//                 card('Flexible Plans', 'Pay only for what you use'),
//                 card('No Contracts', 'Train freely without commitments'),
//                 card('Smart Search', 'Find gyms around you easily'),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /* ================= WEB ================= */

//   Widget webLayout() {
//     return Padding(
//       padding: const EdgeInsets.all(40),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           header('Web View'),
//           const SizedBox(height: 30),
//           Row(
//             children: [
//               Expanded(
//                 child: card(
//                   'Gym Access',
//                   'Access multiple gyms with one membership',
//                 ),
//               ),
//               const SizedBox(width: 20),
//               Expanded(
//                 child: card(
//                   'Flexible Plans',
//                   'Credits system fits your lifestyle',
//                 ),
//               ),
//               const SizedBox(width: 20),
//               Expanded(
//                 child: card('No Contracts', 'Cancel anytime without penalties'),
//               ),
//             ],
//           ),
//           const SizedBox(height: 30),
//           card(
//             'Smart Search',
//             'Filter gyms by location, price, and facilities',
//           ),
//         ],
//       ),
//     );
//   }

//   /* ================= SHARED WIDGETS ================= */

//   Widget header(String title) {
//     return Text(
//       title,
//       style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
//     );
//   }

//   Widget card(String title, String subtitle) {
//     return Card(
//       elevation: 4,
//       child: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Icon(Icons.fitness_center, size: 40),
//             const SizedBox(height: 12),
//             Text(
//               title,
//               style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             Text(subtitle),
//           ],
//         ),
//       ),
//     );
//   }
// }




// // ======================================
// dget _mobileLayout() {
//   return Padding(
//     padding: EdgeInsets.all(16.w),
//     child: Text(
//       'Mobile',
//       style: TextStyle(fontSize: 14.sp),
//     ),
//   );
// }