class ProcessDefinition {
  final String code;
  final String name;
  final double defaultRate;
  final String description;

  const ProcessDefinition({
    required this.code,
    required this.name,
    required this.defaultRate,
    required this.description,
  });
}

class ProcessDefaults {
  static const List<ProcessDefinition> defaultProcesses = [
    ProcessDefinition(
      code: 'DX',
      name: 'Standard Denim Wash',
      defaultRate: 25.0,
      description: 'Standard enzyme & pumice stone wash for soft handfeel and indigo fading.',
    ),
    ProcessDefinition(
      code: 'DX2',
      name: 'Double Processing Wash',
      defaultRate: 5.0,
      description: 'Secondary tinting and double softening process.',
    ),
    ProcessDefinition(
      code: 'ICE',
      name: 'Ice Wash / Light Bleach',
      defaultRate: 5.0,
      description: 'Sodium hypochlorite light bleach soak for snow/ice marbling effects.',
    ),
    ProcessDefinition(
      code: 'SEMI',
      name: 'Semi Wash Treatment',
      defaultRate: 5.0,
      description: 'Light desize and rinse for raw finish with reduced stiffness.',
    ),
    ProcessDefinition(
      code: 'MONKEY',
      name: 'Monkey Spray / Scraping Finish',
      defaultRate: 15.0,
      description: 'Manual potassium permanganate spraying or localized abrasion.',
    ),
    ProcessDefinition(
      code: 'WH',
      name: 'Whisker Treatment',
      defaultRate: 10.0,
      description: 'Hand whisker pattern scraping along hip flex points.',
    ),
    ProcessDefinition(
      code: 'TAG',
      name: 'Tagging Application',
      defaultRate: 5.0,
      description: 'Permanent tag pinning for 3D crinkle effects during wash drum cycle.',
    ),
    ProcessDefinition(
      code: 'TOWELL',
      name: 'Towel Bleach Wash',
      defaultRate: 15.0,
      description: 'High-friction towel tumble with localized bleaching.',
    ),
  ];
}
