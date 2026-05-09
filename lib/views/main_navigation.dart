import 'package:flutter/material.dart';
import 'package:guitarpitch/views/tuner_screen.dart';
import 'package:guitarpitch/views/metronome_screen.dart';
import 'package:guitarpitch/views/reference_pitch_screen.dart';
import 'package:guitarpitch/views/chords_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const TunerScreen(),
    const MetronomeScreen(),
    const ReferencePitchScreen(),
    const ChordsScreen(),
  ];

  final List<BottomNavigationBarItem> _items = const [
    BottomNavigationBarItem(
      icon: Icon(Icons.tune),
      label: 'Tuner',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.timer),
      label: 'Metronome',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.music_note),
      label: 'Reference',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.book),
      label: 'Chords',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        items: _items,
        onTap: (index) => setState(() => _currentIndex = index),
        backgroundColor: const Color(0xFF1E1E1E),
        selectedItemColor: const Color(0xFF34C759),
        unselectedItemColor: const Color(0xFF8E8E93),
      ),
    );
  }
}
