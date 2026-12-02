import 'dart:html' as html;
import 'package:flutter/material.dart';

NavigatorObserver browserBackObserver(GlobalKey<NavigatorState> key) => _BrowserBack(key);

class _BrowserBack extends NavigatorObserver {
  final GlobalKey<NavigatorState> key;
  bool armed = false;
  _BrowserBack(this.key) {
    html.window.addEventListener('popstate', _back, true);
  }
  void _arm() {
    if (armed) return;
    html.window.history.pushState({'riyadBack': true}, '', html.window.location.href);
    armed = true;
  }
  void _back(html.Event event) {
    if (!armed) return;
    event.stopImmediatePropagation();
    armed = false;
    final nav = key.currentState;
    if (nav == null || !nav.canPop()) {
      html.window.history.back();
      return;
    }
    nav.maybePop().then((_) {
      if (nav.canPop()) _arm();
    });
  }
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (previousRoute != null) _arm();
  }
}
