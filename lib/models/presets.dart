class Presets{
  int maxResponseLength;
  double temperature;
  double frequencyPenalty;
  double presencePenalty;
  int topK;
  double topP;
  double repetitionPenalty;
  double minP;
  double topA;
  String mainPrompt;
  bool requestModelReasoning;
  String reasoningEffort;

  Presets({
    this.maxResponseLength = 1024,
    this.temperature = 1.00,
    this.frequencyPenalty = 0.00,
    this.presencePenalty = 0.00,
    this.topK = 40,
    this.topP = 0.95,
    this.repetitionPenalty = 1.10,
    this.minP = 0.050,
    this.topA = 0.000,
    this.mainPrompt = '',
    this.requestModelReasoning = false,
    this.reasoningEffort = 'Auto',
  });
}