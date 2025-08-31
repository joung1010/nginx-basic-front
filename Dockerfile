# nginx 공식 이미지를 기반으로 사용
FROM nginx:alpine

# 작업 디렉토리 설정
WORKDIR /usr/share/nginx/html

# 시스템 패키지 업데이트 및 필요한 도구 설치
RUN apk update && apk add --no-cache \
    curl \
    && rm -rf /var/cache/apk/*

# nginx 설정 파일 복사
COPY nginx.conf /etc/nginx/conf.d/default.conf

# 웹사이트 파일들을 nginx 디렉토리로 복사
COPY index.html /usr/share/nginx/html/
COPY css/ /usr/share/nginx/html/css/
COPY js/ /usr/share/nginx/html/js/
COPY images/ /usr/share/nginx/html/images/

# nginx 사용자에게 적절한 권한 부여
RUN chown -R nginx:nginx /usr/share/nginx/html && \
    chmod -R 755 /usr/share/nginx/html

# nginx 설정 테스트
RUN nginx -t

# 포트 80 노출
EXPOSE 80

# nginx 시작
CMD ["nginx", "-g", "daemon off;"]
