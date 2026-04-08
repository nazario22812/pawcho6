

polecenie do budowania obrazu i jego wynik

docker build --build-arg VERSION=1.5.0 -t lab5:v1.0.0 .
[+] Building 1.6s (10/10) FINISHED                                                  docker:desktop-linux
 => [internal] load build definition from Dockerfile                                                0.0s
 => => transferring dockerfile: 594B                                                                0.0s
 => WARN: ConsistentInstructionCasing: Command 'from' should match the case of the command majorit  0.0s
 => WARN: ConsistentInstructionCasing: Command 'from' should match the case of the command majorit  0.0s
 => [internal] load metadata for docker.io/library/nginx:alpine                                     1.0s
 => [internal] load metadata for docker.io/library/alpine:latest                                    0.0s
 => [internal] load .dockerignore                                                                   0.0s
 => => transferring context: 2B                                                                     0.0s
 => CACHED [builder 1/2] FROM docker.io/library/alpine:latest                                       0.0s
 => [stage-1 1/3] FROM docker.io/library/nginx:alpine@sha256:e7257f1ef28ba17cf7c248cb8ccf6f0c6e022  0.0s
 => [builder 2/2] RUN echo "#!/bin/sh" > /app.sh &&     echo "echo "<h1>Aplikacja Webowa</h1><p>Ad  0.3s
 => CACHED [stage-1 2/3] RUN apk add --update curl && rm -rf /var/cache/apk/*                       0.0s
 => [stage-1 3/3] COPY --from=builder /app.sh /docker-entrypoint.d/99-app.sh                        0.0s
 => exporting to image                                                                              0.1s
 => => exporting layers                                                                             0.0s
 => => writing image sha256:a57f57c7aebe4edb385e493fcbdfe2671f8c7f01dd12387a8d82b167bc11fd17        0.0s
 => => naming to docker.io/library/lab5:v1.0.0                                                      0.0s

 2 warnings found (use docker --debug to expand):
 - ConsistentInstructionCasing: Command 'from' should match the case of the command majority (uppercase) (line 11)
 - ConsistentInstructionCasing: Command 'from' should match the case of the command majority (uppercase) (line 1)

View build details: docker-desktop://dashboard/build/desktop-linux/desktop-linux/z4x4ja4vr2mp28jgabyjccyxk

What's next:
    View a summary of image vulnerabilities and recommendations → docker scout quickview 




polecenie uruchamiajace serwer

docker run -d -p 8080:80 --name lab5 lab5:v1.0.0
a5071f0a1c262c5da32ff8e61a1571c4d99b5beb813b1f741536dd3990fc5d45


curl http://localhost:8080/
<h1>Aplikacja Webowa</h1><p>Adres IP serwera: 172.17.0.2</p><p>Nazwa serwera (hostname): a5071f0a1c26</p><p>Wersja aplikacji: 1.5.0</p>
