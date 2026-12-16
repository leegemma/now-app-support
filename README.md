# NOW. 앱 소개·지원 사이트

NOW. iPhone 앱의 소개, 사용 안내, 문의 및 개인정보처리방침을 제공하는 정적 웹사이트입니다.

- GitHub Pages: https://leegemma.github.io/now-app-support/
- 기존 Sites 주소: https://now-app-support.esteemedgrass.chatgpt.site/
- App Store: https://apps.apple.com/kr/app/now/id6842781458

## 파일

`dist/index.html`은 앱 소개, `dist/support/index.html`은 사용 안내·문의, `dist/privacy/index.html`은 공개 개인정보처리방침입니다. 이미지와 스타일을 포함해 별도의 설치나 빌드 없이 제공합니다. 상대 경로를 사용하므로 루트 도메인과 GitHub Pages의 프로젝트 경로에서 모두 동작합니다.

로컬 확인:

```sh
python3 -m http.server 8125 --directory dist
```

브라우저에서 http://localhost:8125 를 여세요.

## GitHub Pages 업데이트

변경을 `main`에 커밋한 뒤 실행하세요.

```sh
sh scripts/publish-github-pages.sh
```

이 명령은 소스를 `github` 원격의 `main`에 올리고 `dist` 내용만 `gh-pages` 브랜치로 올립니다. GitHub Pages는 `gh-pages` 브랜치의 루트에서 배포합니다. `github` 원격이 없는 새 복제본에서는 `origin`을 사용합니다. 기존 Sites 배포는 별도로 관리합니다.

개인정보처리방침은 현재 공개된 앱의 안내를 기준으로 보관합니다. 앱의 데이터 처리 방식이 바뀔 때 정책도 함께 검토하고 배포하세요.
