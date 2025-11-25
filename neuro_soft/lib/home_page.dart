import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'widgets/particle_background.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050510),
      body: Stack(
        children: [
          const ParticleBackground(),
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Navbar(),
                const SizedBox(height: 100),
                const HeroSection(),
                const SizedBox(height: 100),
                const ServicesSection(),
                const SizedBox(height: 100),
                const Footer(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class Navbar extends StatelessWidget {
  const Navbar({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          height: 80,
          color: Colors.white.withValues(alpha: 0.05),
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'NEURO SOFT',
                style: GoogleFonts.orbitron(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [
                    const Shadow(
                      color: Color(0xFF00E5FF),
                      blurRadius: 10,
                    )
                  ],
                ),
              ).animate().fadeIn().slideX(),
              Row(
                children: [
                  _NavButton(title: 'SERVICES'),
                  const SizedBox(width: 30),
                  _NavButton(title: 'PORTFOLIO'),
                  const SizedBox(width: 30),
                  _NavButton(title: 'CONTACT', isPrimary: true),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavButton extends StatefulWidget {
  final String title;
  final bool isPrimary;

  const _NavButton({required this.title, this.isPrimary = false});

  @override
  State<_NavButton> createState() => _NavButtonState();
}

class _NavButtonState extends State<_NavButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: widget.isPrimary
              ? (_isHovered ? const Color(0xFF00E5FF) : Colors.transparent)
              : Colors.transparent,
          border: Border.all(
            color: widget.isPrimary ? const Color(0xFF00E5FF) : Colors.transparent,
          ),
          borderRadius: BorderRadius.circular(5),
          boxShadow: widget.isPrimary && _isHovered
              ? [
                  BoxShadow(
                    color: const Color(0xFF00E5FF).withValues(alpha: 0.5),
                    blurRadius: 20,
                    spreadRadius: 2,
                  )
                ]
              : [],
        ),
        child: Text(
          widget.title,
          style: GoogleFonts.rajdhani(
            color: widget.isPrimary && _isHovered ? Colors.black : Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Color(0xFF00E5FF), Color(0xFFD500F9)],
          ).createShader(bounds),
          child: Text(
            'THE FUTURE OF CODE',
            style: GoogleFonts.orbitron(
              fontSize: 60,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
        ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.3),
        const SizedBox(height: 20),
        SizedBox(
          height: 40,
          child: DefaultTextStyle(
            style: GoogleFonts.shareTechMono(
              fontSize: 24,
              color: Colors.white70,
            ),
            child: AnimatedTextKit(
              repeatForever: true,
              animatedTexts: [
                TypewriterAnimatedText('Building Next-Gen Applications'),
                TypewriterAnimatedText('Integrating Artificial Intelligence'),
                TypewriterAnimatedText('Securing Digital Infrastructure'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 50),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFD500F9),
            padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            shadowColor: const Color(0xFFD500F9).withValues(alpha: 0.5),
            elevation: 20,
          ),
          child: Text(
            'START PROJECT',
            style: GoogleFonts.rajdhani(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ).animate().shimmer(delay: 1000.ms, duration: 2000.ms),
      ],
    );
  }
}

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'CORE SYSTEMS',
            style: GoogleFonts.orbitron(
              fontSize: 30,
              color: Colors.white,
              letterSpacing: 2,
            ),
          ).animate().fadeIn().slideX(begin: -0.1),
          const SizedBox(height: 40),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            mainAxisSpacing: 20,
            crossAxisSpacing: 20,
            childAspectRatio: 1.5,
            physics: const NeverScrollableScrollPhysics(),
            children: const [
              ServiceCard(title: 'AI DEVELOPMENT', icon: Icons.psychology),
              ServiceCard(title: 'BLOCKCHAIN', icon: Icons.token),
              ServiceCard(title: 'CYBERSECURITY', icon: Icons.security),
            ],
          ),
        ],
      ),
    );
  }
}

class ServiceCard extends StatefulWidget {
  final String title;
  final IconData icon;

  const ServiceCard({required this.title, required this.icon, super.key});

  @override
  State<ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<ServiceCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: _isHovered ? 0.1 : 0.05),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: _isHovered ? const Color(0xFF00E5FF) : Colors.white10,
            width: 1,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: const Color(0xFF00E5FF).withValues(alpha: 0.2),
                    blurRadius: 20,
                    spreadRadius: 0,
                  )
                ]
              : [],
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              widget.icon,
              size: 50,
              color: _isHovered ? const Color(0xFF00E5FF) : Colors.white70,
            ),
            const SizedBox(height: 20),
            Text(
              widget.title,
              style: GoogleFonts.orbitron(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      width: double.infinity,
      color: Colors.black,
      alignment: Alignment.center,
      child: Text(
        '© 2025 NEURO SOFT INC. // SYSTEM ONLINE',
        style: GoogleFonts.shareTechMono(color: Colors.white30),
      ),
    );
  }
}
