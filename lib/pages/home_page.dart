import 'package:flutter/material.dart';
import '../constants.dart';
import '../widgets/cta_button.dart';
import 'package:url_launcher/url_launcher.dart';

// Definição de Breakpoints para Responsividade
const double desktopBreakpoint = 1000;
const double tabletBreakpoint = 600;

// HomePage agora é um StatefulWidget para gerenciar as chaves de rolagem.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // 1. Chaves Globais para Identificar as Seções
  final GlobalKey _heroKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _servicesKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  // Função de rolagem (Scroll)
  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Mapeamento dos nomes para as chaves
    final Map<String, GlobalKey> navItems = {
      "Início": _heroKey,
      "O Dr.": _aboutKey,
      "Serviços": _servicesKey,
      "Contato": _contactKey,
    };

    return Scaffold(
      backgroundColor: backgroundColor,
      // Usando 'drawer' para abrir o menu da esquerda
      drawer: buildDrawer(context, navItems, _scrollToSection),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            // Navbar com lógica de navegação
            NavBar(
              navItems: navItems,
              onNavTap: _scrollToSection,
            ),
            // Conteúdo Principal Responsivo com as Chaves
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > desktopBreakpoint) {
                  return DesktopLayout(
                    heroKey: _heroKey,
                    aboutKey: _aboutKey,
                    servicesKey: _servicesKey,
                    contactKey: _contactKey,
                  );
                } else if (constraints.maxWidth > tabletBreakpoint) {
                  return TabletLayout(
                    heroKey: _heroKey,
                    aboutKey: _aboutKey,
                    servicesKey: _servicesKey,
                    contactKey: _contactKey,
                  );
                } else {
                  return MobileLayout(
                    heroKey: _heroKey,
                    aboutKey: _aboutKey,
                    servicesKey: _servicesKey,
                    contactKey: _contactKey,
                  );
                }
              },
            ),
            const Footer(),
          ],
        ),
      ),
    );
  }
}

// Drawer para dispositivos móveis
Widget buildDrawer(BuildContext context, Map<String, GlobalKey> navItems,
    Function(GlobalKey) onNavTap) {
  return Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        DrawerHeader(
          decoration: BoxDecoration(color: primaryColor),
          child: Text(clinicName,
              style: const TextStyle(color: Colors.white, fontSize: 24)),
        ),
        ...navItems.entries.map((entry) => ListTile(
              leading: Icon(Icons.arrow_right, color: primaryColor),
              title: Text(entry.key, style: const TextStyle(fontSize: 16)),
              onTap: () {
                onNavTap(entry.value);
                Navigator.pop(context); // Fecha o drawer
              },
            )),
        const Divider(),
        ListTile(
          title: const CtaButton(
            buttonText: "Agendar",
            padding: 10,
          ),
          onTap: () {
            // Ação de agendamento no CTA do botão
          },
        ),
      ],
    ),
  );
}

// ====================================================================
// WIDGETS DE LAYOUT RESPONSIVO (Decidem a estrutura geral)
// ====================================================================

// --- Desktop Layout (Tela Grande) ---
class DesktopLayout extends StatelessWidget {
  final GlobalKey heroKey;
  final GlobalKey aboutKey;
  final GlobalKey servicesKey;
  final GlobalKey contactKey;

  const DesktopLayout({
    super.key,
    required this.heroKey,
    required this.aboutKey,
    required this.servicesKey,
    required this.contactKey,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 100.0, vertical: 40.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          HeroSection(key: heroKey, isDesktop: true),
          const SizedBox(height: 80),
          AboutSection(key: aboutKey, isDesktop: true),
          const SizedBox(height: 80),
          ServicesSection(key: servicesKey, isDesktop: true),
          const SizedBox(height: 80),
          ContactSection(key: contactKey, isDesktop: true),
        ],
      ),
    );
  }
}

// --- Tablet Layout (Tela Média) ---
class TabletLayout extends StatelessWidget {
  final GlobalKey heroKey;
  final GlobalKey aboutKey;
  final GlobalKey servicesKey;
  final GlobalKey contactKey;

  const TabletLayout({
    super.key,
    required this.heroKey,
    required this.aboutKey,
    required this.servicesKey,
    required this.contactKey,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 30.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          HeroSection(key: heroKey, isDesktop: false),
          const SizedBox(height: 60),
          AboutSection(key: aboutKey, isDesktop: false),
          const SizedBox(height: 60),
          ServicesSection(key: servicesKey, isDesktop: false),
          const SizedBox(height: 60),
          ContactSection(key: contactKey, isDesktop: false),
        ],
      ),
    );
  }
}

// --- Mobile Layout (Tela Pequena) ---
class MobileLayout extends StatelessWidget {
  final GlobalKey heroKey;
  final GlobalKey aboutKey;
  final GlobalKey servicesKey;
  final GlobalKey contactKey;

  const MobileLayout({
    super.key,
    required this.heroKey,
    required this.aboutKey,
    required this.servicesKey,
    required this.contactKey,
  });

  @override
  Widget build(BuildContext context) {
    // Reduzindo o padding horizontal para que os elementos tenham mais espaço
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          HeroSection(key: heroKey, isDesktop: false),
          const SizedBox(height: 40),
          AboutSection(key: aboutKey, isDesktop: false),
          const SizedBox(height: 40),
          ServicesSection(key: servicesKey, isDesktop: false),
          const SizedBox(height: 40),
          ContactSection(key: contactKey, isDesktop: false),
        ],
      ),
    );
  }
}

// ====================================================================
// COMPONENTES DA PÁGINA (Funcionais, reutilizáveis)
// ====================================================================

// --- NavBar (Agora aceita a função de rolagem) ---
class NavBar extends StatelessWidget implements PreferredSizeWidget {
  final Map<String, GlobalKey> navItems;
  final Function(GlobalKey) onNavTap;

  const NavBar({
    super.key,
    required this.navItems,
    required this.onNavTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > desktopBreakpoint;

    return Container(
      // Padding ajustado para mobile
      padding:
          EdgeInsets.symmetric(horizontal: isDesktop ? 100 : 15, vertical: 15),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Ícone do App atualizado para Icons.sentiment_satisfied_alt (Sorriso Feliz)
              Icon(
                Icons.sentiment_satisfied_alt,
                color: primaryColor,
                size: isDesktop ? 28 : 22,
              ),
              const SizedBox(width: 8),
              Text(
                clinicName,
                style: TextStyle(
                  color: primaryColor,
                  fontSize: isDesktop ? 28 : 22,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          if (isDesktop)
            Row(
              children: [
                // Itera sobre os itens de navegação e associa a função de rolagem
                ...navItems.entries.map((entry) =>
                    _navItem(entry.key, () => onNavTap(entry.value))),
                const SizedBox(width: 20),
                const CtaButton(
                  buttonText: "Agendar via WhatsApp",
                  padding: 10,
                  isPrimary: false,
                ),
              ],
            )
          else
            IconButton(
              // Ícone do Menu (hambúrguer) para mobile
              icon: const Icon(Icons.menu, color: primaryColor),
              onPressed: () {
                // Chamando openDrawer() para abrir o menu da esquerda
                Scaffold.of(context).openDrawer();
              },
            ),
        ],
      ),
    );
  }

  // Widget _navItem agora aceita um callback
  Widget _navItem(String text, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(left: 30.0),
      child: InkWell(
        onTap: onTap, // Ação de clique para rolar
        child: Text(
          text,
          style: const TextStyle(
            color: textColor,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60.0);
}

// --- Hero Section (A primeira e mais persuasiva seção) ---
class HeroSection extends StatelessWidget {
  final bool isDesktop;
  const HeroSection({super.key, required this.isDesktop});
// Conteúdo omitido para brevidade...

  @override
  Widget build(BuildContext context) {
    return Container(
      // Padding interno ajustado para mobile
      padding: EdgeInsets.all(isDesktop ? 40 : 25),
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 5))
        ],
      ),
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: _buildTextContent(isDesktop)),
                const SizedBox(width: 50),
                Expanded(flex: 2, child: _buildImagePlaceholder(1)),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildTextContent(isDesktop),
                const SizedBox(height: 30),
                _buildImagePlaceholder(0.8),
              ],
            ),
    );
  }

  Widget _buildTextContent(bool isDesktop) {
    return Column(
      crossAxisAlignment:
          isDesktop ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: <Widget>[
        Text(
          heroTitle,
          style: TextStyle(
            color: Colors.white,
            // Tamanho de fonte do título Hero ajustado para mobile
            fontSize: isDesktop ? 48 : 30,
            fontWeight: FontWeight.bold,
          ),
          textAlign: isDesktop ? TextAlign.left : TextAlign.center,
        ),
        const SizedBox(height: 20),
        Text(
          heroSubtitle,
          style: TextStyle(
            color: Colors.white70,
            fontSize: isDesktop ? 20 : 16,
          ),
          textAlign: isDesktop ? TextAlign.left : TextAlign.center,
        ),
        const SizedBox(height: 30),
        // CTA Principal logo após a mensagem de impacto
        const CtaButton(
          buttonText: "Agende sua Consulta Agora!",
          padding: 20,
        ),
      ],
    );
  }

  Widget _buildImagePlaceholder(double widthFactor) {
    // Usar um placeholder para a imagem do dentista/clínica
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 400),
      height: 300,
      decoration: BoxDecoration(
        color: accentColor.withOpacity(0.5),
        borderRadius: BorderRadius.circular(10),
      ),
      alignment: Alignment.center,
      child: const Text(
        "Foto: Dr. Tarciso e Clínica",
        style: TextStyle(color: Colors.white, fontSize: 18),
      ),
    );
  }
}

// --- About Section (Foco no profissional para gerar confiança) ---
class AboutSection extends StatelessWidget {
  final bool isDesktop;
  const AboutSection({super.key, required this.isDesktop});
// Conteúdo omitido para brevidade...
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        // Padding interno ajustado para mobile
        padding: EdgeInsets.all(isDesktop ? 40.0 : 30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              "Conheça o Dr. $dentistName",
              style: TextStyle(
                color: primaryColor,
                // Tamanho de fonte do título About ajustado para mobile
                fontSize: isDesktop ? 36 : 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(color: accentColor, thickness: 3, endIndent: 50),
            const SizedBox(height: 20),
            Text(
              "Com mais de 45 anos de experiência e centenas de sorrisos transformados, o Dr. Tarciso Renato Rodrigues é especialista em Odontologia Estética e Implantodontia. Nossa missão é oferecer um tratamento humanizado, utilizando tecnologia de ponta para garantir resultados duradouros e a sua total satisfação. Venha ser atendido por um profissional que coloca a sua saúde e bem-estar em primeiro lugar.",
              style: TextStyle(
                  fontSize: isDesktop ? 18 : 16, height: 1.5, color: textColor),
            ),
            const SizedBox(height: 30),
            const Center(
              // CTA Secundário para engajamento
              child: CtaButton(
                buttonText: "Tire suas Dúvidas no WhatsApp",
                color: accentColor,
                padding: 15,
                isPrimary: false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- Services Section (Lista os tratamentos de forma clara) ---
class ServicesSection extends StatelessWidget {
  final bool isDesktop;
  const ServicesSection({super.key, required this.isDesktop});
// Conteúdo omitido para brevidade...
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        const Text(
          "Nossos Serviços",
          style: TextStyle(
            color: primaryColor,
            fontSize: 36,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 30),
        // Layout adaptativo para os cards de serviço (Row no Desktop, Wrap no Mobile/Tablet)
        isDesktop
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: services
                    .map((s) => Expanded(child: ServiceCard(service: s)))
                    .toList(),
              )
            : Wrap(
                spacing: 15.0, // Espaçamento horizontal ligeiramente reduzido
                runSpacing: 15.0, // Espaçamento vertical ligeiramente reduzido
                alignment: WrapAlignment.center,
                children: services
                    .map((s) => SizedBox(
                          // Largura fixa que funciona bem na maioria dos mobiles/tablets
                          width: MediaQuery.of(context).size.width * 0.85 > 350
                              ? 350
                              : MediaQuery.of(context).size.width * 0.85,
                          child: ServiceCard(service: s),
                        ))
                    .toList(),
              ),
        const SizedBox(height: 40),
        // CTA de reforço após listar os serviços
        const CtaButton(
          buttonText: "Quero Transformar Meu Sorriso!",
          padding: 20,
        ),
      ],
    );
  }
}

class ServiceCard extends StatelessWidget {
  final Service service;
  const ServiceCard({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: const EdgeInsets.all(5), // Margem leve ao redor do card
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Icon(service.icon, color: primaryColor, size: 40),
            const SizedBox(height: 10),
            Text(
              service.title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              service.description,
              style: const TextStyle(fontSize: 16, color: textColor),
            ),
          ],
        ),
      ),
    );
  }
}

// --- Contact Section (Informações de contato e formulário) ---
class ContactSection extends StatelessWidget {
  final bool isDesktop;
  const ContactSection({super.key, required this.isDesktop});
// Conteúdo omitido para brevidade...
  @override
  Widget build(BuildContext context) {
    return Container(
      // Padding interno ajustado para mobile
      padding: EdgeInsets.all(isDesktop ? 40 : 30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: accentColor.withOpacity(0.5)),
      ),
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _buildContactInfo(isDesktop)),
                const SizedBox(width: 40),
                Expanded(child: _buildContactForm()),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildContactInfo(isDesktop),
                const SizedBox(height: 40),
                _buildContactForm(),
              ],
            ),
    );
  }

  Widget _buildContactInfo(bool isDesktop) {
    return Column(
      crossAxisAlignment:
          isDesktop ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        Text(
          "Entre em Contato",
          style: TextStyle(
            color: primaryColor,
            // Tamanho de fonte do título Contact ajustado para mobile
            fontSize: isDesktop ? 32 : 28,
            fontWeight: FontWeight.bold,
          ),
          textAlign: isDesktop ? TextAlign.left : TextAlign.center,
        ),
        const SizedBox(height: 20),
        _contactDetail(Icons.location_on, clinicAddress, isDesktop),
        _contactDetail(Icons.phone, whatsappNumber, isDesktop),
        _contactDetail(Icons.email, clinicEmail, isDesktop),
        const SizedBox(height: 20),
        const CtaButton(
          buttonText: "Chame no WhatsApp!",
          color: successColor,
          padding: 12,
        ),
      ],
    );
  }

  Widget _contactDetail(IconData icon, String text, bool isDesktop) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment:
            isDesktop ? MainAxisAlignment.start : MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: accentColor),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              text,
              style: const TextStyle(fontSize: 16, color: textColor),
              textAlign: isDesktop ? TextAlign.left : TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactForm() {
    // Formulário simplificado (apenas UI, sem lógica de envio)
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Text(
          "Envie uma Mensagem",
          style: TextStyle(
              fontSize: 24, fontWeight: FontWeight.w600, color: textColor),
        ),
        const SizedBox(height: 20),
        const TextField(
          decoration: InputDecoration(
            labelText: 'Nome Completo',
            border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(8))),
          ),
        ),
        const SizedBox(height: 15),
        const TextField(
          decoration: InputDecoration(
            labelText: 'E-mail ou Telefone',
            border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(8))),
          ),
        ),
        const SizedBox(height: 15),
        const TextField(
          maxLines: 4,
          decoration: InputDecoration(
            labelText: 'Sua Mensagem',
            border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(8))),
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            // Lógica de envio de formulário (mock)
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child: const Text("Enviar Mensagem", style: TextStyle(fontSize: 18)),
        ),
      ],
    );
  }
}

// --- Footer ---
class Footer extends StatelessWidget {
  const Footer({super.key});

  // Função para abrir link externo (Instagram)
  Future<void> _launchExternalUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: primaryColor,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 80),
      width: double.infinity,
      child: Column(
        children: <Widget>[
          Text(
            clinicName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            // "© ${DateTime.now().year} Todos os direitos reservados. Biodonto - Dr. Tarciso Renato Rodrigues.",
            "  © ${DateTime.now().year} Todos os direitos reservados.  ACS System - Contato: ${acsPhone}",
            style: const TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Botão do Instagram
              IconButton(
                icon: const Icon(Icons.share,
                    color: Colors.white,
                    size: 30), // Placeholder para ícone do Instagram
                onPressed: () => _launchExternalUrl(instagramUrl),
                tooltip: 'Siga-nos no Instagram',
              ),
              const SizedBox(width: 20),
              // Link para e-mail
              InkWell(
                onTap: () => _launchExternalUrl('mailto:$clinicEmail'),
                child:
                    const Text(acsEmail, style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
