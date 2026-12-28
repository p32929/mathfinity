import 'dart:js_interop';

// The tones are made in web/index.html.
@JS('mathfinitySound')
external void playSound(String name);
