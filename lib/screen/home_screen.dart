import 'package:flutter/material.dart';
/*
* MaterialApp 위젯은 플러터 앱의 최상위 위젯.
* 앱이 처음 실행 됐을 때 보여줄 화면을 home 매개변수에 입력할 수 있음.
* main.dart에서 HomeScreen()을 불러와서 앱 화면으로 설정할 예정
* */
import 'package:webview_flutter/webview_flutter.dart';

class  HomeScreen extends StatelessWidget { //main.dart에서 HomeScreen()을 불러와서 렌더링(?)
  // WebViewController 선언
  WebViewController webViewController = WebViewController()
  //WebViewController의 loadRequest() 함수를 실행
  ..loadRequest(Uri.parse('https://blog.codefactory.ai'))
  //Javascript가 제한 없이 실행될 수 있도록 허용.
  ..setJavaScriptMode(JavaScriptMode.unrestricted);

  //const 생성자
  //const HomeScreen({Key? key}) : super(key: key); 원래 이거였는데, 위에 WebViewController 세 문장 쓰면서 밑에 코드로 바뀜.
   HomeScreen({Key? key}) : super(key: key);
  /*
  * 생성자 앞에 const 키워드 추가 시 const instance 생성할 수 있음
  * 한 번 생성된 const instance widget은 재활용되어 하드웨어 리소스를 적게 사용할 수 있음
  * */
  //WebViewController 선언


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //앱 바 위젯 추가
      appBar: AppBar(
        //배경색 지정
        backgroundColor: Colors.blue,
        //앱 타이틀 지정
        title: Text('서현이 공부중'),
        //가운데 정렬
        centerTitle: true,
      ),
      body: WebViewWidget( //웹뷰를 화면에 렌더링해주는 역할
        controller: webViewController, //WebViewWidget을 제어하는 controller의 파라미터를 입력받음
      ),
    );
  }
}
