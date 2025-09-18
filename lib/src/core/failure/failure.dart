import 'dart:io';

import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'failure.freezed.dart';

@freezed
class Failure with _$Failure {
  const factory Failure.requestCancelled() = RequestCancelled;

  const factory Failure.unauthorisedRequest() = UnauthorisedRequest;

  const factory Failure.badRequest() = BadRequest;

  const factory Failure.badCertificate() = BadCertificate;

  const factory Failure.unknown() = Unknown;

  const factory Failure.notFound(String reason) = NotFound;

  const factory Failure.methodNotAllowed() = MethodNotAllowed;

  const factory Failure.notAcceptable() = NotAcceptable;

  const factory Failure.requestTimeout() = RequestTimeout;

  const factory Failure.sendTimeout() = SendTimeout;

  const factory Failure.connectTimeout() = ConnectTimeout;

  const factory Failure.conflict() = Conflict;

  const factory Failure.internalServerError() = InternalServerError;

  const factory Failure.notImplemented() = NotImplemented;

  const factory Failure.serviceUnavailable() = ServiceUnavailable;

  const factory Failure.noInternetConnection() = NoInternetConnection;

  const factory Failure.formatException() = FormatException;

  const factory Failure.unableToProcess() = UnableToProcess;

  const factory Failure.defaultError(String error) = DefaultError;

  const factory Failure.unexpectedError() = UnexpectedError;

  //defining custom error for invalid credentials
  const factory Failure.invalidCredentials() = InvalidCredentials;

  const factory Failure.accountLocked() = AccountLocked;

  const factory Failure.authenticationFailureFromSerer() =
      AuthenticationFailureFromSerer;

  const factory Failure.invalidPort(String port) = InvalidPort;

  static Failure getDioException(error) {
    if (error is Exception) {
      try {
        Failure networkExceptions;
        if (error is DioException) {
          switch (error.type) {
            case DioExceptionType.cancel:
              networkExceptions = const Failure.requestCancelled();
              break;
            case DioExceptionType.connectionTimeout:
              networkExceptions = const Failure.requestTimeout();
              break;
            case DioExceptionType.connectionError:
              networkExceptions = const Failure.noInternetConnection();
              break;
            case DioExceptionType.receiveTimeout:
              networkExceptions = const Failure.sendTimeout();
              break;
            case DioExceptionType.badCertificate:
              networkExceptions = const Failure.badCertificate();

            case DioExceptionType.unknown:
              networkExceptions = const Failure.unknown();

            case DioExceptionType.badResponse:
              switch (error.response!.statusCode) {
                case 400:
                  networkExceptions = const Failure.unauthorisedRequest();
                  break;
                case 401:
                  networkExceptions = const Failure.unauthorisedRequest();
                  break;
                case 403:
                  networkExceptions = const Failure.unauthorisedRequest();
                  break;
                case 404:
                  networkExceptions = const Failure.notFound('Not found');
                  break;
                case 409:
                  networkExceptions = const Failure.conflict();
                  break;
                case 408:
                  networkExceptions = const Failure.requestTimeout();
                  break;
                case 500:
                  networkExceptions = const Failure.internalServerError();
                  break;
                case 503:
                  networkExceptions = const Failure.serviceUnavailable();
                  break;
                default:
                  var responseCode = error.response!.statusCode;
                  networkExceptions = Failure.defaultError(
                    'Received invalid status code: $responseCode',
                  );
              }
              break;
            case DioExceptionType.sendTimeout:
              networkExceptions = const Failure.sendTimeout();
              break;
          }
        } else if (error is SocketException) {
          networkExceptions = const Failure
              .connectTimeout(); //socket exception when invalid url
        } else {
          networkExceptions = const Failure.unexpectedError();
        }
        return networkExceptions;
      } on FormatException catch (_) {
        // Helper.printError(e.toString());
        return const Failure.formatException();
      } catch (_) {
        return const Failure.unexpectedError();
      }
    } else if (error is ArgumentError) {
      return Failure.invalidPort(error.message);
    } else {
      if (error.toString().contains('is not a subtype of')) {
        return const Failure.unableToProcess();
      } else {
        return const Failure.unexpectedError();
      }
    }
  }

  static Failure getDioBadResponseException(Response<dynamic> response) {
    return Failure.getDioException(DioException.badResponse(
        statusCode: response.statusCode ?? 400,
        requestOptions: response.requestOptions,
        response: response));
  }

  static String getErrorMessage(Failure networkExceptions) {
    var errorMessage = '';

    networkExceptions.when(
      authenticationFailureFromSerer: () {
        errorMessage = 'Authentication Failure';
      },
      invalidCredentials: () {
        errorMessage = 'Invalid Credentials';
      },
      badCertificate: () {
        errorMessage = 'Bad Certificate';
      },
      unknown: () {
        errorMessage = 'Unknown Error Occurred';
      },
      notImplemented: () {
        errorMessage = 'Not Implemented';
      },
      requestCancelled: () {
        errorMessage = 'Request Cancelled';
      },
      internalServerError: () {
        errorMessage = 'Internal Server Error';
      },
      notFound: (String reason) {
        errorMessage = reason;
      },
      serviceUnavailable: () {
        errorMessage = 'Service unavailable';
      },
      methodNotAllowed: () {
        errorMessage = 'Method Allowed';
      },
      badRequest: () {
        errorMessage = 'Bad request';
      },
      unauthorisedRequest: () {
        errorMessage = 'Unauthorised request';
      },
      unexpectedError: () {
        errorMessage = 'Unexpected error occurred';
      },
      requestTimeout: () {
        errorMessage = 'Connection request timeout';
      },
      noInternetConnection: () {
        errorMessage = 'No internet connection';
      },
      conflict: () {
        errorMessage = 'Error due to a conflict';
      },
      sendTimeout: () {
        errorMessage = 'Send timeout in connection with API server';
      },
      unableToProcess: () {
        errorMessage = 'Unable to process the data';
      },
      defaultError: (String error) {
        errorMessage = error;
      },
      formatException: () {
        errorMessage = 'Unexpected error occurred';
      },
      notAcceptable: () {
        errorMessage = 'Not acceptable';
      },
      accountLocked: () {
        errorMessage = 'Account locked';
      },
      connectTimeout: () {
        errorMessage = 'Unable to establish a connection';
      },
      invalidPort: (String port) {
        errorMessage = port;
      },
    );
    return errorMessage;
  }
}
