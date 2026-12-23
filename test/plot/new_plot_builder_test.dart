import 'package:digital_amin/features/presentation/screens/plot/presentation/models/plot_form_controllers.dart';
import 'package:digital_amin/features/presentation/screens/plot/presentation/models/plot_location.dart';
import 'package:digital_amin/features/presentation/screens/plot/presentation/providers/new_plot_form_provider.dart';
import 'package:digital_amin/features/presentation/screens/plot/presentation/utils/new_plot_builder.dart';
import 'package:flutter_test/flutter_test.dart';

const _full = PlotLocation(
  division: 'ঢাকা',
  district: 'গাজীপুর',
  upazila: 'কালীগঞ্জ',
  union: 'তুমুলিয়া',
  mouza: 'বাহাদুরপুর',
);

const _texts = PlotFormTexts(jl: '12', dag: '85', khatian: '', owner: '');

void main() {
  group('NewPlotBuilder.validate', () {
    test('বিভাগ না থাকলে আগে বিভাগের বার্তা আসে', () {
      const state = NewPlotFormState(location: PlotLocation());
      expect(NewPlotBuilder.validate(state, _texts), 'বিভাগ নির্বাচন করুন।');
    });

    test('দাগ ফাঁকা বা শুধু স্পেস হলে দাগের বার্তা আসে', () {
      const state = NewPlotFormState(location: _full);
      const noDag = PlotFormTexts(jl: '12', dag: ' ', khatian: '', owner: '');
      expect(
        NewPlotBuilder.validate(state, noDag),
        'দাগ নম্বর অবশ্যই দিতে হবে।',
      );
    });

    test('মৌজা, জে.এল., খতিয়ান ও মালিক ফাঁকা থাকলেও সংরক্ষণ আটকায় না', () {
      const state = NewPlotFormState(
        location: PlotLocation(
          division: 'ঢাকা',
          district: 'গাজীপুর',
          upazila: 'কালীগঞ্জ',
          union: 'তুমুলিয়া',
        ),
      );
      const onlyDag = PlotFormTexts(jl: '', dag: '85', khatian: '', owner: '');
      // শুধু পরিমাপ বাকি; মৌজা/জেএল/খতিয়ান/মালিকের বার্তা আসে না।
      expect(
        NewPlotBuilder.validate(state, onlyDag),
        'প্রথমে ক্যালকুলেটর দিয়ে জমির পরিমাপ করুন।',
      );
    });

    test('ইউনিয়ন না থাকলে ইউনিয়নের বার্তা আসে', () {
      const state = NewPlotFormState(
        location: PlotLocation(
          division: 'ঢাকা',
          district: 'গাজীপুর',
          upazila: 'কালীগঞ্জ',
        ),
      );
      expect(NewPlotBuilder.validate(state, _texts), isNotNull);
      expect(
        NewPlotBuilder.validate(state, _texts),
        isNot('প্রথমে ক্যালকুলেটর দিয়ে জমির পরিমাপ করুন।'),
      );
    });

    test('পরিমাপ ছাড়া সংরক্ষণ করা যায় না', () {
      const state = NewPlotFormState(location: _full);
      expect(
        NewPlotBuilder.validate(state, _texts),
        'প্রথমে ক্যালকুলেটর দিয়ে জমির পরিমাপ করুন।',
      );
    });
  });

  test('NewPlotBuilder.draft: লেখার ফাঁকা জায়গা কাটে, অবস্থান রাখে', () {
    const state = NewPlotFormState(location: _full);
    const texts = PlotFormTexts(
      jl: ' 12 ',
      dag: ' 85',
      khatian: '7 ',
      owner: ' রহিম ',
    );
    final draft = NewPlotBuilder.draft(state, texts);
    expect(draft.jlNumber, '12');
    expect(draft.dagNumber, '85');
    expect(draft.khatianNumber, '7');
    expect(draft.ownerName, 'রহিম');
    expect(draft.mouza, 'বাহাদুরপুর');
  });

  test('PlotLocation.withMouza বাকি অবস্থান বদলায় না', () {
    final changed = _full.withMouza('নতুন');
    expect(changed.mouza, 'নতুন');
    expect(changed.union, 'তুমুলিয়া');
    expect(_full.withMouza(null).mouza, isNull);
  });
}
