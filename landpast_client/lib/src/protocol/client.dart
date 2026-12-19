/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:landpast_client/src/protocol/community_report.dart'
    as _iaf0mebh;
import 'package:landpast_client/src/protocol/greetings/greeting.dart'
    as _ikj8oo97;
import 'package:landpast_client/src/protocol/land_report.dart' as _if7ghthe;
import 'package:landpast_client/src/protocol/lat_lng_point.dart' as _ijch4aam;
import 'package:landpast_client/src/protocol/map_overview.dart' as _ij1e09dd;
import 'package:landpast_client/src/protocol/parcel_report.dart' as _isz82pqy;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// {@category Endpoint}
class EndpointLand extends _isc.EndpointRef {
  EndpointLand(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'land';

  /// Returns a land history and risk report for a single coordinate.
  _ida.Future<_if7ghthe.LandReport> check(
    double latitude,
    double longitude,
  ) => caller.callServerEndpoint<_if7ghthe.LandReport>(
    'land',
    'check',
    {
      'latitude': latitude,
      'longitude': longitude,
    },
  );

  /// Returns loaded Telangana screening overlays for the state map.
  _ida.Future<_ij1e09dd.MapOverview> getMapOverview() =>
      caller.callServerEndpoint<_ij1e09dd.MapOverview>(
        'land',
        'getMapOverview',
        {},
      );

  /// Analyzes a land parcel selected by exactly 4 corner coordinates.
  _ida.Future<_isz82pqy.ParcelReport> checkParcel(
    List<_ijch4aam.LatLngPoint> points,
  ) => caller.callServerEndpoint<_isz82pqy.ParcelReport>(
    'land',
    'checkParcel',
    {'points': points},
  );

  /// Lets residents add "this area floods" style reports.
  _ida.Future<void> submitReport(_iaf0mebh.CommunityReport report) =>
      caller.callServerEndpoint<void>(
        'land',
        'submitReport',
        {'report': report},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_ikj8oo97.Greeting> hello(String name) =>
      caller.callServerEndpoint<_ikj8oo97.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointLand land = EndpointLand(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'land': land,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
