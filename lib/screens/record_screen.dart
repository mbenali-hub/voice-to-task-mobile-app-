import 'package:flutter/material.dart';

class RecordScreen extends StatefulWidget {
  final bool isDarkMode;

  const RecordScreen({
    Key? key, 
    required this.isDarkMode,
  }) : super(key: key);

  @override
  State<RecordScreen> createState() => _RecordScreenState();
}

class _RecordScreenState extends State<RecordScreen> with TickerProviderStateMixin {
  bool _isRecording = false;
  bool _isProcessing = false;
  List<String> _tasks = [
    'Reunión de equipo',
    'Llamada con el cliente',
    'Ideas para el proyecto',
    'Recordatorio de compras',
  ];

  late AnimationController _micController;
  late AnimationController _statusController;
  late Animation<double> _micScale;

  @override
  void initState() {
    super.initState();
    _micController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _statusController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    
    _micScale = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _micController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _micController.dispose();
    _statusController.dispose();
    super.dispose();
  }

  void _toggleRecording() async {
    setState(() {
      _isRecording = !_isRecording;
      if (!_isRecording) _isProcessing = true;
    });

    if (_isRecording) {
      _micController.forward();
      _statusController.forward();
    } else {
      _micController.reverse();
      _statusController.reverse();
    }

    if (!_isRecording) {
      await Future.delayed(const Duration(seconds: 2));
      setState(() {
        _isProcessing = false;
      });
      _statusController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDarkMode;
    
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF181C20) : const Color(0xFFF3F4F6),
      body: Container(
        color: isDark ? const Color(0xFF181C20) : const Color(0xFFF3F4F6),
        child: SafeArea(
          child: Column(
            children: [
              // Modern header with gradient
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: isDark 
                      ? [const Color(0xFF23272F), const Color(0xFF181C20)]
                      : [Colors.white, const Color(0xFFF3F4F6)],
                  ),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [const Color(0xFFEF4444), const Color(0xFFDC2626)],
                            ),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFEF4444).withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.mic,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Voice to Tasks',
                                style: TextStyle(
                                  color: isDark ? Colors.white : const Color(0xFF1E293B),
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: -0.5,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Tap to record your ideas',
                                style: TextStyle(
                                  color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              // Spacer to push mic to center
              const Spacer(),
              
              // Modern mic button with animations
              Center(
                child: GestureDetector(
                  onTap: _toggleRecording,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    width: _isRecording ? 120 : 100,
                    height: _isRecording ? 120 : 100,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: _isRecording 
                          ? [const Color(0xFFEF4444), const Color(0xFFDC2626)]
                          : [const Color(0xFF2563EB), const Color(0xFF1D4ED8)],
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: (_isRecording ? const Color(0xFFEF4444) : const Color(0xFF2563EB)).withOpacity(0.4),
                          blurRadius: _isRecording ? 20 : 12,
                          offset: const Offset(0, 4),
                          spreadRadius: _isRecording ? 2 : 0,
                        ),
                      ],
                    ),
                    child: AnimatedBuilder(
                      animation: _statusController,
                      builder: (context, child) {
                        return Icon(
                          _isRecording ? Icons.stop : Icons.mic,
                          color: Colors.white,
                          size: _isRecording ? 48 : 40,
                        );
                      },
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 40),
              
              // Status indicator with modern styling
              AnimatedBuilder(
                animation: _statusController,
                builder: (context, child) {
                  return AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: _isRecording || _isProcessing
                      ? Container(
                          key: ValueKey('${_isRecording}_${_isProcessing}'),
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: _isRecording 
                                ? [const Color(0xFFFEF2F2), const Color(0xFFFEE2E2)]
                                : [const Color(0xFFFFFBEB), const Color(0xFFFEF3C7)],
                            ),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: (_isRecording ? const Color(0xFFEF4444) : const Color(0xFFF59E0B)).withOpacity(0.3),
                              width: 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: (_isRecording ? const Color(0xFFEF4444) : const Color(0xFFF59E0B)).withOpacity(0.1),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: _isRecording ? const Color(0xFFEF4444) : const Color(0xFFF59E0B),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                _isRecording ? 'Recording...' : 'Processing...',
                                style: TextStyle(
                                  color: _isRecording ? const Color(0xFFEF4444) : const Color(0xFFF59E0B),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        )
                      : const SizedBox.shrink(),
                  );
                },
              ),
              
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
} 