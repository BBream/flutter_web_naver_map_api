import 'dart:ui_web' as ui;
import 'package:web/web.dart' hide Text;
import 'package:flutter/material.dart';
import 'dart:js_interop';


// function in asset/map.html script
extension type NaverMapJSObject(JSObject _) implements JSObject {
  external void setMapOptions(String key, JSAny value);
}

class NaverMap extends StatefulWidget {
  const NaverMap({super.key});
  
  @override
  State<NaverMap> createState() => _NaverMapState();
}

class _NaverMapState extends State<NaverMap> {
  late HTMLIFrameElement iframeElement;
  late NaverMapJSObject naverMapJSObject;
  bool isMapReady = false;

  @override
  void initState() {
    super.initState();
    
    ui.platformViewRegistry.registerViewFactory(
      'naver-map',
      (int viewId) {
        iframeElement = HTMLIFrameElement()
          ..id = 'naver-map-iframe'
          ..style.width = '100%'
          ..style.height = '100%'
          ..src = 'assets/map.html'
          ..style.border = 'none';
        
        iframeElement.onLoad.listen((_) {
          isMapReady = true;
          final window = iframeElement.contentWindow;
          if (window != null) {
            naverMapJSObject = NaverMapJSObject(window);
            naverMapJSObject.setMapOptions('zoom', 16.toJS);
          }
        });
        
        return iframeElement;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return const HtmlElementView(viewType: 'naver-map');
  }
}