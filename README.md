# 모던 웹사이트 - Nginx 배포용

현대적이고 반응형인 웹사이트로, nginx를 통해 배포할 수 있도록 구성되어 있습니다.

## 🚀 특징

- **반응형 디자인**: 모든 기기에서 완벽하게 작동
- **현대적 UI/UX**: 아름답고 직관적인 인터페이스
- **성능 최적화**: 최적화된 코드와 이미지
- **접근성**: 키보드 네비게이션 및 스크린 리더 지원
- **SEO 친화적**: 메타 태그 및 시맨틱 HTML 구조

## 📁 프로젝트 구조

```
basic-front/
├── index.html          # 메인 HTML 파일
├── css/
│   └── style.css      # 스타일시트
├── js/
│   └── script.js      # JavaScript 기능
├── images/
│   └── hero-image.svg # 히어로 섹션 이미지
├── nginx.conf         # Nginx 설정 파일
├── Dockerfile         # Docker 이미지 빌드
├── docker-compose.yml # Docker Compose 설정
└── README.md          # 프로젝트 설명서
```

## 🛠️ 기술 스택

- **HTML5**: 시맨틱 마크업
- **CSS3**: Flexbox, Grid, CSS 변수, 애니메이션
- **JavaScript (ES6+)**: 모듈화된 코드, 이벤트 처리
- **Nginx**: 웹 서버 및 리버스 프록시
- **Docker**: 컨테이너화 및 배포

## 🚀 배포 방법

### 1. Docker를 사용한 배포 (권장)

```bash
# 프로젝트 디렉토리로 이동
cd basic-front

# Docker 이미지 빌드 및 실행
docker-compose up -d

# 웹사이트 확인
open http://localhost
```

### 2. 수동 Docker 배포

```bash
# Docker 이미지 빌드
docker build -t modern-website .

# 컨테이너 실행
docker run -d -p 80:80 --name website modern-website

# 웹사이트 확인
open http://localhost
```

### 3. 로컬 Nginx 배포

```bash
# Nginx 설치 (macOS)
brew install nginx

# 설정 파일 복사
sudo cp nginx.conf /usr/local/etc/nginx/servers/

# 웹사이트 파일 복사
sudo cp -r . /usr/local/var/www/

# Nginx 시작
sudo nginx

# 웹사이트 확인
open http://localhost
```

## 🔧 개발 및 수정

### 로컬 개발

```bash
# 파일 변경사항을 즉시 반영하려면 docker-compose.yml의 볼륨 주석 해제
# - ./:/usr/share/nginx/html
# - ./nginx.conf:/etc/nginx/conf.d/default.conf

# 개발 모드로 실행
docker-compose up -d
```

### 파일 수정 후 재배포

```bash
# 컨테이너 중지
docker-compose down

# 새로 빌드 및 실행
docker-compose up -d --build
```

## 📱 반응형 디자인

- **데스크톱**: 1200px 이상
- **태블릿**: 768px - 1199px
- **모바일**: 767px 이하

## 🌐 브라우저 지원

- Chrome (최신 버전)
- Firefox (최신 버전)
- Safari (최신 버전)
- Edge (최신 버전)

## 📊 성능 최적화

- **이미지 최적화**: SVG 사용으로 벡터 그래픽
- **CSS 최적화**: CSS 변수 및 효율적인 선택자
- **JavaScript 최적화**: 이벤트 쓰로틀링 및 Intersection Observer
- **Nginx 최적화**: gzip 압축, 캐싱, 보안 헤더

## 🔒 보안 기능

- XSS 방지 헤더
- 클릭재킹 방지
- MIME 타입 스니핑 방지
- 콘텐츠 보안 정책 (CSP)

## 📝 커스터마이징

### 색상 변경

`css/style.css` 파일의 CSS 변수를 수정하여 색상을 변경할 수 있습니다:

```css
:root {
    --primary-color: #2563eb;    /* 메인 색상 */
    --secondary-color: #1e40af;  /* 보조 색상 */
    --accent-color: #3b82f6;     /* 강조 색상 */
}
```

### 내용 수정

`index.html` 파일을 수정하여 웹사이트 내용을 변경할 수 있습니다.

### 스타일 수정

`css/style.css` 파일을 수정하여 디자인을 커스터마이징할 수 있습니다.

## 🐛 문제 해결

### 포트 충돌

```bash
# 포트 80이 사용 중인 경우 다른 포트 사용
docker-compose up -d -p 8080:80
```

### 권한 문제

```bash
# Docker 볼륨 권한 문제 해결
sudo chown -R $USER:$USER ./logs
```

### Nginx 설정 오류

```bash
# Nginx 설정 테스트
docker exec -it basic-front-web-1 nginx -t
```

## 📞 지원

프로젝트에 대한 질문이나 문제가 있으시면 이슈를 생성해 주세요.

## 📄 라이선스

이 프로젝트는 MIT 라이선스 하에 배포됩니다.

---

**Happy Coding! 🎉**
