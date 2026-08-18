xhost + localhost
defaults write org.xquartz.X11 enable_iglx -bool true
docker run \
       -e JAVA_HOME=/usr/lib/jvm/java-21-openjdk-arm64 \
       -e TERM=xterm-256color \
       -e COLORTERM=truecolor \
       -e DISPLAY=host.docker.internal:0 \
       -v /Users/george/src:/src \
       -v /Users/george/src/emacs_configs/31/emacs.d:/root/.emacs.d \
       --name emacs31 \
       --rm \
       -it \
       emacs31_x:31 \
       emacs
