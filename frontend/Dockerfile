FROM nginx:1.25-alpine AS runtime
WORKDIR /usr/share/nginx/html
RUN sed -i 's/listen 80;/listen 8080;/g' /etc/nginx/conf.d/default.conf &&     sed -i 's/user  nginx;/#user  nginx;/g' /etc/nginx/nginx.conf
RUN apk add --no-cache curl
COPY default.conf /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/index.html
COPY app.js /usr/share/nginx/html/app.js
RUN chown -R nginx:nginx /usr/share/nginx/html &&     chown -R nginx:nginx /etc/nginx/conf.d &&     touch /var/run/nginx.pid &&     chown -R nginx:nginx /var/run/nginx.pid &&     chown -R nginx:nginx /var/cache/nginx &&     chown -R nginx:nginx /var/log/nginx
USER nginx
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3   CMD curl -f http://127.0.0.1:8080/ || exit 1
CMD ["nginx", "-g", "daemon off;"]