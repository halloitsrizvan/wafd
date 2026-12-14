import 'package:material_ui/material_ui.dart';
import '../../../app/theme/theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: white,
        appBar: AppBar(
          backgroundColor: white,
          title: const Text('About DIIA'),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 36),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _AboutSection(
                icon: Icons.mosque_outlined,
                title: 'A beacon since 2014',
                body:
                    'Darul Irfan Islamic Academy, nestled on the historical mountain of Variyamkunn facing the serene beauty of River Kadalundi in Kerala, India, has been a standing beacon of knowledge and faith since 2014. Affiliated with the renowned Darul Huda Islamic University, our Academy takes pride in providing an exceptional education that blends traditional Islamic education with modern academic grounding.',
              ),
              const _AboutSection(
                icon: Icons.translate_rounded,
                title: 'Fluent across cultures',
                body:
                    'Our students delve deep into Islamic knowledge while acquiring proficiency in five languages: English, Arabic, Urdu, Hindi, and Malayalam. This linguistic fluency empowers them to bridge cultural gaps and effectively communicate the timeless message of Islam across diverse communities.',
              ),
              const _AboutSection(
                icon: Icons.school_outlined,
                title: 'Education for the whole person',
                body:
                    'Our curriculum goes beyond textbooks, shaping a new generation of well-rounded Sunni scholars across religious, spiritual, intellectual, socio-political, and economic dimensions. Our graduates are equipped to take on the world’s challenges with knowledge, confidence, and character.',
              ),
              const _AboutSection(
                icon: Icons.menu_book_rounded,
                title: 'A place to learn and grow',
                body:
                    'We provide excellent facilities to support learning, research, and physical activity. From our well-stocked library—a treasure trove of Islamic and five-lingual literature—to our equipped computer lab and smart classrooms, we cultivate an environment that nurtures intellectual growth and personal development.',
              ),
              const _AboutSection(
                icon: Icons.volunteer_activism_outlined,
                title: 'A meaningful legacy',
                body:
                    'Built as a memorial to C.M. Valiyullahi, Darul Irfan believes education is a holistic journey that prepares graduates to excel in the world while staying true to their faith. We equip students with the knowledge, skills, and moral compass to navigate modern life and contribute meaningfully to society.',
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: mint,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Darul Irfan Islamic Academy',
                      style: TextStyle(
                        color: dark,
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Variyamkunn · Pandikkad · Kerala · India',
                      style: TextStyle(
                        color: darkGray,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
}

class _AboutSection extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;

  const _AboutSection({
    required this.icon,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 24),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 30,
              child: Icon(icon, color: brand, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: dark,
                      fontSize: 19,
                      height: 1.1,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    body,
                    style: const TextStyle(
                      color: darkGray,
                      fontSize: 14,
                      height: 1.55,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}
