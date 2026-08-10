docker run \
       -e JAVA_HOME=/usr/lib/jvm/java-21-openjdk-arm64 \
       -e TERM=xterm-256color \
       -e COLORTERM=truecolor \
       -v /Users/george/src:/src \
       -v /Users/george/src/emacs_configs/30.2/emacs.d:/root/.emacs.d \
       --name my_emacs \
       -it \
       my_emacs:30.2
