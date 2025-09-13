# wkhtmltopdf

genpack用wkhtmltopdfサンプルアーティファクト

## 経緯

[wkhtmltopdf](https://wkhtmltopdf.org/)はHTMLをPDFに変換するツールだが [QtWebKit](https://wiki.qt.io/Qt_WebKit)に依存している。QtWebKitは[QtWebEngine](https://wiki.qt.io/QtWebEngine)に置き換えられ開発が終了しているため、wkhtmltopdfともども現行Linuxディストリビューションのパッケージリポジトリからは削除されている。

本genpackアーティファクトは、過去の環境を再現するためにやむなく wkhtmltopdf の動作環境をビルドするためのサンプルである。

## 情報元

[zugaina overlay](https://gpo.zugaina.org/)にある下記ebuildを利用した。

### [media-gfx/wkhtmltopdf](https://gpo.zugaina.org/media-gfx/wkhtmltopdf)

これはそのまま利用可能

### [dev-qt/qtwebkit](https://gpo.zugaina.org/dev-qt/qtwebkit)

これについては、現行環境でビルドするために下記パッチを追加した。

- [前提としているC++バージョン(11)が現行版ICUのそれ(C++14)と乖離したことに対応するパッチ](https://cgit.adelielinux.org/packages/commit/user/qt5-qtwebkit?id=f19ad2b2a9518b1aa8d22267ec80f6388da7f2d5)
- [gcc14(libstdc++)の厳格化に対応するパッチ](https://cgit.adelielinux.org/packages/commit/user/qt5-qtwebkit?id=f19ad2b2a9518b1aa8d22267ec80f6388da7f2d5)
- [Ruby 3.2以降へ対応するためのパッチ](https://cgit.adelielinux.org/packages/commit/user/qt5-qtwebkit?id=f19ad2b2a9518b1aa8d22267ec80f6388da7f2d5)

## テスト方法

rootでログインするとテスト用のシェルスクリプトが配置されているのでそれを実行する。

