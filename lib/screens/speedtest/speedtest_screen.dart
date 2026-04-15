import 'package:flutter/material.dart';

class SpeedTestScreen extends StatefulWidget {
  const SpeedTestScreen({super.key});

  @override
  State<SpeedTestScreen> createState() => _SpeedTestScreenState();
}

class _SpeedTestScreenState extends State<SpeedTestScreen> {
  bool _isTesting = false;
  double _progress = 0;
  String _status = 'Ready to test';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Speed Test'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Speed Gauge (placeholder)
              Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _isTesting
                        ? Theme.of(context).colorScheme.primary
                        : Colors.grey,
                    width: 8,
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _isTesting ? '${(_progress * 100).toInt()}%' : 'Start',
                        style: Theme.of(context).textTheme.headlineLarge,
                      ),
                      Text(
                        _status,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 48),
              
              // Results (placeholder)
              if (!_isTesting)
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _ResultItem(label: 'Download', value: '--', unit: 'Mbps'),
                    _ResultItem(label: 'Upload', value: '--', unit: 'Mbps'),
                    _ResultItem(label: 'Ping', value: '--', unit: 'ms'),
                  ],
                ),
              
              const SizedBox(height: 48),
              
              // Start Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _isTesting ? null : _startTest,
                  child: Text(_isTesting ? 'Testing...' : 'Start Test'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _startTest() {
    setState(() {
      _isTesting = true;
      _progress = 0;
      _status = 'Testing download...';
    });

    // Simulate test progress
    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) {
        setState(() {
          _progress = 0.5;
          _status = 'Testing upload...';
        });
      }
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isTesting = false;
          _progress = 1.0;
          _status = 'Complete';
        });
      }
    });
  }
}

class _ResultItem extends StatelessWidget {
  final String label;
  final String value;
  final String unit;

  const _ResultItem({
    required this.label,
    required this.value,
    required this.unit,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        Text(
          unit,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
