import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constants.dart';

class CtaButton extends StatelessWidget {
  final String buttonText;
  final Color color;
  final double padding;
  final bool isPrimary;

  const CtaButton({
    super.key,
    required this.buttonText,
    this.color = successColor,
    this.padding = 18.0,
    this.isPrimary = true,
  });

  // Função para abrir o link do WhatsApp com uma mensagem pré-definida
  Future<void> _launchWhatsApp() async {
    // Codifica a mensagem padrão para ser usada na URL
    // CORREÇÃO: Mudado de 'encodeComponent' para 'encodeComponent'
    final String message = Uri.encodeComponent(
        "Olá, gostaria de agendar uma avaliação na clínica Biodonto.");
    // Cria a URL usando o número de telefone de constants.dart
    final Uri whatsappUrl =
        Uri.parse("https://wa.me/$whatsappNumber?text=$message");

    // Tenta abrir a URL
    if (await canLaunchUrl(whatsappUrl)) {
      await launchUrl(whatsappUrl);
    } else {
      // Se a URL não puder ser aberta (erro de ambiente/navegador)
      // Em produção, você adicionaria um SnackBar ou Toast para avisar o usuário.
    }
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: _launchWhatsApp,
      // Ícone corrigido: Usando Icons.message_rounded em vez do inexistente Icons.whatsapp
      icon: const Icon(Icons.message_rounded, size: 24),
      label: Padding(
        padding:
            EdgeInsets.symmetric(vertical: padding, horizontal: padding / 2),
        child: Text(
          buttonText,
          style: TextStyle(
            fontSize: 18,
            fontWeight: isPrimary ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ),
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        elevation: 5,
      ),
    );
  }
}
// Final do arquivo lib/widgets/cta_button.dart
