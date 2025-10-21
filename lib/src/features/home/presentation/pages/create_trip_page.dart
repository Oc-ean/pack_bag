import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pack_bag/src/common/common.dart';
import 'package:pack_bag/src/features/features.dart';

class CreateTripPage extends ConsumerStatefulWidget {
  const CreateTripPage({super.key});

  @override
  ConsumerState<CreateTripPage> createState() => _CreateTripPageState();
}

class _CreateTripPageState extends ConsumerState<CreateTripPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _destinationController = TextEditingController();

  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now().add(const Duration(days: 7));
  TripType _selectedType = TripType.city;
  late final SelectedDestinationNotifier _selectedDestinationNotifier;
  late final SelectedTripTypeNotifier _selectedTripTypeNotifier;

  @override
  void initState() {
    super.initState();

    _selectedDestinationNotifier =
        ref.read(selectedDestinationProvider.notifier);
    _selectedTripTypeNotifier = ref.read(selectedTripTypeProvider.notifier);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final selectedDestination = ref.read(selectedDestinationProvider);
      final selectedTripType = ref.read(selectedTripTypeProvider);

      if (selectedDestination != null) {
        _destinationController.text =
            '${selectedDestination.name}, ${selectedDestination.country}';
        setState(() {
          _selectedType = selectedDestination.suggestedType;
        });
      } else if (selectedTripType != null) {
        setState(() {
          _selectedType = selectedTripType;
        });
      }
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _destinationController.dispose();

    Future.microtask(() {
      _selectedDestinationNotifier.clear();
      _selectedTripTypeNotifier.clear();
    });

    super.dispose();
  }

  Future<void> _selectDate(BuildContext context, bool isStartDate) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isStartDate ? _startDate : _endDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (picked != null) {
      setState(() {
        if (isStartDate) {
          _startDate = picked;
          if (_endDate.isBefore(_startDate)) {
            _endDate = _startDate.add(const Duration(days: 1));
          }
        } else {
          _endDate = picked;
        }
      });
    }
  }

  Future<void> _createTrip() async {
    if (_formKey.currentState!.validate()) {
      final repository = ref.read(tripRepositoryProvider);

      final trip = Trip(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text,
        destination: _destinationController.text,
        startDate: _startDate,
        endDate: _endDate,
        type: _selectedType,
        items: getTemplateItems(_selectedType),
        createdAt: DateTime.now(),
      );

      await repository.createTrip(trip);

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.localizations.tripCreated),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      }
    }
  }

  String _formatDate(DateTime date) {
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.localizations.createTrip),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          Image.asset(appBackground),
          Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  context.localizations.tripDetails,
                  style: TextStyle(
                    color:
                        context.theme.isDark ? Colors.white : const Color(0xFF1E293B),
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: context.localizations.tripName,
                    hintText: context.localizations.tripNameHint,
                    hintStyle: const TextStyle(fontSize: 12),
                    prefixIcon: Icon(
                      Icons.luggage,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.grey.shade300,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.grey.shade300,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF1E293B),
                      ),
                    ),
                    filled: false,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return context.localizations.pleaseEnterTripName;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _destinationController,
                  decoration: InputDecoration(
                    labelText: context.localizations.destination,
                    hintText: context.localizations.destinationHint,
                    hintStyle: const TextStyle(fontSize: 12),
                    prefixIcon: Icon(
                      Icons.location_on,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.grey.shade300,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.grey.shade300,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF1E293B),
                      ),
                    ),
                    filled: false,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return context.localizations.destinationHint;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                Text(
                  context.localizations.whenGoing,
                  style: TextStyle(
                    color:
                        context.theme.isDark ? Colors.white : const Color(0xFF1E293B),
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 10),
                _buildAnimatedSection(
                  delay: 200,
                  child: Row(
                    children: [
                      Expanded(
                        child: DateSelector(
                          label: context.localizations.startDate,
                          date: _startDate,
                          onTap: () => _selectDate(context, true),
                          formatDate: _formatDate,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Icon(
                          Icons.arrow_forward,
                          color: Colors.grey.shade400,
                        ),
                      ),
                      Expanded(
                        child: DateSelector(
                          label: context.localizations.endDate,
                          date: _endDate,
                          onTap: () => _selectDate(context, false),
                          formatDate: _formatDate,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildAnimatedSection(
                  delay: 300,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.localizations.tripType,
                        style: TextStyle(
                          color: context.theme.isDark
                              ? Colors.white
                              : const Color(0xFF1E293B),
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TripTypeSelector(
                        selectedType: _selectedType,
                        onTypeSelected: (type) {
                          setState(() => _selectedType = type);
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                _buildAnimatedSection(
                  delay: 400,
                  child: ElevatedButton(
                    onPressed: _createTrip,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text(
                      context.localizations.createTrip,
                      style:
                          const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedSection({required int delay, required Widget child}) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 400 + delay),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 30 * (1 - value)),
          child: Opacity(opacity: value, child: child),
        );
      },
      child: child,
    );
  }
}
