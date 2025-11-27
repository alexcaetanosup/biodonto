import 'package:flutter/material.dart';

// --- Informações da Clínica ---
const String clinicName = "Biodonto";
const String dentistName = "Tarciso Rodrigues";
const String clinicAddress =
    "Rua António Soares Leitão, 36, Pq Campolim, Sorocaba, SP";
const String whatsappNumber = "(15) 99778-2643";
const String clinicEmail = "tarkika@terra.com.br";
const String acsEmail = "alexcaetanosuporte@gmail.com";
const String acsPhone = "(15) 99696-5727";
const String instagramUrl = "https://instagram.com/biodonto"; // URL de exemplo

// --- Cores ---
const Color primaryColor = Color(0xFF00796B); // Teal Escuro, profissional
const Color accentColor = Color(0xFFFF9800); // Laranja, para destaque e CTA
const Color backgroundColor = Color(0xFFF5F5F5); // Cinza claro para fundo
const Color textColor = Color(0xFF333333); // Texto principal
const Color successColor = Color(0xFF4CAF50); // Verde para WhatsApp/Sucesso

// --- Conteúdo de Texto ---
const String heroTitle = "Seu Novo Sorriso Começa Aqui na Biodonto";
const String heroSubtitle =
    "Especialistas em Implantodontia e Estética Dental. Agende sua avaliação sem compromisso e descubra o poder de um sorriso saudável.";

// --- Estrutura de Serviços ---
class Service {
  Service(this.title, this.description, this.icon);

  final String description;
  final IconData icon;
  final String title;
}

final List<Service> services = [
  Service(
    "Implantes Dentários",
    "Soluções definitivas para a perda de dentes, garantindo função e estética natural.",
    Icons.medical_services,
  ),
  Service(
    "Lentes de Contato",
    "Transformação rápida do sorriso com facetas ultrafinas, corrigindo imperfeições.",
    Icons.star,
  ),
  Service(
    "Clareamento Dental",
    "Tratamento seguro e eficaz para dentes mais brancos e luminosos.",
    Icons.brightness_high,
  ),
  Service(
    "Ortodontia",
    "Alinhamento dos dentes com aparelhos modernos, incluindo opções transparentes.",
    Icons.linear_scale,
  ),
];
// --- Estrutura de Depoimentos ---
