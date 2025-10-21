import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pack_bag/src/common/common.dart';

class TemplatesSheet extends ConsumerWidget {
  const TemplatesSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templates = [
      TemplateData(
        TripType.beach,
        Icons.beach_access,
        'Beach Vacation',
        const Color(0xFFFF6B6B),
      ),
      TemplateData(
        TripType.hiking,
        Icons.hiking,
        'Hiking Adventure',
        const Color(0xFF4ECDC4),
      ),
      TemplateData(
        TripType.business,
        Icons.business_center,
        'Business Trip',
        const Color(0xFF95E1D3),
      ),
      TemplateData(
        TripType.city,
        Icons.location_city,
        'City Break',
        const Color(0xFFFECA57),
      ),
      TemplateData(
        TripType.camping,
        Icons.nature_people,
        'Camping Trip',
        const Color(0xFFEE5A6F),
      ),
    ];

    return Container(
      decoration: BoxDecoration(
        color: context.theme.cardColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            context.localizations.chooseTemplate,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: context.theme.isDark ? Colors.white : const Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 20),
          ...templates.map(
            (template) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                onTap: () {
                  Navigator.pop(context);
                  print('template type ===> ${template.name} ${template.type}');
                  ref
                      .read(selectedTripTypeProvider.notifier)
                      .selectTripType(template.type);
                  context.push(Routes.createTrip.path);
                },
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: template.color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: template.color.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: template.color,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          template.icon,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          template.name,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: template.color,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: template.color,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
