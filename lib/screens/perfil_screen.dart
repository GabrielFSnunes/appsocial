import 'package:flutter/material.dart';
import 'home_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF06070B),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF06070B),
        selectedItemColor: const Color(0xFF9B5CF7),
        unselectedItemColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        currentIndex: 4,

        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const HomeScreen()),
            );
          }
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Início",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people_outline),
            label: "Artistas",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.image_outlined),
            label: "Trabalhos",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.campaign_outlined),
            label: "Vagas",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: "Perfil",
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // =========================
              // CAPA
              // =========================
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 180,
                    width: double.infinity,
                    color: Colors.grey.shade700,
                    child: const Center(
                      child: Text(
                        "CAPA",
                        style: TextStyle(color: Colors.white54),
                      ),
                    ),
                  ),

                  Positioned(
                    top: 10,
                    right: 10,
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.edit_outlined,
                            color: Colors.white,
                          ),
                        ),

                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.settings_outlined,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Positioned(
                    left: 24,
                    bottom: -60,
                    child: Stack(
                      children: [
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.grey.shade700,
                            border: Border.all(
                              color: const Color(0xFF9B5CF7),
                              width: 4,
                            ),
                          ),
                          child: const Center(
                            child: Text(
                              "FOTO",
                              style: TextStyle(color: Colors.white54),
                            ),
                          ),
                        ),

                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: CircleAvatar(
                            radius: 20,
                            backgroundColor: const Color(0xFF9B5CF7),
                            child: const Icon(
                              Icons.camera_alt,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 80),

              // =========================
              // INFO PERFIL
              // =========================
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            "Lia Martins",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const Icon(Icons.verified, color: Color(0xFF9B5CF7)),

                        const SizedBox(width: 0),

                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF9B5CF7),
                          ),
                          child: const Text(
                            "Entrar em contato",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),

                        const SizedBox(width: 10),

                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white24),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: IconButton(
                            onPressed: () {},
                            icon: const Icon(
                              Icons.more_horiz,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      "Ilustradora Digital & Concept Artist",
                      style: TextStyle(color: Color(0xFF9B5CF7), fontSize: 18),
                    ),

                    const SizedBox(height: 8),

                    const Row(
                      children: [
                        Text(
                          "siteexterno.com",
                          style: TextStyle(color: Colors.white70),
                        ),

                        SizedBox(width: 4),

                        Icon(Icons.link, size: 16, color: Color(0xFF9B5CF7)),
                      ],
                    ),

                    const SizedBox(height: 6),

                    const Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          color: Colors.white70,
                          size: 18,
                        ),

                        SizedBox(width: 4),

                        Text(
                          "São Paulo, SP",
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // CARD INFO
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0E1018),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                const Icon(
                                  Icons.brush,
                                  color: Color(0xFF9B5CF7),
                                ),

                                const SizedBox(height: 8),

                                const Text(
                                  "Formato de trabalho",
                                  style: TextStyle(color: Colors.white70),
                                ),

                                const SizedBox(height: 4),

                                const Text(
                                  "Remoto",
                                  style: TextStyle(
                                    color: Color(0xFF9B5CF7),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Container(
                            width: 1,
                            height: 60,
                            color: Colors.white12,
                          ),

                          Expanded(
                            child: Column(
                              children: [
                                const Icon(
                                  Icons.brush,
                                  color: Color(0xFF9B5CF7),
                                ),

                                const SizedBox(height: 8),

                                const Text(
                                  "Disponibilidade",
                                  style: TextStyle(color: Colors.white70),
                                ),

                                const SizedBox(height: 4),

                                const Text(
                                  "Tempo integral",
                                  style: TextStyle(
                                    color: Color(0xFF9B5CF7),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    const Text(
                      "Apaixonada por contar histórias através de imagens. Exploro o entrelaçamento do real e do imaginário em cada traço. Sempre em busca de novos desafios e conexões criativas.",
                      style: TextStyle(
                        color: Colors.white,
                        height: 1.7,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(height: 24),

                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              "125",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 24,
                              ),
                            ),
                            Text(
                              "Seguindo",
                              style: TextStyle(color: Colors.white70),
                            ),
                          ],
                        ),

                        const SizedBox(width: 40),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              "2.348",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 24,
                              ),
                            ),
                            Text(
                              "Seguidores",
                              style: TextStyle(color: Colors.white70),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    const SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _ProfileTab(
                            icon: Icons.grid_view,
                            text: "Portfólio",
                            selected: true,
                          ),

                          _ProfileTab(
                            icon: Icons.person_outline,
                            text: "Sobre",
                          ),

                          _ProfileTab(
                            icon: Icons.work_outline,
                            text: "Vagas aplicadas",
                          ),

                          _ProfileTab(
                            icon: Icons.bookmark_border,
                            text: "Salvos",
                          ),

                          _ProfileTab(
                            icon: Icons.favorite_border,
                            text: "Curtidas",
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 3,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.78,
                      children: const [
                        _PortfolioItem(isAddButton: true),

                        _PortfolioItem(),
                        _PortfolioItem(),
                        _PortfolioItem(),
                        _PortfolioItem(),
                        _PortfolioItem(),
                        _PortfolioItem(),
                        _PortfolioItem(),
                        _PortfolioItem(),
                      ],
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileTab extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool selected;

  const _ProfileTab({
    required this.icon,
    required this.text,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 24),
      child: Row(
        children: [
          Icon(icon, color: selected ? const Color(0xFF9B5CF7) : Colors.white),

          const SizedBox(width: 6),

          Text(
            text,
            style: TextStyle(
              color: selected ? const Color(0xFF9B5CF7) : Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _PortfolioItem extends StatelessWidget {
  final bool isAddButton;

  const _PortfolioItem({this.isAddButton = false});

  @override
  Widget build(BuildContext context) {
    if (isAddButton) {
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFF9B5CF7), width: 2),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add, size: 48, color: Color(0xFF9B5CF7)),
            SizedBox(height: 8),
            Text("Adicionar obra", style: TextStyle(color: Color(0xFF9B5CF7))),
          ],
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.grey,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Center(
        child: Text("IMG", style: TextStyle(color: Colors.white54)),
      ),
    );
  }
}
