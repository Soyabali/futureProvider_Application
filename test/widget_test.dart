import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:future_provider/model.dart';
import 'package:future_provider/myhome.dart';
import 'package:future_provider/repo.dart';

class LoadingRepo extends Repo {
  @override
  Future<List<Model>> fetchTodos() => Completer<List<Model>>().future;
}

class SuccessRepo extends Repo {
  @override
  Future<List<Model>> fetchTodos() async {
    return [
      Model(id: 1, title: 'Learn FutureProvider', completed: false),
      Model(id: 2, title: 'Render data in ListView', completed: true),
    ];
  }
}

void main() {
  testWidgets('shows app title and loading state', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [repoProvider.overrideWithValue(LoadingRepo())],
        child: MaterialApp(home: MyHome()),
      ),
    );

    expect(find.text('FutureProvider Demo'), findsOneWidget);
    expect(find.text('Loading data...'), findsOneWidget);
  });

  testWidgets('renders todo data in list view', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [repoProvider.overrideWithValue(SuccessRepo())],
        child: const MaterialApp(home: MyHome()),
      ),
    );

    await tester.pump();

    expect(find.text('Learn FutureProvider'), findsOneWidget);
    expect(find.text('Render data in ListView'), findsOneWidget);
    expect(find.text('Pending task'), findsOneWidget);
    expect(find.text('Completed task'), findsOneWidget);
  });
}
