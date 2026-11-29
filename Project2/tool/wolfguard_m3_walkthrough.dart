// Repeatable M3 catalog walkthrough. All basket, balance, and catalog records
// are synthetic and remain inside fake Firestore.
//
// Run with:
// flutter run -d web-server -t tool/wolfguard_m3_walkthrough.dart --web-port 8084
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wolfbite/features/wolfguard/catalog/apl_candidate_provider.dart';
import 'package:wolfbite/features/wolfguard/presentation/wolfguard_basket_screen.dart';
import 'package:wolfbite/state/app_state.dart';

const _milkCategory = 'MILK - WHOLE';

/// Application state isolated from Firebase and prepared for a visible M3 flow.
class M3WalkthroughState extends AppState {
  M3WalkthroughState(this.fakeDb) : super(db: fakeDb);

  final FakeFirebaseFirestore fakeDb;

  @override
  Future<bool> commitWolfGuardRepair({
    required List<Map<String, dynamic>> basket,
    required Map<String, Map<String, dynamic>> balances,
  }) async {
    this.basket
      ..clear()
      ..addAll(basket);
    this.balances = balances;
    notifyListeners();
    return true;
  }
}

Future<M3WalkthroughState> _prepareState() async {
  final db = FakeFirebaseFirestore();
  final apl = db.collection('apl');
  await apl.doc('000111').set({
    'name': 'Delisted whole milk',
    'category': _milkCategory,
    'categoryCode': '51',
    'unitOfMeasure': 'GAL',
    'eligible': false,
  });
  await apl.doc('000222').set({
    'name': 'Listed whole milk',
    'category': 'MILK-WHOLE',
    'categoryCode': '51',
    'unitOfMeasure': 'GAL',
    'eligible': true,
  });

  final state = M3WalkthroughState(db);
  state.balances[_milkCategory] = {'allowed': 2, 'used': 1};
  state.basket.add({
    'upc': '000111',
    'name': 'Delisted whole milk',
    'category': _milkCategory,
    'qty': 1,
  });
  return state;
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const M3WalkthroughBootstrap());
}

class M3WalkthroughBootstrap extends StatefulWidget {
  const M3WalkthroughBootstrap({super.key});

  @override
  State<M3WalkthroughBootstrap> createState() => _M3WalkthroughBootstrapState();
}

class _M3WalkthroughBootstrapState extends State<M3WalkthroughBootstrap> {
  late final Future<M3WalkthroughState> _state = _prepareState();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WolfGuard M3 walkthrough — synthetic catalog',
      home: FutureBuilder<M3WalkthroughState>(
        future: _state,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Scaffold(
              body: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    'Synthetic catalog setup failed: ${snapshot.error}',
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            );
          }
          if (!snapshot.hasData) {
            return const Scaffold(
              body: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 16),
                    Text('Preparing synthetic M3 catalog…'),
                  ],
                ),
              ),
            );
          }
          return M3WalkthroughApp(state: snapshot.requireData);
        },
      ),
    );
  }
}

class M3WalkthroughApp extends StatelessWidget {
  const M3WalkthroughApp({super.key, required this.state});

  final M3WalkthroughState state;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AppState>.value(
      value: state,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'WolfGuard M3 walkthrough — synthetic catalog',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFD1001C),
            primary: const Color(0xFFD1001C),
          ),
        ),
        builder: (context, child) => Banner(
          message: 'SYNTHETIC CATALOG',
          location: BannerLocation.topEnd,
          color: const Color(0xFF7A5200),
          child: child ?? const SizedBox.shrink(),
        ),
        home: WolfGuardBasketScreen(
          candidateProvider: AplCandidateProvider(state.productCatalog),
        ),
      ),
    );
  }
}
