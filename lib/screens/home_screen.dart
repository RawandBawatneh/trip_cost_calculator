import 'package:flutter/material.dart';
import 'result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int distance = 450;

  double fuelConsumption = 6.5;

  int fuelPrice = 305;

  int numberOfPeople = 4;

  final Color primaryColor = const Color(0xFF1E3A8A);
  final Color backgroundColor = const Color(0xFFF8FAFC);
  final Color textColor = const Color(0xFF111827);

  void calculateTripCost() {
    double totalFuel =
        (distance * fuelConsumption) / 100;

    double totalCost =
        totalFuel * (fuelPrice / 100);

    double costPerPerson =
        totalCost / numberOfPeople;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(
          costPerPerson: costPerPerson,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        backgroundColor: primaryColor,
        centerTitle: true,
        title: const Text(
          'إعدادات الرحلة',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // ================= المسافة =================

            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const SizedBox(height: 15),

                Text(
                  'المسافة (كم)',
                  style: TextStyle(
                    color: textColor,
                    fontSize: 21,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 8),

                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: primaryColor,
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: Text(
                      '$distance كم',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),

                Slider(
                  value: distance.toDouble(),
                  min: 100,
                  max: 800,
                  activeColor: primaryColor,
                  inactiveColor: const Color(0xFFD9DCE5),
                  onChanged: (value) {
                    setState(() {
                      distance = value.toInt();
                    });
                  },
                ),
              ],
            ),

            // ================= استهلاك الوقود =================

            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'استهلاك الوقود (لتر/100كم)',
                      style: TextStyle(
                        color: textColor,
                        fontSize: 19,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(width: 7),

                    Icon(
                      Icons.directions_car,
                      color: primaryColor,
                      size: 27,
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        if (fuelConsumption > 0.5) {
                          setState(() {
                            fuelConsumption -= 0.5;
                          });
                        }
                      },
                      child: Container(
                        width: 52,
                        height: 52,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: primaryColor,
                          borderRadius:
                              BorderRadius.circular(30),
                        ),
                        child: const Icon(
                          Icons.remove,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ),

                    Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: primaryColor,
                        borderRadius:
                            BorderRadius.circular(8),
                      ),
                      child: Container(
                        width: 61,
                        height: 61,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              BorderRadius.circular(6),
                        ),
                        child: Text(
                          fuelConsumption
                              .toStringAsFixed(1),
                          style: TextStyle(
                            color: textColor,
                            fontSize: 23,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    InkWell(
                      onTap: () {
                        setState(() {
                          fuelConsumption += 0.5;
                        });
                      },
                      child: Container(
                        width: 52,
                        height: 52,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: primaryColor,
                          borderRadius:
                              BorderRadius.circular(30),
                        ),
                        child: const Icon(
                          Icons.add,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            // ================= سعر اللتر =================

            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'سعر اللتر',
                  style: TextStyle(
                    color: textColor,
                    fontSize: 21,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 8),

                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 13,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: primaryColor,
                      borderRadius:
                          BorderRadius.circular(7),
                    ),
                    child: Text(
                      '${(fuelPrice / 100).toStringAsFixed(2)} شيكل',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),

                Slider(
                  value: fuelPrice.toDouble(),
                  min: 100,
                  max: 600,
                  activeColor: primaryColor,
                  inactiveColor:
                      const Color(0xFFD9DCE5),
                  onChanged: (value) {
                    setState(() {
                      fuelPrice = value.toInt();
                    });
                  },
                ),
              ],
            ),

            // ================= عدد الأشخاص =================

            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'عدد الأشخاص',
                      style: TextStyle(
                        color: textColor,
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(width: 7),

                    Icon(
                      Icons.person,
                      color: primaryColor,
                      size: 30,
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () {
                        if (numberOfPeople > 1) {
                          setState(() {
                            numberOfPeople--;
                          });
                        }
                      },
                      child: Container(
                        width: 55,
                        height: 55,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: primaryColor,
                          borderRadius:
                              BorderRadius.circular(30),
                        ),
                        child: const Icon(
                          Icons.remove,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                    ),

                    const SizedBox(width: 22),

                    Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: primaryColor,
                        borderRadius:
                            BorderRadius.circular(8),
                      ),
                      child: Container(
                        width: 66,
                        height: 66,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              BorderRadius.circular(6),
                        ),
                        child: Text(
                          numberOfPeople.toString(),
                          style: TextStyle(
                            color: textColor,
                            fontSize: 27,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 22),

                    InkWell(
                      onTap: () {
                        setState(() {
                          numberOfPeople++;
                        });
                      },
                      child: Container(
                        width: 55,
                        height: 55,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: primaryColor,
                          borderRadius:
                              BorderRadius.circular(30),
                        ),
                        child: const Icon(
                          Icons.add,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),
              ],
            ),
          ],
        ),
      ),

      // ================= زر الحساب =================

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 20,
            horizontal: 20,
          ),
          child: InkWell(
            onTap: calculateTripCost,
            child: Container(
              width: double.infinity,
              height: 55,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius:
                    BorderRadius.circular(30),
              ),
              child: const Row(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.arrow_forward,
                    color: Colors.white,
                    size: 27,
                  ),

                  SizedBox(width: 18),

                  Text(
                    'احسب التكلفة',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}