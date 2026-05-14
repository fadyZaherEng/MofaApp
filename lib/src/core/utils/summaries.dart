enum Summaries {
  Milestones,
  KPIs,
  Tasks,
  Approvals,
}
Summaries parseSummary(String value) {
  return Summaries.values.firstWhere(
        (e) => e.name == value,
    orElse: () => Summaries.Milestones,
  );
}