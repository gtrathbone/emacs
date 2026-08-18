;; -*- lexical-binding: t; -*-
(setq-default
 indent-tabs-mode nil
 tab-width 2)

(setq custom-file (locate-user-emacs-file "~/.emacs.d/custom.el"))

(xterm-mouse-mode t)
(mouse-wheel-mode t)
(when window-system (x-hide-tip))
(unless (fboundp 'x-hide-tip)
  (defun x-hide-tip ()
        "Dummy fallback definition to avoid void function crashes in non-X environments."
        nil))
(setq lsp-java-java-path "/usr/lib/jvm/java-21-openjdk-arm64/bin/java")

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
;;(add-to-list 'package-archives '("melpa-stable" . "https://stable.melpa.org/packages/") t)

(use-package speedbar
  :ensure nil
  :if (> emacs-major-version 30)
  :commands (speedbar)
  :config
  (setq speedbar-prefer-window t))
(use-package magit
  :ensure t
  :bind (("C-x g" . magit-status)))
(use-package projectile
  :ensure t)
(use-package flycheck
  :ensure t
  :init (global-flycheck-mode))
(use-package lsp-mode
  :ensure t
  :hook ((lsp-mode . lsp-enable-which-key-integration))
  :config (setq lsp-completion-enable-additional-text-edit nil)
  :bind
  (:map lsp-mode-map
	(("\C-\M-b" . lsp-find-implementation)
	 ("M-RET" . lsp-execution-code-action))))
(use-package hydra
  :ensure t)
(use-package company
  :ensure t)
(use-package lsp-ui
  :ensure t)
(use-package which-key
  :ensure t
  :config (which-key-mode))
(use-package lsp-java
  :ensure t
  :config (add-hook 'java-mode-hook 'lsp)
  :hook (java-mode . lsp-deferred))
(use-package dap-mode
  :ensure t
  :after lsp-mode
  :config (dap-auto-configure-mode))
(use-package dap-java
  :after (lsp-java)
  :config
  (global-set-key (kbd "<f7>") 'dap-step-in)
  (global-set-key (kbd "<f8>") 'dap-next)
  (global-set-key (kbd "<f9>") 'dap-continue))
(use-package helm
 :ensure t
 :config (helm-mode))
(use-package helm-lsp
 :ensure t)
(use-package lsp-treemacs
  :ensure t)
(use-package plantuml-mode
  :ensure t
  :init
  (setq plantuml-default-exec-mode 'jar)
  (setq plantuml-jar-path "~/.emacs.d/plantuml.jar")
  (add-to-list 'auto-mode-alist '("\\.puml\\'" . plantuml-mode)))
(use-package google-c-style)

(add-to-list 'load-path "/root/emacs-libvterm")
(require 'vterm)
(use-package multi-vterm
  :ensure t)

(add-hook 'java-mode-hook
          (lambda ()
            (google-set-c-style)
            (c-toggle-auto-hungry-state)))

(setq vterm-shell "/bin/bash")

