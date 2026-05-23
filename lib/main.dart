import 'dart:async';
import 'package:flutter/material.dart';
import 'data.dart';

void main() {
  runApp(const Portfolio());
}

class Portfolio extends StatelessWidget {
  const Portfolio({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PortfolioPage(),
    );
  }
}

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() =>
      _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  bool dark = true;

  String text = "";
  int role = 0;
  int char = 0;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    startTyping();
  }

  void startTyping() {
    timer?.cancel();

    timer = Timer.periodic(
      const Duration(milliseconds: 80),
      (t) {
        final current = PortfolioData.roles[role];

        if (char <= current.length) {
          setState(() {
            text = current.substring(0, char);
            char++;
          });
        } else {
          t.cancel();

          Future.delayed(
            const Duration(milliseconds: 900),
            () {
              setState(() {
                role = (role + 1) %
                    PortfolioData.roles.length;
                char = 0;
                startTyping();
              });
            },
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final bg = dark
        ? const Color(0xff0f1115)
        : Colors.white;

    final fg = dark ? Colors.white : Colors.black;

    return Scaffold(
      backgroundColor: bg,

      // FIXED STICKY NAVBAR
      body: Column(
        children: [

          // NAVBAR (ALWAYS TOP)
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 50,
              vertical: 18,
            ),
            decoration: BoxDecoration(
              color: bg,
              border: Border(
                bottom: BorderSide(
                  color: Colors.white10,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [

                // LEFT: NAME + TAGLINE + PHOTO
                Row(
                  children: [

                    // PROFILE PHOTO
                    CircleAvatar(
                      radius: 22,
                      backgroundImage: AssetImage(
                          "assets/images/profile.png"),
                    ),

                    const SizedBox(width: 12),

                    Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [

                        Text(
                          "Badhon Ahmad",
                          style: TextStyle(
                            color: fg,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        ShaderMask(
                          shaderCallback: (r) {
                            return const LinearGradient(
                              colors: [
                                Color(0xff00D2FF),
                                Color(0xffA855F7),
                              ],
                            ).createShader(r);
                          },
                          child: const Text(
                            "Engineering the Future of Humanity",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                // RIGHT NAV
                Row(
                  children: [
                    nav("About", fg),
                    nav("Education", fg),
                    nav("Skills", fg),
                    nav("Projects", fg),
                    nav("Research", fg),
                    nav("Certificates", fg),
                    nav("Contact", fg),

                    const SizedBox(width: 15),

                    // DARK MODE TOGGLE
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          dark = !dark;
                        });
                      },
                      child: CircleAvatar(
                        radius: 16,
                        backgroundColor:
                            Colors.white10,
                        child: Icon(
                          dark
                              ? Icons.light_mode
                              : Icons.dark_mode,
                          size: 16,
                          color: fg,
                        ),
                      ),
                    )
                  ],
                )
              ],
            ),
          ),

          // BODY
          Expanded(
            child: SingleChildScrollView(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                      maxWidth: 1100),
                  child: Padding(
                    padding: const EdgeInsets.all(40),
                    child: Column(
                      children: [

                        const SizedBox(height: 80),

                        // HERO
                        Column(
                          children: [

                            Text(
                              "Badhon Ahmad",
                              style: TextStyle(
                                color: fg,
                                fontSize: 60,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 20),

                            Text(
                              "$text|",
                              style: TextStyle(
                                color:
                                    fg.withOpacity(0.7),
                                fontSize: 26,
                              ),
                            ),

                            const SizedBox(height: 35),

                            Wrap(
                              spacing: 15,
                              children: [
                                outlineBtn("Resume"),
                                outlineBtn("Download CV"),
                                outlineBtn("GitHub"),
                                outlineBtn("LinkedIn"),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 100),

                        // ABOUT (CLEAN - NOT BOXED)
                        sectionTitle("About", fg),

                        const SizedBox(height: 15),

                        Text(
                          PortfolioData.about,
                          style: TextStyle(
                            color: fg.withOpacity(0.7),
                            height: 1.8,
                            fontSize: 16,
                          ),
                        ),

                        const SizedBox(height: 90),

                        // EDUCATION
                        sectionTitle("Education", fg),
                        const SizedBox(height: 25),

                        Column(
                          children: PortfolioData.education
                              .map((e) => eduCard(
                                  e[0], e[1], fg))
                              .toList(),
                        ),

                        const SizedBox(height: 90),

                        // SKILLS (4 COLUMN GRID)
                        sectionTitle("Skills", fg),
                        const SizedBox(height: 25),

                        GridView.count(
                          shrinkWrap: true,
                          crossAxisCount: 4,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                          physics:
                              const NeverScrollableScrollPhysics(),
                          children: PortfolioData.skills
                              .map((s) => skillBox(s, fg))
                              .toList(),
                        ),

                        const SizedBox(height: 90),

                        // PROJECTS
                        sectionTitle("Projects", fg),
                        const SizedBox(height: 25),

                        Column(
                          children: PortfolioData.projects
                              .map((p) => projectCard(
                                  p[0], p[1], p[2], fg))
                              .toList(),
                        ),

                        const SizedBox(height: 90),

                        // RESEARCH
                        sectionTitle("Research", fg),
                        const SizedBox(height: 15),

                        Text(
                          "${PortfolioData.researchTitle}\n${PortfolioData.researchStatus}",
                          style: TextStyle(
                            color: fg.withOpacity(0.7),
                            height: 1.6,
                          ),
                        ),

                        const SizedBox(height: 90),

                        // CONTACT
                        sectionTitle("Contact", fg),

                        const SizedBox(height: 20),

                        Text(
                          PortfolioData.phone,
                          style: TextStyle(color: fg),
                        ),
                        Text(
                          PortfolioData.email,
                          style: TextStyle(color: fg),
                        ),

                        const SizedBox(height: 120),

                        Text(
                          "Built with Flutter",
                          style: TextStyle(
                            color: fg.withOpacity(0.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // NAV ITEM
  Widget nav(String t, Color fg) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Text(
        t,
        style: TextStyle(color: fg.withOpacity(0.8)),
      ),
    );
  }

  // OUTLINE BUTTON
  Widget outlineBtn(String t) {
    return OutlinedButton(
      onPressed: () {},
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: Colors.white24),
      ),
      child: Text(t),
    );
  }

  Widget sectionTitle(String t, Color fg) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        t,
        style: TextStyle(
          color: fg,
          fontSize: 30,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget eduCard(String a, String b, Color fg) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white10),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(a, style: TextStyle(color: fg)),
          const SizedBox(height: 5),
          Text(b,
              style: TextStyle(
                  color: fg.withOpacity(0.6))),
        ],
      ),
    );
  }

  Widget skillBox(String s, Color fg) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white10),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(s, style: TextStyle(color: fg)),
    );
  }

  Widget projectCard(
      String a, String b, String c, Color fg) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white10),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(a,
              style: TextStyle(
                  color: fg,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text("$b • $c",
              style: TextStyle(
                  color: fg.withOpacity(0.6))),
        ],
      ),
    );
  }
}