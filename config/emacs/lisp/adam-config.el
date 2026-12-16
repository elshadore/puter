;;; package --- Summary -*- lexical-binding: nil -*-
;;; Commentary:
;;; Code:

(defvar adam/emacs-symbol-regex "\\(?:\\sw\\|\\s_\\|\\\\.\\)+\\(?:\\sw\\|\\s_\\|\\\\.\\|[0-9]\\)*")

(defun adam/elisp-regex-generate (matches)
    (mapcar (lambda (m)
              (list (car m) (concat "^\\s-*(" (cdr m) (concat "\\s-+\\(" adam/emacs-symbol-regex "\\)")) 1))
            matches))

(defvar adam/elisp-regex (adam/elisp-regex-generate
                          '(("hydra" . "defhydra")
                            ("function" . "defun")
                            ("variable" . "defvar")
                            ("macro" . "defmacro")
                            ("require" . "require")
                            ("package" . "use-package")
                            ("minor-mode" . "define-minor-mode"))))

(defun adam/elisp-setup ()
    "custom elisp setup."
    (setq-local imenu-generic-expression adam/elisp-regex))

(use-package emacs
  :hook (emacs-lisp-mode . adam/elisp-setup)
  :config
  (context-menu-mode t)
  (define-key emacs-lisp-mode-map (kbd "C-c C-c") #'adam/C-c-C-c)
  (define-key emacs-lisp-mode-map (kbd "C-x C-e") #'adam/C-x-C-e)
  (define-key emacs-lisp-mode-map (kbd "C-c C-a") #'adam/C-c-C-a))

(progn
  (add-to-list 'auto-mode-alist '("\\.rasi\\'" . css-mode))
  (add-to-list 'auto-mode-alist '(".semanrc" . conf-mode))
  (add-to-list 'auto-mode-alist '("dunstrc" . conf-mode))
  (add-to-list 'auto-mode-alist '("\\.sex\\'" . lisp-data-mode))
  (add-to-list 'auto-mode-alist '("\\.sexp\\'" . lisp-data-mode)))

(put 'defexample 'lisp-indent-function 'defun)

(use-package counsel
  :config
  (setq counsel-linux-app-format-function #'counsel-linux-app-format-function-name-pretty))

(defun adam/fuzzy-re-builder (str)
  "Fuzzy finding ivy-rebuilder."
  (let ((case-fold-search t))
    (ivy--regex-plus str)))

(use-package ivy
  :bind
  (:map ivy-minibuffer-map
         ("TAB" . ivy-alt-done)
         ("C-l" . ivy-alt-done)
         ("C-j" . ivy-next-line)
         ("C-k" . ivy-previous-line)
         ;; ("M-RET" . ivy-immediate-done)
         :map ivy-switch-buffer-map
         ("C-k" . ivy-previous-line)
         ("C-l" . ivy-done)
         ("C-d" . ivy-switch-buffer-kill)
         ;; ("M-RET" . ivy-immediate-done)
         :map ivy-reverse-i-search-map
         ("C-k" . ivy-previous-line)
         ("C-d" . ivy-reverse-i-search-kill)
         ;; ("M-RET" . ivy-immediate-done)
         )
  :config
  (setq ivy-use-virtual-buffers t)
  (setq ivy-count-format "(%d/%d) ")
  (setq enable-recursive-minibuffers t)
  (setq ivy-height 20)
  (setq ivy-re-builders-alist '((t . adam/fuzzy-re-builder)))
  ;; Disabling the regex inserts at the start of the prompt => ("^" "^+") ect..
  (setq ivy-initial-inputs-alist nil)
  (ivy-mode 1))

(use-package ivy-rich
  :after ivy)

(use-package swiper)

(use-package flx)

(use-package all-the-icons)
;; on first install call M-x all-the-icons-install-fonts

(use-package all-the-icons-completion)
(use-package all-the-icons-dired)
(use-package all-the-icons-ibuffer)
(use-package all-the-icons-nerd-fonts)

(use-package colorful-mode
  :config
  (add-to-list 'global-colorful-modes 'helpful-mode)
  (add-to-list 'global-colorful-modes 'text-mode)
  (add-to-list 'global-colorful-modes 'conf-mode)
  (add-to-list 'global-colorful-modes 'i3wm-config-mode)
  (global-colorful-mode 1))

(use-package which-key
  :init
  (which-key-mode 1)
  :config
  (setq which-key-side-window-location 'bottom
        which-key-sort-order #'which-key-key-order-alpha
        which-key-sort-uppercase-first nil
        which-key-max-display-columns nil
        which-key-min-display-lines 6))

(use-package rainbow-delimiters
  :hook
  (prog-mode . rainbow-delimiters-mode))

(use-package company
  :bind
  (:map company-active-map
        ("C-l" . company-complete-selection)
        ("<return>" . nil)
        ("RET" . nil))
  :config
  (setq company-minimum-prefix-length 1)
  (setq company-idle-delay 0.0))

(global-company-mode 1)

(use-package company-ispell
  :straight nil
  :config
  (setenv "PKG_CONFIG_PATH"
        (concat "/run/current-system/sw/lib/pkgconfig:"
                (or (getenv "PKG_CONFIG_PATH") "")))
(setq ispell-program-name "hunspell")
  (setq ispell-dictionary "en_GB")
  (setq ispell-alternate-dictionary "/run/current-system/sw/share/dict/wbritish.90")
  (setq company-ispell-dictionary ispell-alternate-dictionary)
  (setq company-backends (append company-backends '(company-ispell))))

(use-package jinx
  :straight (:host github :repo "minad/jinx")
  :hook ((org-mode . jinx-mode))
  :config
  (setq jinx-languages "en_GB"))

(use-package hydra)

(use-package flash)

(use-package multiple-cursors
  :config
  (setq mc/always-run-for-all t))

(use-package expand-region)

(use-package paredit)

(use-package doom-themes
  :config
  (setq doom-themes-enable-bold t)
  (setq doom-themes-enable-italic nil)
  (setq doom-winter-is-coming-no-italics t)
  (setq doom-winter-is-coming-brighter-comments t)
  (setq doom-ir-black-brighter-comments t))

(use-package modus-themes)

(use-package doom-modeline
  :init
  (doom-modeline-mode 1)
  :config
  (setq doom-modeline-height 28)
  (setq doom-modeline-enable-word-count t))

(use-package projectile
  :config
  (projectile-mode)
  (define-key projectile-mode-map (kbd "C-c p") 'projectile-command-map)
  :custom ((projectile-completion-system 'ivy))
  :init
  (when (file-directory-p "~/work")
    (setq projectile-project-search-path '("~/work")))
  (setq projectile-switch-project-action #'projectile-dired))

(use-package yasnippet
  :config
  (yas-global-mode 1))

(use-package eshell
  :straight nil
  :defer t
  :config
  (setq eshell-banner-message "")
  (mapc (lambda (alias) (defalias (car alias) (cdr alias)))
        '((ll . (lambda () (eshell/ls '-lah)))
          (dir . dired)
          (clear . adam/eshell-clear)
          (cls . adam/eshell-clear))))

(use-package eshell-syntax-highlighting
  :after esh-mode
  :config
  (eshell-syntax-highlighting-global-mode +1))

(use-package eshell-prompt-extras
  :config
  (setq eshell-highlight-prompt nil)
  (setq eshell-prompt-function 'epe-theme-multiline-with-status))

(use-package vterm)

(use-package sudo-edit)

(use-package helpful)

(use-package magit
  :bind (:map magit-mode-map
              ("L" . magit-log)
              :map magit-status-mode-map
              ("X" . magit-discard)
              ("x" . magit-discard)
              :map magit-diff-mode-map
              ("X" . magit-discard)
              ("x" . magit-discard)))

;; (use-package magit-todos
;;   :after magit
;;   :config (magit-todos-mode 1))

(use-package git-gutter
  :config
  (global-git-gutter-mode 1))

(use-package forge)

(use-package agent-shell
  :config
  (add-hook 'agent-shell-mode-hook 'adam/agent-shell-setup)
  (add-hook 'agent-shell-mode-hook 'adam/agent-shell-hook)
  :bind
  (:map agent-shell-mode-map
        ("RET" . nil)
        ("C-n" . agent-shell-next-item)
        ("C-p" . agent-shell-previous-item)
        ("C-c C-c" . comint-send-input)
        ("C-c C-k" . agent-shell-interrupt)
        ("C-c C-l" . agent-shell-clear-buffer))
  (:map agent-shell-viewport-edit-mode-map
        ("M-n" . agent-shell-viewport-next-history)
        ("M-p" . agent-shell-viewport-previous-history))
  (:map agent-shell-viewport-view-mode-map
        ("R" . agent-shell-viewport-reply)
        ("M-n" . agent-shell-viewport-next-item)
        ("M-p" . agent-shell-viewport-previous-item)))

(use-package i3wm-config-mode
  :config
  (add-hook 'i3wm-config-mode-hook #'(lambda () (setq-local colorful-highlight-in-comments t))))

(use-package css-mode)
(use-package yaml-mode)
(use-package js2-mode
  :config
  (add-hook 'js-mode-hook 'js2-minor-mode)
  (add-hook 'js2-mode-hook 'ac-js2-mode)
  (adam/add-lsp-hook 'js-mode-hook))

(use-package visual-fill-column)

(use-package writeroom-mode
  :config
  (setopt writeroom-maximize-window nil)
  (setopt writeroom-width 120)
  (setopt writeroom-local-effects (list (lambda (x) (display-line-numbers-mode (- x)))
                                        (lambda (x) (git-gutter-mode (- x)))))
  (setopt writeroom-global-effects '(writeroom-set-alpha
                                     writeroom-set-menu-bar-lines
                                     writeroom-set-tool-bar-lines
                                     writeroom-set-vertical-scroll-bars
                                     writeroom-set-bottom-divider-width)))

(defun adam/markdown-hook ()
  (visual-line-mode)
  (writeroom-mode)
  (adam-markdown-tools-mode))

(use-package markdown-mode
  :straight t
  :config
  (require 'adam-markdown-tools)
  (add-hook 'markdown-mode-hook 'adam/markdown-hook)
  (setq-default markdown-hide-markup)
  :bind
  (:map markdown-mode-map
        ("C-c o" . markdown-follow-thing-at-point)
        ("C-c m" . adam-markdown-tools-mode)))

(use-package markdown-indent-mode)

(defun adam/org-hook ()
  "Hook for setting indentation on `org-mode'."
  ;; (org-indent-mode)
  (visual-line-mode)
  (writeroom-mode))

(use-package org
  :config
  (add-hook 'org-mode-hook 'adam/org-hook)
  (setq org-src-content-indentation 0)
  (setq org-link-descriptive t)
  (setq org-log-done 'time)
  (setq org-log-into-drawer t)
  (setq org-imenu-depth 67)
  (setq org-agenda-files '("~/adam/TODO.org")))

(use-package org-bullets
  :after org
  :hook (org-mode . org-bullets-mode)
  :config
  (setq org-bullets-bullet-list '("*")))

(use-package sly
  :config
  ;; (setq inferior-lisp-program "ros dynamic-space-size=4Gb -L sbcl -Q -l ~/.sbclrc run")
  (setq inferior-lisp-program "sbcl")
  (add-to-list 'auto-mode-alist '(".sbclrc" . lisp-mode)))

(use-package clojure-mode)
(use-package cider)

(use-package geiser)
(use-package geiser-guile)

(use-package haskell-mode)

(use-package cc-mode
  :straight t
  :config
  (c-add-style
   "adam"
   '((c-auto-align-backslashes . nil)
     (c-continued-statement-offset . 4)
     (c-basic-offset . 4)
     (c-offsets-alist
      (arglist-intro . +)
      (substatement-open . +)
      (inline-open . +)
      (block-open . +)
      (brace-list-open . +)
      (case-label . +))))
  (setq c-default-style "adam")
  
  ;; This conflicts with C-c C-l of lsp prefixes
  ;; By default is some electric parens or something
  (define-key c-mode-base-map (kbd "C-c C-l") nil)
  
  (adam/add-lsp-hook 'c-mode-hook)
  (adam/add-lsp-hook 'c++-mode-hook)
  (when adam/lsp-enabled
    (setq lsp-clients-clangd-args '("--fallback-style=none" "--clang-tidy=0" "--header-insertion=never"))))

(use-package zig-mode
  :config
  (add-hook 'zig-mode-hook (lambda () (zig-format-on-save-mode -1)))
  (adam/add-lsp-hook 'zig-mode-hook))

(defun adam/rust-fixup ()
  "Better fixup and formatting function for rust."
  (interactive)
  (let ((compilation-read-command nil)
        (projectile-project-compilation-cmd
         "cargo fix --allow-dirty --allow-staged && cargo fmt --all"))
    (call-interactively #'projectile-compile-project)))

(use-package rust-mode
  :bind (:map rust-mode-map
              ("C-c C-f" . adam/rust-fixup))
  :config
  (setq rust-rustfmt-switches '("--edition" "2024"))
  (add-hook 'rust-mode-hook (lambda () (prettify-symbols-mode -1)))
  (adam/add-lsp-hook 'rust-mode-hook))

(use-package go-mode
  :config
  (adam/add-lsp-hook 'go-mode-hook))

(use-package lua-mode
  :config
  (adam/add-lsp-hook 'lua-mode-hook)
  (setq lua-indent-level 4)
  (setq lua-indent-nested-block-content-align nil)
  ;; This is for Nixos reasons...
  (setq lsp-clients-lua-language-server-command '("lua-language-server")))

(use-package nix-mode)

(use-package qml-ts-mode
  :straight (qml-ts-mode :type git :host github :repo "xhcoding/qml-ts-mode")
  :init
  (add-to-list 'treesit-extra-load-path (expand-file-name "tree-sitter" user-emacs-directory))
  :config
  (add-hook 'qml-ts-mode-hook (lambda () (setq-local electric-indent-chars '(?\n ?\( ?\) ?{ ?} ?\[ ?\] ?\; ?,)))))

(use-package js
  :straight t)

(use-package python
  :straight nil
  :config
  (setq python-shell-interpreter "python3")
  (adam/add-lsp-hook 'python-mode-hook))

(use-package gdscript-mode
  :config
  (setq gdscript-godot-executable "/bin/godot/godot")
  (setq gdscript-use-tab-indents t)
  (setq gdscript-gdformat-save-and-format nil)
  (adam/add-lsp-hook 'gdscript-mode-hook))

(use-package glsl-mode)
(use-package wgsl-mode)

(defun adam/flycheck-error-list-hook ()
  "Custom hook for `flycheck-mode'."
  (visual-line-mode 1))

(use-package flycheck
  :config
  (add-hook 'flycheck-error-list-mode-hook 'adam/flycheck-error-list-hook)
  (flycheck-disabled-checkers '(org-lint)))

(use-package lsp-mode
  :init
  (setq lsp-log-io nil)
  (setq lsp-keymap-prefix "C-c l")
  (setq lsp-headerline-breadcrumb-enable nil)
  (setq lsp-enable-which-key-integration t)
  :config
  (setq lsp-enable-on-type-formatting nil)
  (setq lsp-enable-indentation nil))

(use-package lsp-ui
  :config
  (setq lsp-ui-doc-enable nil)
  (setq lsp-ui-doc-show-with-cursor nil)
  (setq lsp-ui-doc-show-with-mouse nil))

(use-package lsp-ivy)

(use-package lsp-treemacs)

(use-package dired
  :straight nil
  :commands (dired dired-jump)
  :bind
  (("C-x C-j" . dired-jump)
   :map dired-mode-map
   ("r" . revert-buffer)
   ("C-c C-o" . dired-find-file-other-window)
   ("DEL" . dired-up-directory))
  :custom
  ((dired-listing-switches "-lah --group-directories-first"))
  :config
  (setq dired-kill-when-opening-new-dired-buffer t)
  (setq dired-dwim-target t)
  (add-hook 'dired-mode-hook 'all-the-icons-dired-mode))

(setq adam/pdf-reader "okular")
(setq adam/image-viewer "ristretto")
(setq adam/video-player "mpv")

(use-package dired-open
  :config
  (setq dired-open-extensions
        `(("gif" . ,adam/image-viewer)
          ("jpg" . ,adam/image-viewer)
          ("png" . ,adam/image-viewer)
          ("mkv" . ,adam/video-player)
          ("mp4" . ,adam/video-player)
          ("webm" . ,adam/video-player)
          ("xcf" . "gimp")
          ("kra" . "krita")
          ("pdf" . ,adam/pdf-reader)
          ("cbr" . ,adam/pdf-reader)
          ("epub" . "epub-reader")
          ("blend" . "blender"))))

(use-package dired-hide-dotfiles)

(use-package music-meta-mode
  :straight (music-meta-mode :type git :host github :repo "elshadore/music-meta-mode")
  :config
  (add-hook 'dired-open-functions #'dired-open-call-function-by-extension)
  (add-to-list 'dired-open-extensions-elisp '("mp3" . music-meta-open)))

(use-package sudo-edit)

(use-package detached)

(use-package xclip
  :config
  (setq xclip-select-enable-clipboard t)
  (setq select-enable-primary nil)
  (setq select-enable-clipboard t)
  (when (adam/puter-is-wayland?)
    (setq xclip-program "wl-copy")
    (setq xclip-method 'wl-copy)))

(xclip-mode)

(provide 'adam-config)
;;; adam-config.el ends here
