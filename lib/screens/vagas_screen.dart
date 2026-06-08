import 'package:flutter/material.dart';

class JobsScreen extends StatelessWidget {
  const JobsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050814),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            24,
            20,
            24,
            100,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // TOPO

              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: [

                  const Text(
                    "LOGO HERE",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),

                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.notifications_none,
                      color: Colors.white,
                      size: 34,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // BUSCA

              Container(
                height: 62,
                decoration: BoxDecoration(
                  color: const Color(0xFF0E1018),
                  borderRadius:
                      BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.white10,
                  ),
                ),
                child: const TextField(
                  style: TextStyle(
                    color: Colors.white,
                  ),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    prefixIcon: Icon(
                      Icons.search,
                      color: Colors.white54,
                    ),
                    hintText:
                        "Buscar artistas, trabalhos, vagas...",
                    hintStyle: TextStyle(
                      color: Colors.white54,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 34),

              const Text(
                "Vagas disponíveis",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                "Encontre oportunidades e conecte-se com seu próximo projeto.",
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 30),

              _jobCard(
                mode: "Remoto",
                value: "R\$ 2.000",
                period: "Projeto único",
              ),

              const SizedBox(height: 20),

              _jobCard(
                mode: "Híbrido",
                value: "R\$ 2.500",
                period: "Tempo integral",
              ),

              const SizedBox(height: 20),

              _jobCard(
                mode: "Presencial",
                value: "R\$ 3.000",
                period: "Meio período",
              ),

              const SizedBox(height: 20),

              _jobCard(
                mode: "Remoto",
                value: "R\$ 2.000",
                period: "Projeto único",
              ),

              const SizedBox(height: 20),

              _jobCard(
                mode: "Remoto",
                value: "R\$ 2.000",
                period: "Projeto único",
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF06070B),
        selectedItemColor: const Color(0xFF9B5CF7),
        unselectedItemColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        currentIndex: 3,

        onTap: (index) {
          // mesma lógica das outras telas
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
            label: "Perfil",
          ),
        ],
      ),
    );
  }

  Widget _jobCard({
    required String mode,
    required String value,
    required String period,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: const Color(0xFF0E1018),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: Colors.white10,
        ),
      ),

      child: Column(
        children: [

          Row(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [

              Container(
                width: 68,
                height: 68,

                decoration: BoxDecoration(
                  color: const Color(0xFF9B5CF7)
                      .withOpacity(.35),
                  borderRadius:
                      BorderRadius.circular(16),
                ),

                child: const Icon(
                  Icons.edit,
                  color: Colors.white,
                  size: 34,
                ),
              ),

              const SizedBox(width: 14),

              const Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    Text(
                      "Ilustrador(a) para projeto editorial",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),

                    SizedBox(height: 4),

                    Text(
                      "Editora Aurora",
                      style: TextStyle(
                        color: Color(0xFF9B5CF7),
                        fontSize: 18,
                      ),
                    ),

                    SizedBox(height: 4),

                    Text(
                      "Publicado há 2 dias",
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),

              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.bookmark_border,
                  color: Colors.white,
                ),
              ),
            ],
          ),

          const SizedBox(height: 22),

          Row(
            children: [

              Expanded(
                child: _tag(
                  Icons.computer_outlined,
                  mode,
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: _tag(
                  Icons.attach_money,
                  value,
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: _tag(
                  Icons.schedule,
                  period,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            height: 48,

            child: ElevatedButton(
              onPressed: () {},

              style:
                  ElevatedButton.styleFrom(
                backgroundColor:
                    const Color(0xFF9B5CF7),
                shape:
                    RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(
                    14,
                  ),
                ),
              ),

              child: const Text(
                "Quero me candidatar",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tag(
    IconData icon,
    String text,
  ) {
    return Container(
      height: 42,

      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.white24,
        ),
        borderRadius:
            BorderRadius.circular(12),
      ),

      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.center,
        children: [

          Icon(
            icon,
            color: Colors.white,
            size: 18,
          ),

          const SizedBox(width: 6),

          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}