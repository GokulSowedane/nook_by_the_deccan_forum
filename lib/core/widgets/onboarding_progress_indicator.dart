import 'package:flutter/material.dart';

class OnboardingProgressIndicator extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final String subtitle;

  const OnboardingProgressIndicator({
    super.key,
    required this.currentStep,
    this.totalSteps = 3,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Progress indicator
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: List.generate(totalSteps, (index) {
              bool isCompleted = index < currentStep;
              bool isCurrent = index == currentStep - 1;

              return Expanded(
                child: Container(
                  margin: EdgeInsets.only(
                    right: index < totalSteps - 1 ? 8 : 0,
                  ),
                  child: Column(
                    children: [
                      Container(
                        height: 4,
                        decoration: BoxDecoration(
                          color:
                              isCompleted || isCurrent
                                  ? const Color(0xFF0c3cac)
                                  : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color:
                              isCompleted
                                  ? const Color(0xFF0c3cac)
                                  : isCurrent
                                  ? const Color(0xFF0c3cac)
                                  : Colors.grey.shade300,
                          shape: BoxShape.circle,
                        ),
                        child:
                            isCompleted
                                ? const Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 12,
                                )
                                : isCurrent
                                ? Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                  margin: const EdgeInsets.all(4),
                                )
                                : null,
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
        const SizedBox(height: 16),
        // Subtitle
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF595961),
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}
