import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather/weather.dart';
import 'package:weather_app/constants.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final WeatherFactory _weatherFactory = WeatherFactory(api.apikey);

  Weather? weather;

  final List<String> cities = [
    'New York',
    'London',
    'Tokyo',
    'Delhi',
    'Sydney',
    'Moscow',
    'Cairo',
    'Kerala',
    'Tamilnadu',
    'Bangalore',
    'Chennai'
  ];
  String selectedCity = 'New York';

  void _getWeatherForCity(String cityName) {
    _weatherFactory.currentWeatherByCityName(cityName).then((weatherData) {
      setState(() {
        weather = weatherData;
      });
    });
  }

  @override
  void initState() {
    _getWeatherForCity(selectedCity);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.white, body: _buildUi());
  }

  Widget _buildUi() {
    if (weather == null) {
      return Center(child: CircularProgressIndicator());
    }
    return SizedBox(
      width: MediaQuery.sizeOf(context).width,
      height: MediaQuery.sizeOf(context).height,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _cityDropdown(),
          SizedBox(height: 10),
          _locationheader(),
          SizedBox(height: 30),
          _dateandtime(),
          SizedBox(height: 30),
          _weathericon(),
          SizedBox(height: 30),
          _currenttemp(),
          SizedBox(height: 30),
          _moreinfo(),
        ],
      ),
    );
  }

  Widget _locationheader() {
    return Text(
      weather?.areaName ?? "",
      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
    );
  }

  Widget _dateandtime() {
    DateTime now = weather!.date!;
    return Column(
      children: [
        Text(DateFormat("h:m a").format(now), style: TextStyle(fontSize: 35)),
        SizedBox(height: 10),
        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              DateFormat('EEEE').format(now),
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            SizedBox(width: 10),
            Text(
              "${DateFormat('dd.MM.y').format(now)}",
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ],
    );
  }

  Widget _weathericon() {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(
                'https://openweathermap.org/img/wn/${weather?.weatherIcon}@4x.png',
              ),
              fit: BoxFit.contain,
            ),
          ),
        ),
        Text(
          weather?.weatherDescription ?? "",
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ],
    );
  }

  Widget _currenttemp() {
    return Column(
      children: [
        Text(
          "${weather?.temperature?.celsius?.toStringAsFixed(0)}\u00B0C",
          style: TextStyle(
            fontSize: 90,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _moreinfo() {
    return Container(
      height: 150,
      width: 410,
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Max: ${weather?.tempMax?.celsius?.toStringAsFixed(0)}\u00B0C",
                style: TextStyle(fontSize: 15, color: Colors.white),
              ),
              Text(
                "Min: ${weather?.tempMin?.celsius?.toStringAsFixed(0)}\u00B0C",
                style: TextStyle(fontSize: 15, color: Colors.white),
              ),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Wind Speed: ${weather?.windSpeed?.toStringAsFixed(0)}m/s",
                style: TextStyle(fontSize: 15, color: Colors.white),
              ),
              Text(
                "Humidity: ${weather?.humidity?.toStringAsFixed(0)}%",
                style: TextStyle(fontSize: 15, color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _cityDropdown() {
    return DropdownButton<String>(
      value: selectedCity,
      onChanged: (String? newCity) {
        if (newCity != null) {
          setState(() {
            selectedCity = newCity;
          });
          _getWeatherForCity(newCity);
        }
      },
      items: cities.map((String city) {
        return DropdownMenuItem<String>(value: city, child: Text(city));
      }).toList(),
    );
  }
}
