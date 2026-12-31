/// Prices start here; the store, Detail and Pix only exist in Brazil.
const baseCountry = 'BR';
const baseCurrency = 'BRL';

// shortcut: only the likely countries have a name here, others show their code;
// add the missing ones when the admin starts selling there.
const _names = {
  'AR': 'Argentina',
  'AU': 'Austrália',
  'BR': 'Brasil',
  'CA': 'Canadá',
  'CH': 'Suíça',
  'CL': 'Chile',
  'CN': 'China',
  'CO': 'Colômbia',
  'DE': 'Alemanha',
  'ES': 'Espanha',
  'FR': 'França',
  'GB': 'Reino Unido',
  'IE': 'Irlanda',
  'IN': 'Índia',
  'IT': 'Itália',
  'JP': 'Japão',
  'KR': 'Coreia do Sul',
  'MX': 'México',
  'NL': 'Países Baixos',
  'NZ': 'Nova Zelândia',
  'PE': 'Peru',
  'PT': 'Portugal',
  'PY': 'Paraguai',
  'US': 'Estados Unidos',
  'UY': 'Uruguai',
};

String countryName(String code) => _names[code] ?? code;
