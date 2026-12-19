import 'package:landpast_server/src/generated/protocol.dart';
import 'package:landpast_server/src/seed.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Land endpoint', (sessionBuilder, endpoints) {
    test(
      'when seedIfEmpty runs twice then it seeds Telangana datasets once',
      () async {
        final session = sessionBuilder.build();
        await seedIfEmpty(session);
        await seedIfEmpty(session);
        expect(await RiskFeature.db.count(session), 22);
        expect(await ParcelRecord.db.count(session), 9);
        expect(await LandPaper.db.count(session), 27);
        expect(await EarthquakeEvent.db.count(session), 11);
      },
    );

    test(
      'when checking inside Hussain Sagar then returns water risk score 95 and overall 76',
      () async {
        await seedIfEmpty(sessionBuilder.build());
        final report = await endpoints.land.check(
          sessionBuilder,
          17.4239,
          78.4738,
        );
        expect(report.waterScore, 95);
        expect(report.overallScore, 76);
        expect(report.verdict, 'Avoid until verified');
        expect(report.flags, isNotEmpty);
        expect(report.flags.first.category, FeatureType.waterBody);
        expect(report.flags.first.source, 'Demo seed: approximate');
        expect(
          report.checklist.any((c) => c.contains('official lake boundary')),
          isTrue,
        );
      },
    );

    test(
      'when checking inside Hussain Sagar buffer zone then returns water score 75 and overall 60',
      () async {
        await seedIfEmpty(sessionBuilder.build());
        // ~0.015 deg latitude is ~1668 m (radius 1500 m, buffer 300 m)
        final report = await endpoints.land.check(
          sessionBuilder,
          17.4239 + 0.015,
          78.4738,
        );
        expect(report.waterScore, 75);
        expect(report.overallScore, 60);
        expect(report.verdict, 'High risk');
      },
    );

    test(
      'when checking outside pilot coverage then returns Low risk with coverage warning',
      () async {
        await seedIfEmpty(sessionBuilder.build());
        final report = await endpoints.land.check(
          sessionBuilder,
          28.6139,
          77.2090,
        );
        expect(report.overallScore, 0);
        expect(report.verdict, 'Low risk');
        expect(report.flags, isEmpty);
        expect(
          report.checklist.any((c) => c.contains('outside the pilot coverage')),
          isTrue,
        );
      },
    );

    test(
      'when checking invalid coordinates then throws ArgumentError',
      () async {
        await expectLater(
          endpoints.land.check(sessionBuilder, 95, 78),
          throwsA(isA<ArgumentError>()),
        );
        await expectLater(
          endpoints.land.check(sessionBuilder, 17, 190),
          throwsA(isA<ArgumentError>()),
        );
      },
    );

    test(
      'when calling getMapOverview then returns seeded Telangana layers',
      () async {
        await seedIfEmpty(sessionBuilder.build());
        final overview = await endpoints.land.getMapOverview(sessionBuilder);
        expect(overview.riskFeatures, hasLength(22));
        expect(overview.sampleParcels, hasLength(9));
        expect(overview.earthquakes, hasLength(11));
      },
    );

    test(
      'when checking a 4-point Jubilee Hills parcel then returns full history, papers, holder and quakes',
      () async {
        await seedIfEmpty(sessionBuilder.build());
        // Intentional zig-zag order to confirm corner ordering works.
        final report = await endpoints.land.checkParcel(sessionBuilder, [
          LatLngPoint(latitude: 17.4321, longitude: 78.4069),
          LatLngPoint(latitude: 17.4317, longitude: 78.4073),
          LatLngPoint(latitude: 17.4321, longitude: 78.4073),
          LatLngPoint(latitude: 17.4317, longitude: 78.4069),
        ]);
        expect(report.withinTelangana, isTrue);
        expect(report.exactRecordMatch, isTrue);
        expect(report.districtEstimate, 'Hyderabad');
        expect(report.areaSqM, greaterThan(1500));
        expect(report.perimeterM, greaterThan(150));
        expect(report.permittedFloors, greaterThan(0));
        expect(report.papers, hasLength(3));
        expect(report.historyEvents, isNotEmpty);
        expect(report.earthquakeCount, greaterThanOrEqualTo(1));
        expect(report.currentHolderName, contains('Illustrative'));
      },
    );

    test(
      'when checking a 4-point Bhadrachalam parcel then reports Seismic Zone III and M5.7 event',
      () async {
        await seedIfEmpty(sessionBuilder.build());
        final report = await endpoints.land.checkParcel(sessionBuilder, [
          LatLngPoint(latitude: 17.6690, longitude: 80.8934),
          LatLngPoint(latitude: 17.6690, longitude: 80.8938),
          LatLngPoint(latitude: 17.6686, longitude: 80.8938),
          LatLngPoint(latitude: 17.6686, longitude: 80.8934),
        ]);
        expect(report.withinTelangana, isTrue);
        expect(report.seismicZone, contains('Zone III'));
        expect(report.maxEarthquakeMagnitude, greaterThanOrEqualTo(5.7));
      },
    );

    test(
      'when checking a 4-point parcel inside Osman Sagar then flags water body and restricts floors to 0',
      () async {
        await seedIfEmpty(sessionBuilder.build());
        final report = await endpoints.land.checkParcel(sessionBuilder, [
          LatLngPoint(latitude: 17.3860, longitude: 78.2980),
          LatLngPoint(latitude: 17.3760, longitude: 78.3080),
          LatLngPoint(latitude: 17.3690, longitude: 78.2920),
          LatLngPoint(latitude: 17.3810, longitude: 78.2870),
        ]);
        expect(report.riskReport.waterScore, 95);
        expect(report.riskReport.overallScore, 76);
        expect(report.riskReport.verdict, 'Avoid until verified');
        expect(report.permittedFloors, 0);
        expect(
          report.riskReport.flags.any((f) => f.title.contains('Osman Sagar')),
          isTrue,
        );
      },
    );

    test(
      'when checking a 4-point parcel inside Hussain Sagar then restricts permitted floors to 0',
      () async {
        await seedIfEmpty(sessionBuilder.build());
        final report = await endpoints.land.checkParcel(sessionBuilder, [
          LatLngPoint(latitude: 17.4241, longitude: 78.4736),
          LatLngPoint(latitude: 17.4241, longitude: 78.4740),
          LatLngPoint(latitude: 17.4237, longitude: 78.4740),
          LatLngPoint(latitude: 17.4237, longitude: 78.4736),
        ]);
        expect(report.riskReport.waterScore, 95);
        expect(report.permittedFloors, 0);
      },
    );

    test(
      'when checking a parcel without 4 points then throws ArgumentError',
      () async {
        await expectLater(
          endpoints.land.checkParcel(sessionBuilder, [
            LatLngPoint(latitude: 17.4, longitude: 78.4),
            LatLngPoint(latitude: 17.41, longitude: 78.4),
            LatLngPoint(latitude: 17.41, longitude: 78.41),
          ]),
          throwsA(isA<ArgumentError>()),
        );
      },
    );

    test(
      'when checking a parcel outside Telangana then marks withinTelangana false',
      () async {
        await seedIfEmpty(sessionBuilder.build());
        final report = await endpoints.land.checkParcel(sessionBuilder, [
          LatLngPoint(latitude: 28.6140, longitude: 77.2088),
          LatLngPoint(latitude: 28.6140, longitude: 77.2092),
          LatLngPoint(latitude: 28.6138, longitude: 77.2092),
          LatLngPoint(latitude: 28.6138, longitude: 77.2088),
        ]);
        expect(report.withinTelangana, isFalse);
        expect(report.exactRecordMatch, isFalse);
      },
    );

    test(
      'when submitting a valid community report then trims note and saves row',
      () async {
        final session = sessionBuilder.build();
        await endpoints.land.submitReport(
          sessionBuilder,
          CommunityReport(
            type: FeatureType.flood,
            note: '  Road floods after heavy rain  ',
            latitude: 17.3850,
            longitude: 78.4867,
            createdAt: DateTime.now().toUtc(),
          ),
        );
        final rows = await CommunityReport.db.find(session);
        expect(rows, hasLength(1));
        expect(rows.first.note, 'Road floods after heavy rain');
        expect(rows.first.type, FeatureType.flood);
      },
    );

    test(
      'when submitting empty or oversized note or bad coordinates then throws ArgumentError',
      () async {
        final now = DateTime.now().toUtc();
        await expectLater(
          endpoints.land.submitReport(
            sessionBuilder,
            CommunityReport(
              type: FeatureType.flood,
              note: '   ',
              latitude: 17.3850,
              longitude: 78.4867,
              createdAt: now,
            ),
          ),
          throwsA(isA<ArgumentError>()),
        );
        await expectLater(
          endpoints.land.submitReport(
            sessionBuilder,
            CommunityReport(
              type: FeatureType.landfill,
              note: 'a' * 501,
              latitude: 17.3850,
              longitude: 78.4867,
              createdAt: now,
            ),
          ),
          throwsA(isA<ArgumentError>()),
        );
        await expectLater(
          endpoints.land.submitReport(
            sessionBuilder,
            CommunityReport(
              type: FeatureType.industrial,
              note: 'Old factory',
              latitude: -91,
              longitude: 78.4867,
              createdAt: now,
            ),
          ),
          throwsA(isA<ArgumentError>()),
        );
      },
    );
  });
}
