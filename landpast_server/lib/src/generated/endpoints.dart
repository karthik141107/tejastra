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
import 'package:landpast_server/src/generated/community_report.dart'
    as _idt9280t;
import 'package:landpast_server/src/generated/lat_lng_point.dart' as _irgkjd20;
import 'package:serverpod/serverpod.dart' as _is;
import '../endpoints/land_endpoint.dart' as _ibhn9w86;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'land': _ibhn9w86.LandEndpoint()
        ..initialize(
          server,
          'land',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['land'] = _is.EndpointConnector(
      name: 'land',
      endpoint: endpoints['land']!,
      methodConnectors: {
        'check': _is.MethodConnector(
          name: 'check',
          params: {
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['land'] as _ibhn9w86.LandEndpoint).check(
                session,
                params['latitude'],
                params['longitude'],
              ),
        ),
        'getMapOverview': _is.MethodConnector(
          name: 'getMapOverview',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['land'] as _ibhn9w86.LandEndpoint)
                  .getMapOverview(session),
        ),
        'checkParcel': _is.MethodConnector(
          name: 'checkParcel',
          params: {
            'points': _is.ParameterDescription(
              name: 'points',
              type: _is.getType<List<_irgkjd20.LatLngPoint>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['land'] as _ibhn9w86.LandEndpoint).checkParcel(
                    session,
                    params['points'],
                  ),
        ),
        'submitReport': _is.MethodConnector(
          name: 'submitReport',
          params: {
            'report': _is.ParameterDescription(
              name: 'report',
              type: _is.getType<_idt9280t.CommunityReport>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['land'] as _ibhn9w86.LandEndpoint).submitReport(
                    session,
                    params['report'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
