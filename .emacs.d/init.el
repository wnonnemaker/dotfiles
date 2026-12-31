;;; init.el --- Emacs configuration  -*- lexical-binding: t; -*-

;; Use the Windows/Super key (between Left Ctrl and Left Alt) as Meta.
(setq x-super-keysym 'meta)

;;; Packages

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

(require 'use-package)
(setq use-package-always-ensure t)

;;; Appearance

(set-face-attribute 'default nil :family "JetBrainsMono Nerd Font Mono" :height 130)

;; Hide the toolbar and menu for a cleaner look.
(tool-bar-mode -1)
(menu-bar-mode -1)
(setq inhibit-startup-screen t)

;; Dark pastel theme (Catppuccin Mocha).
(use-package catppuccin-theme
  :config
  (setq catppuccin-flavor 'mocha)
  (load-theme 'catppuccin t))

;; Centre the text in the window whenever a file is open.
(use-package olivetti
  :hook (find-file . olivetti-mode)
  :config
  (setq-default olivetti-body-width 100))

;;; Parentheses

;; Highlight the paren matching the one at point.
(setq show-paren-delay 0
      show-paren-when-point-inside-paren t)
(show-paren-mode 1)

;; Colour each nesting level of parens differently.
(use-package rainbow-delimiters
  :hook (prog-mode . rainbow-delimiters-mode))

;; Insert closing parens automatically.
(electric-pair-mode 1)

;;; Racket

(use-package racket-mode
  :mode "\\.rkt\\'")

;; Show the Racket REPL in a panel on the right, next to the code.
(add-to-list 'display-buffer-alist
             '("\\*Racket REPL"
               (display-buffer-in-side-window)
               (side . right)
               (window-width . 0.4)))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(catppuccin-theme olivetti org-static-blog racket-mode
		      rainbow-delimiters)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
(setq org-static-blog-publish-title "Will's Didactory")
(setq org-static-blog-publish-url "https://didactory.net")
(setq org-static-blog-publish-directory "~/projects/writing/didactory/site")
(setq org-static-blog-posts-directory "~/projects/writing/didactory/site/posts")
(setq org-static-blog-drafts-directory "~/projects/writing/didactory/site/drafts")
(setq org-static-blog-enable-tags t)
(setq org-static-blog-social-nick "didactory")
(setq org-static-blog-social-description "A website for people trying to learn new skills")
(setq org-export-with-toc nil)
(setq org-export-with-section-numbers nil)

;; This header is inserted into the <head> section of every page:
;;   (you will need to create the style sheet at
;;    ~/projects/blog/static/style.css
;;    and the favicon at
;;    ~/projects/blog/static/favicon.ico)
(setq org-static-blog-page-header
      "<meta name=\"author\" content=\"Will Nonnemaker\">
<meta name=\"referrer\" content=\"no-referrer\">
<meta name=\"viewport\" content=\"initial-scale=1,width=device-width,minimum-scale=1\">
<link href= \"static/style.css\" rel=\"stylesheet\" type=\"text/css\" />
<link rel=\"icon\" href=\"static/favicon.ico\">")

;; This preamble is inserted at the beginning of the <body> of every page:
;;   This particular HTML creates a <div> with a simple linked headline
(setq org-static-blog-page-preamble
      "<div class=\"header\">
  <a href=\"https://didactory.us\">Didactory</a>
</div>")

;; This postamble is inserted at the end of the <body> of every page:
;;   This particular HTML creates a <div> with a link to the archive page
;;   and a licensing stub.
(setq org-static-blog-page-postamble
      "<div id=\"archive\">
  <a href=\"https://didactory.us/archive.html\">Other posts</a>
</div>
<center><a rel=\"license\" href=\"https://creativecommons.org/licenses/by-sa/3.0/\"><img alt=\"Creative Commons License\" style=\"border-width:0\" src=\"https://i.creativecommons.org/l/by-sa/3.0/88x31.png\" /></a><br /><span xmlns:dct=\"https://purl.org/dc/terms/\" href=\"https://purl.org/dc/dcmitype/Text\" property=\"dct:title\" rel=\"dct:type\">bastibe.de</span> by <a xmlns:cc=\"https://creativecommons.org/ns#\" href=\"https://bastibe.de\" property=\"cc:attributionName\" rel=\"cc:attributionURL\">Bastian Bechtold</a> is licensed under a <a rel=\"license\" href=\"https://creativecommons.org/licenses/by-sa/3.0/\">Creative Commons Attribution-ShareAlike 3.0 Unported License</a>.</center>")

;; This HTML code is inserted into the index page between the preamble and
;;   the blog posts
(setq org-static-blog-index-front-matter
      "<h1> Didactory </h1>\n")
