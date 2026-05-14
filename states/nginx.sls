inginx_install:
  pkg.installed:
    - name: nginx

nginx_service:
  service.running:
    - name: nginx
    - enable: True

web_content:
  file.recurse:
    - name: /var/www/html
    - source: salt://web
    - user: www-data
    - group: www-data
    - file_mode: 644
    - dir_mode: 755
