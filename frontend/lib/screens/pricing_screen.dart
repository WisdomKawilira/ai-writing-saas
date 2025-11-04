import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class PricingScreen extends StatefulWidget {
  const PricingScreen({super.key});

  @override
  State<PricingScreen> createState() => _PricingScreenState();
}

class _PricingScreenState extends State<PricingScreen> {
  Future<void> _launchCheckout(String priceId) async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Upgrade Plan'),
        content: const Text('Stripe checkout would open here in production.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Choose Your Plan',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Select the plan that works best for your content needs',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 48),

              // Pricing Cards
              Center(
                child: Wrap(
                  spacing: 24,
                  runSpacing: 24,
                  children: [
                    // Free Tier
                    _PricingCard(
                      title: 'Free',
                      price: '\$0',
                      period: 'forever',
                      credits: '10 credits',
                      features: const [
                        'Basic content generation',
                        'Standard writing styles',
                        'Community support',
                        'Content history (30 days)',
                      ],
                      buttonText: 'Current Plan',
                      isCurrent: true,
                      onPressed: () {},
                    ),

                    // Pro Tier
                    _PricingCard(
                      title: 'Pro',
                      price: '\$49',
                      period: 'per month',
                      credits: '1,000 credits',
                      features: const [
                        'All Free features',
                        'Premium content quality',
                        'All writing styles',
                        'Priority support',
                        'Bulk content generation',
                        'Content history (1 year)',
                        'Export functionality',
                      ],
                      buttonText: 'Upgrade to Pro',
                      isFeatured: true,
                      onPressed: () => _launchCheckout('price_pro'),
                    ),

                    // Enterprise Tier
                    _PricingCard(
                      title: 'Enterprise',
                      price: '\$199',
                      period: 'per month',
                      credits: '5,000 credits',
                      features: const [
                        'All Pro features',
                        'API access',
                        'Dedicated support',
                        'Custom AI models',
                        'Team collaboration',
                        'White-label solution',
                        'SLA guarantee',
                      ],
                      buttonText: 'Contact Sales',
                      onPressed: () {
                        launchUrl(Uri.parse('mailto:sales@aiwritingsaas.com'));
                      },
                    ),
                  ],
                ),
              ),

              // FAQ Section
              const SizedBox(height: 80),
              const Center(
                child: Text(
                  'Frequently Asked Questions',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 40),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: const Column(
                  children: [
                    _FAQItem(
                      question: 'How do credits work?',
                      answer: 'Each credit allows you to generate one piece of content. Credits reset monthly for subscription plans.',
                    ),
                    _FAQItem(
                      question: 'Can I cancel my subscription?',
                      answer: 'Yes, you can cancel your subscription at any time. You\'ll retain access until the end of your billing period.',
                    ),
                    _FAQItem(
                      question: 'What writing styles are available?',
                      answer: 'We offer professional, casual, technical, creative, and academic writing styles to suit your needs.',
                    ),
                    _FAQItem(
                      question: 'Is there a free trial?',
                      answer: 'Yes! The Free plan includes 10 credits to test our platform. No credit card required.',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

class _PricingCard extends StatelessWidget {
  final String title;
  final String price;
  final String period;
  final String credits;
  final List<String> features;
  final String buttonText;
  final bool isFeatured;
  final bool isCurrent;
  final VoidCallback onPressed;

  const _PricingCard({
    required this.title,
    required this.price,
    required this.period,
    required this.credits,
    required this.features,
    required this.buttonText,
    this.isFeatured = false,
    this.isCurrent = false,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: isFeatured ? Colors.blue : Colors.grey.shade300,
          width: isFeatured ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          if (isFeatured)
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(11),
                    bottomLeft: Radius.circular(12),
                  ),
                ),
                child: const Text(
                  'POPULAR',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: isFeatured ? Colors.blue : Colors.grey.shade800,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      price,
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(
                        period,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  credits,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(height: 32),
                ...features.map((feature) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      Icon(
                        Icons.check_circle,
                        color: Colors.green.shade600,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          feature,
                          style: TextStyle(
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: onPressed,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isFeatured ? Colors.blue : 
                                    isCurrent ? Colors.grey : Colors.blue.shade50,
                      foregroundColor: isFeatured ? Colors.white : 
                                    isCurrent ? Colors.white : Colors.blue,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      buttonText,
                      style: const TextStyle(fontSize: 16),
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
}

class _FAQItem extends StatelessWidget {
  final String question;
  final String answer;

  const _FAQItem({
    required this.question,
    required this.answer,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ExpansionTile(
        title: Text(
          question,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
            child: Text(
              answer,
              style: TextStyle(
                color: Colors.grey.shade700,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
