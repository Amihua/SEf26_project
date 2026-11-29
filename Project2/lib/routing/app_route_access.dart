/// Public path for the deterministic WolfGuard rehearsal.
const wolfGuardRehearsalPath = '/wolfguard-rehearsal';

const _loginPath = '/login';
const _signupPath = '/signup';
const _signedInHomePath = '/scan';

/// Returns the redirect required by the application's authentication policy.
///
/// The rehearsal is deliberately public because it uses only synthetic,
/// isolated data. All shopping, benefit, and receipt routes remain protected.
String? appRouteRedirect({
  required bool isAuthenticated,
  required String path,
}) {
  final isAuthRoute = path == _loginPath || path == _signupPath;
  final isPublicRehearsal = path == wolfGuardRehearsalPath;

  if (!isAuthenticated) {
    return isAuthRoute || isPublicRehearsal ? null : _loginPath;
  }

  return isAuthRoute ? _signedInHomePath : null;
}
