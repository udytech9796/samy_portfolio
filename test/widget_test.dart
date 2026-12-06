import 'package:flutter_test/flutter_test.dart';
import 'package:samy_portfolio/core/helpers/methods.dart';
import 'package:samy_portfolio/features/experience/data/model/experience_model.dart';
import 'package:samy_portfolio/features/projects/data/model/projects_model.dart';

void main() {
  test('initials derive from degree titles', () {
    expect(initialsOf('Bachelor of Computer Science'), 'CS');
    expect(initialsOf('Acme', max: 1), 'A');
  });

  test('current job is detected from dateTo', () {
    Experience job(String to, [bool? current]) => Experience.fromJson({
      'jobTitle': 'x',
      'company': 'y',
      'location': 'z',
      'dateFrom': 'Jan 2020',
      'dateTo': to,
      'isCurrent': ?current,
    });
    expect(job('Present').isCurrent, isTrue);
    expect(job(' current ').isCurrent, isTrue);
    expect(job('Dec 2022').isCurrent, isFalse);
    expect(job('Present', false).isCurrent, isFalse);
  });

  test('legacy store links are mapped and empty ones dropped', () {
    final p = Projects.fromJson({
      'projectName': 'p',
      'googleLink': 'https://play.google.com/x',
      'appleLink': '',
      'webLink': 'https://w',
    });
    expect(p.links.map((l) => l.label), ['Android', 'Web']);
    expect(p.imagePaths, isEmpty);
  });
}
