import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'perfil_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF080808),

      // NAVBAR FIXA
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color.fromARGB(255, 16, 17, 19),
        selectedItemColor: const Color(0xFF9B5CF7),
        unselectedItemColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        onTap: (index) {
          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const LoginScreen()),
            );
          }

          if (index == 4) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfileScreen()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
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
            label: "Perfil",
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // BANNER COM PESQUISA FLUTUANTE
              Stack(
                clipBehavior: Clip.none,
                children: [
                  // Banner com imagem local
                  Container(
                    height: 320,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(28),
                        bottomRight: Radius.circular(28),
                      ),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/banner.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(28),
                          bottomRight: Radius.circular(28),
                        ),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withOpacity(0.3),
                            Colors.black.withOpacity(0.7),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Logo e Notificações
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Image.asset(
                              'assets/images/logo.png',
                              height: 30,
                              width: 30,
                              errorBuilder: (context, error, stackTrace) {
                                return const Text(
                                  "LOGO",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                  ),
                                );
                              },
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: const Icon(
                                Icons.notifications_none,
                                color: Colors.white,
                                size: 30,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 30),

                        const Text(
                          "Conectando",
                          style: TextStyle(color: Colors.white, fontSize: 28),
                        ),

                        const Text(
                          "artistas.",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const Text(
                          "Criando",
                          style: TextStyle(color: Colors.white, fontSize: 28),
                        ),

                        const Text(
                          "possibilidades.",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 5),

                        const Text(
                          "Bem-vindo de volta! 👋",
                          style: TextStyle(color: Colors.white70, fontSize: 15),
                        ),
                      ],
                    ),
                  ),

                  // Barra de pesquisa flutuante
                  Positioned(
                    left: 20,
                    right: 20,
                    bottom: -28,
                    child: TextField(
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: "Buscar artistas, trabalhos, vagas...",
                        hintStyle: const TextStyle(color: Colors.white38),
                        prefixIcon: const Icon(
                          Icons.search,
                          color: Colors.white70,
                        ),
                        filled: true,
                        fillColor: const Color(0xFF0E1018),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 45),

              // CATEGORIAS
              SizedBox(
                height: 120,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  children: [
                    _CategoryItem(
                      label: "Artistas",
                      imagePath: 'assets/images/c1.png',
                    ),
                    _CategoryItem(
                      label: "Músicos",
                      imagePath: 'assets/images/c2.png',
                    ),
                    _CategoryItem(
                      label: "Floristas",
                      imagePath: 'assets/images/c3.png',
                    ),
                    _CategoryItem(
                      label: "Artesãos",
                      imagePath: 'assets/images/c4.png',
                    ),
                    _CategoryItem(
                      label: "Fotógrafos",
                      imagePath: 'assets/images/c5.png',
                    ),
                    _CategoryItem(
                      label: "Outros",
                      imagePath: 'assets/images/c6.png',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Linha separadora
              Center(
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.88,
                  height: 2,
                  decoration: BoxDecoration(
                    color: Colors.white12,
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              _buildSectionTitle("Destaques"),

              const SizedBox(height: 20),

              SizedBox(
                height: 260,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  children: const [
                    _ArtistCard(
                      name: "Ana Silva",
                      role: "Ilustradora",
                      imagePath: 'assets/images/test1.png',
                      profileImagePath: 'assets/images/testp1.png',
                    ),
                    _ArtistCard(
                      name: "Carlos Mendes",
                      role: "Músico",
                      imagePath: 'assets/images/test2.png',
                      profileImagePath: 'assets/images/testp2.png',
                    ),
                    _ArtistCard(
                      name: "Beatriz Costa",
                      role: "Fotógrafa",
                      imagePath: 'assets/images/test3.png',
                      profileImagePath: 'assets/images/testp3.png',
                    ),
                    _ArtistCard(
                      name: "Daniel Oliveira",
                      role: "Artesão",
                      imagePath: 'assets/images/test4.png',
                      profileImagePath: 'assets/images/testp4.png',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Linha separadora
              Center(
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.88,
                  height: 2,
                  decoration: BoxDecoration(
                    color: Colors.white12,
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              _buildSectionTitle("Vagas em destaque"),

              const SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0E1018),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Ícone da vaga (mantido como ícone)
                          Container(
                            width: 78,
                            height: 78,
                            decoration: BoxDecoration(
                              color: const Color(0xFF6C5A8E),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(
                              Icons.edit,
                              color: Colors.white,
                              size: 42,
                            ),
                          ),

                          const SizedBox(width: 15),

                          // Informações da vaga
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Ilustrador(a) para projeto editorial",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  "Editora Aurora",
                                  style: TextStyle(color: Color(0xFF9B5CF7)),
                                ),
                                SizedBox(height: 8),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.computer,
                                      size: 18,
                                      color: Colors.white70,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      "Remoto",
                                      style: TextStyle(color: Colors.white70),
                                    ),
                                    SizedBox(width: 16),
                                    Icon(
                                      Icons.attach_money,
                                      size: 18,
                                      color: Colors.white70,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      "Pagamento",
                                      style: TextStyle(color: Colors.white70),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          // Botão salvar
                          IconButton(
                            onPressed: null,
                            icon: const Icon(
                              Icons.bookmark_border,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      // Data da vaga
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: const [
                          Text(
                            "Há 2 dias",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            "Ver todos",
            style: TextStyle(color: Color(0xFF9B5CF7), fontSize: 16),
          ),
        ],
      ),
    );
  }
}

class _CategoryItem extends StatelessWidget {
  final String label;
  final String imagePath;

  const _CategoryItem({required this.label, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 6),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
              ),
            ),
            // Removeu o Container com overlay e o ícone
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _ArtistCard extends StatelessWidget {
  final String name;
  final String role;
  final String imagePath;
  final String profileImagePath;

  const _ArtistCard({
    required this.name,
    required this.role,
    required this.imagePath,
    required this.profileImagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 145,
      margin: const EdgeInsets.only(right: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundImage: AssetImage(profileImagePath),
                backgroundColor: Colors.grey,
                child: const SizedBox.shrink(),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      role,
                      style: const TextStyle(
                        color: Colors.white60,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
