import 'package:flutter/material.dart';


//riverpod
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(
    ProviderScope(
      observers: [LoggerObserver()],
      child: const MaterialApp(home: RiverpodFlowDemo()),
    ),
  );
}

/// 觀察 provider 的讀取/變更（面試常加分）
class LoggerObserver extends ProviderObserver {
  @override
  void didAddProvider(ProviderBase provider, Object? value, ProviderContainer container) {
    debugPrint('[Observer] add: ${provider.name ?? provider.runtimeType} = $value');
  }

  @override
  void didUpdateProvider(ProviderBase provider, Object? previousValue, Object? newValue,
      ProviderContainer container) {
    debugPrint('[Observer] update: ${provider.name ?? provider.runtimeType} '
        '$previousValue → $newValue');
  }

  @override
  void didDisposeProvider(ProviderBase provider, ProviderContainer container) {
    debugPrint('[Observer] dispose: ${provider.name ?? provider.runtimeType}');
  }
}

/// 狀態：計數
class CounterNotifier extends StateNotifier<int> {
  CounterNotifier() : super(0);

  void inc() => state++;
  void dec() => state--;
  Future<void> incAsync() async {
    await Future.delayed(const Duration(milliseconds: 500));
    state++;
  }
}

/// Provider 定義
final counterProvider =
StateNotifierProvider<CounterNotifier, int>(name: 'counterProvider', (ref) {
  return CounterNotifier();
});

final doubledProvider = Provider<int>(name: 'doubledProvider', (ref) {
  final count = ref.watch(counterProvider);
  return count * 2;
});

class RiverpodFlowDemo extends ConsumerWidget {
  const RiverpodFlowDemo({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(counterProvider);      // 讀取狀態（watch：變動會重建）
    final doubled = ref.watch(doubledProvider);    // 衍生狀態

    return Scaffold(
      appBar: AppBar(title: const Text('Riverpod Flow Demo')),
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('count = $count'),
          Text('doubled = $doubled'),
          const SizedBox(height: 16),
          Wrap(spacing: 12, children: [
            ElevatedButton(
              onPressed: () => ref.read(counterProvider.notifier).inc(),
              child: const Text('inc()'),
            ),
            ElevatedButton(
              onPressed: () => ref.read(counterProvider.notifier).dec(),
              child: const Text('dec()'),
            ),
            ElevatedButton(
              onPressed: () => ref.read(counterProvider.notifier).incAsync(),
              child: const Text('incAsync()'),
            ),
          ]),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              // read：一次性讀取，不會重建；可用於事件/導航/side-effect
              final current = ref.read(counterProvider);
              debugPrint('[UI] read counter = $current（不觸發重建）');
            },
            child: const Text('read() 範例（只讀不重建）'),
          ),
        ]),
      ),
    );
  }
}


// UI生命週期
// void main() => runApp(const MaterialApp(home: WidgetLifecyclePage()));
//
// class WidgetLifecyclePage extends StatefulWidget {
//   const WidgetLifecyclePage({super.key});
//
//   @override
//   State<WidgetLifecyclePage> createState() => _WidgetLifecyclePageState();
// }
//
// class _WidgetLifecyclePageState extends State<WidgetLifecyclePage> {
//   bool _useNewKey = false;
//   int _parentCounter = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Widget Lifecycle Demo')),
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text('父層計數：$_parentCounter'),
//           const SizedBox(height: 8),
//           Row(mainAxisAlignment: MainAxisAlignment.center, children: [
//             ElevatedButton(
//               onPressed: () => setState(() => _parentCounter++),
//               child: const Text('父層 setState()'),
//             ),
//             const SizedBox(width: 12),
//             ElevatedButton(
//               onPressed: () => setState(() => _useNewKey = !_useNewKey),
//               child: const Text('切換 Key（觸發 dispose → 新建）'),
//             ),
//           ]),
//           const Divider(height: 32),
//           // 切換 key：同型別 Widget 但 key 不同 → 舊 child 會走 deactivate/dispose，新 child 重新 initState
//           ChildLifecycleWidget(key: _useNewKey ? UniqueKey() : const ValueKey('same')),
//         ],
//       ),
//     );
//   }
// }
//
// class ChildLifecycleWidget extends StatefulWidget {
//   const ChildLifecycleWidget({super.key});
//
//   @override
//   State<ChildLifecycleWidget> createState() => _ChildLifecycleWidgetState();
// }
//
// class _ChildLifecycleWidgetState extends State<ChildLifecycleWidget> {
//   int _counter = 0;
//
//   @override
//   void initState() {
//     super.initState();
//     debugPrint('[Child] initState');
//   }
//
//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     debugPrint('[Child] didChangeDependencies（依賴的 InheritedWidget 變更時也會觸發）');
//   }
//
//   @override
//   void didUpdateWidget(covariant ChildLifecycleWidget oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     debugPrint('[Child] didUpdateWidget（父層重建且 key 未變時觸發）');
//   }
//
//   @override
//   void deactivate() {
//     debugPrint('[Child] deactivate（暫時從樹上移除，可能會再插回）');
//     super.deactivate();
//   }
//
//   @override
//   void dispose() {
//     debugPrint('[Child] dispose（永久移除，釋放 controller/stream 等資源）');
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     debugPrint('[Child] build');
//     return Column(
//       children: [
//         Text('子層計數：$_counter'),
//         const SizedBox(height: 8),
//         ElevatedButton(
//           onPressed: () => setState(() => _counter++),
//           child: const Text('子層 setState()（只重繪自己）'),
//         ),
//       ],
//     );
//   }
// }

// app生命週期
// void main() => runApp(const MaterialApp(home: AppLifecycleDemo()));
//
// class AppLifecycleDemo extends StatefulWidget {
//   const AppLifecycleDemo({super.key});
//
//   @override
//   State<AppLifecycleDemo> createState() => _AppLifecycleDemoState();
// }
//
// class _AppLifecycleDemoState extends State<AppLifecycleDemo>
//     with WidgetsBindingObserver {
//   AppLifecycleState? _lastState;
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addObserver(this);
//     debugPrint('[App] initState');
//   }
//
//   @override
//   void didChangeAppLifecycleState(AppLifecycleState state) {
//     _lastState = state;
//     debugPrint('[App] didChangeAppLifecycleState => $state');
//
//     // 常見情境：背景暫停、回前景恢復
//     if (state == AppLifecycleState.paused) {
//       debugPrint('[App] → 背景：可在此暫停計時器 / 儲存狀態 / 停止動畫');
//     } else if (state == AppLifecycleState.resumed) {
//       debugPrint('[App] → 前景：可在此恢復計時器 / 刷新資料');
//     } else if (state == AppLifecycleState.inactive) {
//       debugPrint('[App] → 非活動：例如系統對話框或來電介入');
//     } else if (state == AppLifecycleState.detached) {
//       debugPrint('[App] → 分離：Engine 存在但與視圖分離（多見於 Android 關閉進程前）');
//     }
//     setState(() {});
//   }
//
//   @override
//   void dispose() {
//     WidgetsBinding.instance.removeObserver(this);
//     debugPrint('[App] dispose');
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('App Lifecycle Demo')),
//       body: Center(
//         child: Column(mainAxisSize: MainAxisSize.min, children: [
//           const Text('請把 App 切到背景 / 回前景，觀察 Console 日誌'),
//           const SizedBox(height: 16),
//           Text('最近一次狀態：${_lastState ?? '（尚無）'}'),
//           const SizedBox(height: 24),
//           ElevatedButton(
//             onPressed: () => debugPrint('[App] 手動點擊事件'),
//             child: const Text('點我，觀察日誌'),
//           ),
//         ]),
//       ),
//     );
//   }
// }

// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         // This is the theme of your application.
//         //
//         // TRY THIS: Try running your application with "flutter run". You'll see
//         // the application has a purple toolbar. Then, without quitting the app,
//         // try changing the seedColor in the colorScheme below to Colors.green
//         // and then invoke "hot reload" (save your changes or press the "hot
//         // reload" button in a Flutter-supported IDE, or press "r" if you used
//         // the command line to start the app).
//         //
//         // Notice that the counter didn't reset back to zero; the application
//         // state is not lost during the reload. To reset the state, use hot
//         // restart instead.
//         //
//         // This works for code too, not just values: Most code changes can be
//         // tested with just a hot reload.
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const MyHomePage(title: 'Flutter Demo Home Page'),
//     );
//   }
// }
//
// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});
//
//   // This widget is the home page of your application. It is stateful, meaning
//   // that it has a State object (defined below) that contains fields that affect
//   // how it looks.
//
//   // This class is the configuration for the state. It holds the values (in this
//   // case the title) provided by the parent (in this case the App widget) and
//   // used by the build method of the State. Fields in a Widget subclass are
//   // always marked "final".
//
//   final String title;
//
//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }
//
// class _MyHomePageState extends State<MyHomePage> {
//   int _counter = 0;
//
//   void _incrementCounter() {
//     setState(() {
//       // This call to setState tells the Flutter framework that something has
//       // changed in this State, which causes it to rerun the build method below
//       // so that the display can reflect the updated values. If we changed
//       // _counter without calling setState(), then the build method would not be
//       // called again, and so nothing would appear to happen.
//       _counter++;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // This method is rerun every time setState is called, for instance as done
//     // by the _incrementCounter method above.
//     //
//     // The Flutter framework has been optimized to make rerunning build methods
//     // fast, so that you can just rebuild anything that needs updating rather
//     // than having to individually change instances of widgets.
//     return Scaffold(
//       appBar: AppBar(
//         // TRY THIS: Try changing the color here to a specific color (to
//         // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
//         // change color while the other colors stay the same.
//         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//         // Here we take the value from the MyHomePage object that was created by
//         // the App.build method, and use it to set our appbar title.
//         title: Text(widget.title),
//       ),
//       body: Center(
//         // Center is a layout widget. It takes a single child and positions it
//         // in the middle of the parent.
//         child: Column(
//           // Column is also a layout widget. It takes a list of children and
//           // arranges them vertically. By default, it sizes itself to fit its
//           // children horizontally, and tries to be as tall as its parent.
//           //
//           // Column has various properties to control how it sizes itself and
//           // how it positions its children. Here we use mainAxisAlignment to
//           // center the children vertically; the main axis here is the vertical
//           // axis because Columns are vertical (the cross axis would be
//           // horizontal).
//           //
//           // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
//           // action in the IDE, or press "p" in the console), to see the
//           // wireframe for each widget.
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             const Text(
//               'You have pushed the button this many times:',
//             ),
//             Text(
//               '$_counter',
//               style: Theme.of(context).textTheme.headlineMedium,
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _incrementCounter,
//         tooltip: 'Increment',
//         child: const Icon(Icons.add),
//       ), // This trailing comma makes auto-formatting nicer for build methods.
//     );
//   }
// }
