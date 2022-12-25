import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../components/responsesSOAP/login_result.dart';

class IntroScreen extends StatefulWidget {
  final LoginResult loginResponse;
  const IntroScreen(this.loginResponse, {Key? key}) : super(key: key);
  @override
  _IntroScreen createState() => _IntroScreen();
}

class _IntroScreen extends State<IntroScreen> {
  final int _numPages = 4;
  final PageController _pageController = PageController(initialPage: 0);
  int _currentPage = 0;

  List<Widget> _buildPageIndicator() {
    List<Widget> list = [];
    for (int i = 0; i < _numPages; i++) {
      list.add(i == _currentPage ? _indicator(true) : _indicator(false));
    }
    return list;
  }

  Widget _indicator(bool isActive) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 150),
      margin: EdgeInsets.symmetric(horizontal: 5.0),
      height: 5.5.w,
      width: isActive ? 5.5.w : 5.5.w,
      decoration: BoxDecoration(
        color: isActive ? Color(0xff16ae75) : Color(0xFF8f9bb3),
        borderRadius: BorderRadius.all(Radius.circular(50)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          "assets/images/bg_base.png",
          fit: BoxFit.cover,
          width: double.maxFinite,
          height: double.infinity,
        ),
        Opacity(
          opacity: 1.0,
          child: Image.asset(
            'assets/images/bg_polygonal.png',
            fit: BoxFit.cover,
            width: double.maxFinite,
            height: double.infinity,
          ),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          body: AnnotatedRegion<SystemUiOverlayStyle>(
            value: SystemUiOverlayStyle.light,
            child: Container(
              child: Padding(
                padding: EdgeInsets.only(top: 21.0.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Container(
                      height: 55.0.h,
                      child: PageView(
                        physics: ClampingScrollPhysics(),
                        controller: _pageController,
                        onPageChanged: (int page) {
                          setState(() {
                            _currentPage = page;
                          });
                        },
                        children: <Widget>[
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Container(
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                      image: AssetImage(
                                          "assets/images/remesas.png"),
                                      fit: BoxFit.fitHeight),
                                ),
                                margin: EdgeInsets.only(bottom: 10.0.h),
                                height: 30.0.h,
                              ),
                              Padding(
                                padding:
                                    EdgeInsets.symmetric(horizontal: 15.0.w),
                                child: Text(
                                  'Realiza el envío de facturas de forma segura.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16.0.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Container(
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                      image: AssetImage(
                                          "assets/images/tarjeta.png"),
                                      fit: BoxFit.fitHeight),
                                ),
                                margin: EdgeInsets.only(bottom: 10.0.h),
                                height: 30.0.h,
                              ),
                              Padding(
                                padding:
                                    EdgeInsets.symmetric(horizontal: 15.0.w),
                                child: Text(
                                  'Administra tus facturas.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16.0.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Container(
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                      image: AssetImage(
                                          "assets/images/transacciones.png"),
                                      fit: BoxFit.fitHeight),
                                ),
                                margin: EdgeInsets.only(bottom: 10.0.h),
                                height: 30.0.h,
                              ),
                              Padding(
                                padding:
                                    EdgeInsets.symmetric(horizontal: 10.0.w),
                                child: Text(
                                  'Nuestra tecnología permite que tus transacciones sean seguras.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16.0.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Container(
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                      image:
                                          AssetImage("assets/images/money.png"),
                                      fit: BoxFit.fitHeight),
                                ),
                                margin: EdgeInsets.only(bottom: 10.0.h),
                                height: 30.0.h,
                              ),
                              Padding(
                                padding:
                                    EdgeInsets.symmetric(horizontal: 10.0.w),
                                child: Text(
                                  'Proteccion de datos.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16.0.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: _buildPageIndicator(),
                    ),
                    _currentPage != _numPages - 1
                        ? Directionality(
                            textDirection: TextDirection.rtl,
                            child: Padding(
                              padding: EdgeInsets.only(
                                  left: 8.0.w, right: 8.0.w, top: 10.0.h),
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.of(context).pushNamed("/home",
                                      arguments: widget.loginResponse);
                                },
                                style: ElevatedButton.styleFrom(
                                  elevation: 5.0,
                                  primary: Color(0xff16ae75),
                                  shadowColor: Color(0xff37d290),
                                ),
                                child: Stack(
                                  alignment: Alignment.centerLeft,
                                  children: <Widget>[
                                    Padding(
                                      padding: EdgeInsets.all(3.0.w),
                                      child: Text(
                                        'SALTAR',
                                        style: TextStyle(
                                            fontSize: 10.0.sp,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: <Widget>[
                                        Icon(
                                          Icons.navigate_next,
                                          size: 6.0.w,
                                          textDirection: TextDirection.ltr,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          )
                        : Directionality(
                            textDirection: TextDirection.rtl,
                            child: Padding(
                              padding: EdgeInsets.only(
                                  left: 8.0.w, right: 8.0.w, top: 10.0.h),
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.of(context).pushNamed("/home",
                                      arguments: widget.loginResponse);
                                },
                                style: ElevatedButton.styleFrom(
                                  elevation: 5.0,
                                  primary: Color(0xff16ae75),
                                  shadowColor: Color(0xff37d290),
                                  onPrimary: Colors.white,
                                  onSurface: Color(0xff37d290),
                                ),
                                child: Stack(
                                  alignment: Alignment.centerLeft,
                                  children: <Widget>[
                                    Padding(
                                      padding: EdgeInsets.all(3.0.w),
                                      child: Text(
                                        'ENTRAR',
                                        style: TextStyle(
                                            fontSize: 10.0.sp,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: <Widget>[
                                        Icon(
                                          Icons.navigate_next,
                                          textDirection: TextDirection.ltr,
                                          size: 6.0.w,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
