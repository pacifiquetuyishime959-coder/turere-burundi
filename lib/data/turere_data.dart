class ChildCase {
  final String caseId;
  final String zone;
  final String situationTypeFr;
  final String situationTypeRn;
  final String urgencyFr;
  final String urgencyRn;
  final String statusFr;
  final String statusRn;
  final String note;
  final String needsSummary;
  final String referredTo;
  final String date;

  const ChildCase({
    required this.caseId,
    required this.zone,
    required this.situationTypeFr,
    required this.situationTypeRn,
    required this.urgencyFr,
    required this.urgencyRn,
    required this.statusFr,
    required this.statusRn,
    required this.note,
    required this.needsSummary,
    required this.referredTo,
    required this.date,
  });
}

class PartnerStructure {
  final String id;
  final String nameFr;
  final String nameRn;
  final String categoryFr;
  final String categoryRn;
  final String zone;
  final String servicesFr;
  final String servicesRn;

  const PartnerStructure({
    required this.id,
    required this.nameFr,
    required this.nameRn,
    required this.categoryFr,
    required this.categoryRn,
    required this.zone,
    required this.servicesFr,
    required this.servicesRn,
  });
}

class VolunteerGuide {
  final int number;
  final String titleFr;
  final String titleRn;
  final List<String> pointsFr;
  final List<String> pointsRn;

  const VolunteerGuide({
    required this.number,
    required this.titleFr,
    required this.titleRn,
    required this.pointsFr,
    required this.pointsRn,
  });
}

const List<ChildCase> initialChildCases = [
  ChildCase(
    caseId: 'TB-0001',
    zone: 'Bujumbura — Zone pilote (Démo)',
    situationTypeFr: 'Enfant vivant dans la rue',
    situationTypeRn: 'Umwana aba mw’ibarabara',
    urgencyFr: 'Élevée',
    urgencyRn: 'Ikomeye',
    statusFr: 'Évaluation en cours',
    statusRn: 'Biriko birasuzumwa',
    note: 'Dossier de démonstration anonymisé : besoin apparent d’hébergement sûr et d’écoute.',
    needsSummary: 'Hébergement sûr, alimentation, évaluation familiale.',
    referredTo: 'En attente d’orientation',
    date: '16 déc. 2026',
  ),
  ChildCase(
    caseId: 'TB-0002',
    zone: 'Bujumbura — Zone pilote (Démo)',
    situationTypeFr: 'Enfant ayant besoin de soins',
    situationTypeRn: 'Umwana akeneye ubuvuzi',
    urgencyFr: 'Moyenne',
    urgencyRn: 'Isanzwe',
    statusFr: 'Orientation acceptée',
    statusRn: 'Vyakiriwe n’ishirahamwe',
    note: 'Dossier fictif pour test : orientation vers un service de santé partenaire.',
    needsSummary: 'Soins médicaux de base, vêtements.',
    referredTo: 'Service de santé partenaire (Démo)',
    date: '15 déc. 2026',
  ),
];

const List<PartnerStructure> partnerStructuresList = [
  PartnerStructure(
    id: 'P1',
    nameFr: 'Centre d’accueil partenaire (Démo)',
    nameRn: 'Ikigo c’indaro (Akarorero)',
    categoryFr: 'Hébergement sûr & Protection',
    categoryRn: 'Indaro no gukingira',
    zone: 'Bujumbura',
    servicesFr: 'Accueil temporaire sécurisé, repas, accompagnement social.',
    servicesRn: 'Indaro y’agateganyo, imfungurwa no gufasha mu mubano.',
  ),
  PartnerStructure(
    id: 'P2',
    nameFr: 'Service médical & psychosocial (Démo)',
    nameRn: 'Ivuriro n’impuguke mu mutwe (Akarorero)',
    categoryFr: 'Santé & Psychosocial',
    categoryRn: 'Amagara n’umutima',
    zone: 'Bujumbura',
    servicesFr: 'Soins de base, écoute confidentielle et suivi spécialisé.',
    servicesRn: 'Ubuvuzi bw’ibanze no gutega amatwi mu ibanga.',
  ),
  PartnerStructure(
    id: 'P3',
    nameFr: 'École & Centre de formation (Démo)',
    nameRn: 'Ishure n’ikigo c’imyuga (Akarorero)',
    categoryFr: 'Éducation & Formation',
    categoryRn: 'Amashure n’imyuga',
    zone: 'Bujumbura',
    servicesFr: 'Réintégration scolaire et apprentissage professionnel adapté à l’âge.',
    servicesRn: 'Gusubira mw’ishure no kwiga imyuga.',
  ),
];

const List<VolunteerGuide> volunteerGuidesList = [
  VolunteerGuide(
    number: 1,
    titleFr: 'Dignité, respect et confidentialité',
    titleRn: 'Iteka, icubahiro n’ibanga',
    pointsFr: [
      'Ne publiez jamais de photo identifiable ni de nom d’enfant sur les réseaux sociaux ou une carte publique.',
      'Recueillez uniquement les informations minimales nécessaires au signalement.',
      'Chaque dossier utilise un identifiant confidentiel (ex: TB-0001).',
    ],
    pointsRn: [
      'Ntukigere ushyira ifoto canke izina ry’umwana ku karubanda.',
      'Fata gusa amakuru make akenewe mu kumenyesha.',
      'Buri dosiye ikoresha inomero y’ibanga (akarorero: TB-0001).',
    ],
  ),
  VolunteerGuide(
    number: 2,
    titleFr: 'Limites du rôle du volontaire',
    titleRn: 'Aho uruhara rw’umukorerabushake rugera',
    pointsFr: [
      'Le volontaire observe, écoute avec respect et signale de façon confidentielle.',
      'Il ne fait jamais seul d’enquête familiale, de diagnostic médical ou de placement.',
      'L’évaluation et les décisions appartiennent aux travailleurs sociaux habilités.',
    ],
    pointsRn: [
      'Umukorerabushake aritegereza, agatega amatwi akamenyesha mu ibanga.',
      'Ntashobora kugira amatohoza mu muryango canke ngo afate ingingo yenyene.',
      'Isuzuma n’ingingo bifatwa n’abakozi b’imibano babifitiye ububasha.',
    ],
  ),
  VolunteerGuide(
    number: 3,
    titleFr: 'Écoute active et premiers gestes',
    titleRn: 'Gutega amatwi mu mutekano',
    pointsFr: [
      'Parlez calmement à hauteur de l’enfant, sans le juger ni le menacer.',
      'Expliquez-lui simplement que des professionnels vont examiner comment l’aider.',
      'Respectez son intérêt supérieur à chaque étape.',
    ],
    pointsRn: [
      'Vugana n’umwana utekanye, utamucirira urubanza.',
      'Mubwire neza ko abahinga bagiye kuraba uko bamufasha.',
      'Shira imbere inyungu z’umwana muri vyose.',
    ],
  ),
];
