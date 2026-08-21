(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-enabled-themes '(zenburn))
 '(custom-safe-themes
   '("9040edb21d65cef8a4a4763944304c1a6655e85aabb6e164db6d5ba4fc494a04" default))
 '(ess-default-style 'RStudio)
 '(ess-style 'RStudio)
 '(fill-column 110)
 '(inhibit-startup-screen t)
 '(org-alphabetical-lists t)
 '(org-html-postamble t)
 '(org-html-postamble-format
   '(("en" "<p class=\"author\">Author: %a (%e)</p>\12<p class=\"date\">Date: %T</p>\12")))
 '(org-html-preamble-format '(("en" "")))
 '(org-list-allow-alphabetical t)
 '(org-src-preserve-indentation t)
 '(package-selected-packages
   (quote
    (flycheck flymake-json json-mode org zenburn-theme yaml-mode web-mode use-package scala-mode php-mode org-plus-contrib markdown-toc magit htmlize graphviz-dot-mode gitconfig-mode esup ess dockerfile-mode confluence benchmark-init apache-mode)))
 '(show-paren-mode t)
 '(tramp-chunksize 50)
 '(transient-mark-mode t)
 '(user-mail-address "kenahoo@gmail.com")
 '(web-mode-markup-indent-offset 2))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(minibuffer-prompt ((t (:foreground "magenta")))))
(setq exec-path (append exec-path '("/usr/local/bin")))
(add-to-list 'exec-path "/usr/local/bin")
(add-to-list 'exec-path "/Library/TeX/texbin")

(add-to-list 'default-frame-alist '(height . 45))
(add-to-list 'default-frame-alist '(width . 140))

;; Use cperl-mode instead of perl-mode, it's better.
(defalias 'perl-mode 'cperl-mode)

;;(add-hook 'before-save-hook 'delete-trailing-whitespace)

(savehist-mode 1)

(add-to-list 'vc-handled-backends 'Git)

(require 'package)
(setq package-enable-at-startup nil)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/"))
(package-initialize)

;; Bootstrap `use-package'
(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))
(require 'use-package)

(if (display-graphic-p)
    (use-package zenburn-theme
      :ensure t))

(use-package markdown-mode
  :ensure t
  :mode ("\\.markdown$" "\\.md$"))

(use-package julia-mode
  :ensure t
  :mode "\\.jl$")

(use-package cperl-mode
  :ensure t
  :mode ("\\.[pP]\\([Llm]\\|erl\\|od\\)$" "\\.t$"))

(use-package graphviz-dot-mode
  :ensure t
  :mode "\\.dot$")

(use-package htmlize
  :ensure t
  :defer t)

(use-package ssh-config-mode
  :ensure t
  :mode "\\.ssh/config$")

;; (use-package c++-mode
;;   :mode (".glm$"))

(use-package php-mode
  :ensure t
  :mode ("\\.php$" "\\.inc$"))

(use-package json-mode
  :ensure t
  :mode ("\\.json$"))


(use-package web-mode
  :ensure t
  :mode "\\.html$")

(use-package ess-site
  :ensure ess
  :commands R
  :config
  (progn
    (ess-set-style 'GNU)))

(use-package yaml-mode
  :ensure t
  :mode "\\.yaml$")

(use-package apache-mode
  :mode "^\\.htaccess$"
  :ensure t)

(use-package org
  :mode (("\\.org$" . org-mode))
  :config
  (progn
    (setq org-html-head
	   "<script type=\"text/javascript\" src=\"http://orgmode.org/org-info.js\"></script>
<style type=\"text/css\">
    <!--/*--><![CDATA[/*><!--*/
      pre.src          { background-color: #F0FFF0; }
      pre.src:before   { position: absolute; top: -15px; left: 10px; right: inherit; background: #ffffff; display: inline; }
      pre.example      { background-color: #FFF0F0; }
    /*]]>*/-->
</style>")

     (setq org-log-done 'time)
     (setq org-export-babel-evaluate nil)
     (setq org-confirm-babel-evaluate nil)
     (setq org-html-validation-link nil)

     (require 'ox-publish)
     (setq org-publish-project-alist
	   (append
	    )
	   )

     (setq org-latex-listings t)
     (add-to-list 'org-latex-packages-alist '("" "listings"))
     (add-to-list 'org-latex-packages-alist '("" "color"))
     (add-to-list 'org-latex-packages-alist '("" "tabularx"))
     (add-to-list 'org-latex-packages-alist '("" "tabu"))

     (setq org-src-fontify-natively t)
     (setq org-src-tab-acts-natively t)

     (org-babel-do-load-languages
      'org-babel-load-languages
      '((emacs-lisp . t)
	(shell . t)
	(plantuml . t)
	(R . t)
	(dot . t)
	(perl . t)))
     )
  )

(global-set-key (kbd "M--") 'ess-smart-underscore)
(global-set-key (kbd "C-/") 'comment-dwim)
(global-set-key (kbd "s-/") 'comment-line)
(global-set-key (kbd "s-d") 'kill-whole-line)

(global-set-key (kbd "C-c <up>") 'smerge-keep-upper)
(global-set-key (kbd "C-c <down>") 'smerge-keep-lower)
(global-set-key (kbd "C-c <left>") 'smerge-keep-base)
(global-set-key (kbd "C-c <right>") 'smerge-keep-all)


(defun render-datadoc ()
  (interactive)
  (save-buffer)
  (shell-command (format "%s %s" "docs/data-build.sh" (buffer-file-name))))


(defun org-pubspec (name from to)
  "Create a spec for publishing an org-mode file to HTML"
  (list

   (list (concat name "-notes")
    :base-directory from
    :base-extension "org"
    :publishing-directory to
    :recursive nil
    :publishing-function 'org-publish-org-to-html
    :headline-levels 3
    :auto-preamble t
    )

   (list (concat name "-static")
    :base-directory from
    :base-extension "css\\|js\\|png\\|jpg\\|gif\\|pdf\\|mp3\\|ogg\\|swf\\|svg\\|kml\\|html"
    :publishing-directory to
    :recursive nil
    :publishing-function 'org-publish-attachment
    )

   (list name
    :components (list (concat name "-notes") (concat name "-static")))
  )
)


(defun org-copy-outline-path-less-root-to-kill-ring (&optional a b)
  "Copy the current outline path, less the first node, to the kill ring, and echo to the echo area."
  (interactive "P")
  (let* ((bfn (buffer-file-name (buffer-base-buffer)))
	 (case-fold-search nil)
         (path (org-get-outline-path)))
    (setq path (append path
                       (save-excursion
                         (org-back-to-heading t)
                         (if (looking-at org-complex-heading-regexp)
                             (list (match-string 4))))))
    (let ((formatted-path (org-format-outline-path
                           path
                           (1- (frame-width)))))
      (kill-new formatted-path)
      (message "%s" formatted-path))))



;;; org-export-blocks-format-plantuml.el Export UML using plantuml
;;
;; Copy from org-export-blocks-format-ditaa
;;
;; E.g.
;; #+BEGIN_UML
;;   Alice -> Bob: Authentication Request
;;   Bob --> Alice: Authentication Response
;; #+END_UML

(eval-after-load "org-exp-blocks"
  '(progn
    (add-to-list 'org-export-blocks '(uml iy/org-export-blocks-format-plantuml nil))
    (add-to-list 'org-protecting-blocks "uml")))

(defvar org-plantuml-jar-path (expand-file-name "~/Downloads/plantuml.jar")
  "Path to the plantuml jar executable.")


;; See http://www.emacswiki.org/emacs/MoveLine
(defun move-line-up ()
  (interactive)
  (transpose-lines 1)
  (forward-line -2))

(defun move-line-down ()
  (interactive)
  (forward-line 1)
  (transpose-lines 1)
  (forward-line -1))

(global-set-key (kbd "M-<up>") 'move-line-up)
(global-set-key (kbd "M-<down>") 'move-line-down)
(global-set-key (kbd "\e <up>") 'move-line-up)
(global-set-key (kbd "\e <down>") 'move-line-down)


(setq-default indent-tabs-mode nil)
