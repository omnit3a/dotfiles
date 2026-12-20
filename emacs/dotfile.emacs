(require 'package)
(setq package-archives '(("melpa" . "https://melpa.org/packages/")
                         ("nongnu" . "https://elpa.nongnu.org/nongnu/")
                         ("elpa" . "https://elpa.gnu.org/packages/")))

(package-initialize)
(unless package-archive-contents
  (package-refresh-contents))
(unless (package-installed-p 'use-package)
  (package-install 'use-package))
(require 'use-package)
(setq use-package-always-ensure t)
(use-package vertico
  :ensure t
  :init (vertico-mode))

(use-package orderless
  :ensure t
  :custom
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles basic partial-completion)))))
(use-package consult
  :ensure t
  :bind (
         ("M-s b" . consult-buffer)
         ("M-s g" . consult-grep)
         ("M-s j" . consult-outline)
         ))
(use-package move-text
  :ensure t)
(use-package smartparens
  :ensure smartparens  ;; install the package
  :hook (prog-mode text-mode markdown-mode) ;; add `smartparens-mode` to these hooks
  :config
  ;; load default config
  (require 'smartparens-config))

(require 'cl-lib)

(setq inferior-lisp-program "sbcl")

;; Set initial major mode to 'org-mode'
(setq initial-major-mode 'org-mode
      
      ;; Disable startup message
      inhibit-startup-message t

      ;; Clear the initial scratch message
      initial-scratch-message nil
      
      ;; Disable backup files
      make-backup-files nil

      ;; Set the frame title format with a palm tree emoji
      frame-title-format (list "%b @ Hewlett")
      
      ;; Set Dired listing switches for more minimalist output
      dired-listing-switches "-aghov --group-directories-first")

;; Disable the menu bar
(menu-bar-mode -1)

;; Disable the tool bar
(tool-bar-mode -1)

;; Disable the scroll bar
(scroll-bar-mode -1)

;; Enable line numbers
(global-display-line-numbers-mode 1)

;; display column numbers
(setq column-number-mode t)

;; Maximize the frame on startup
(toggle-frame-maximized)

(defun goto-line-relative (arg)
  (interactive "p")
  (setq line-goto (read-number "Jump to line: "))
  (if (< line-goto 0)
      (previous-line (* line-goto -1))
    (next-line line-goto)))

(global-set-key (kbd "M-g x") 'goto-line-relative)

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("7dafc13a94124433b68285e3a8860744a02042a40b0105fe4f4af8768676de91"
     "8363207a952efb78e917230f5a4d3326b2916c63237c1f61d7e5fe07def8d378"
     "51fa6edfd6c8a4defc2681e4c438caf24908854c12ea12a1fbfd4d055a9647a3"
     "5a0ddbd75929d24f5ef34944d78789c6c3421aa943c15218bac791c199fc897d"
     default))
 '(org-hide-leading-stars t)
 '(package-selected-packages
   '(autothemer consult fish-mode goto-line-preview gruvbox-theme
		haskell-mode markdown-mode orderless org-modern
		racket-mode slime smartparens vertico)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )

(load-theme 'gruvbox-dark-medium)

;; window control binds
(keymap-global-set "C-q" 'other-window)
(keymap-global-set "C-c q" 'delete-window)
(keymap-global-set "C-c w" 'delete-other-windows)
(keymap-global-set "C-c a" 'split-window-right)
(keymap-global-set "C-c s" 'split-window-below)

;; racket mode binds
(add-hook 'racket-mode-hook (keymap-global-set "M-r" 'racket-run))

(add-hook 'emacs-lisp-mode-hook (keymap-global-set "M-r" 'eval-buffer))
(add-hook 'emacs-lisp-move-hook (keymap-global-set "C-c C-r" 'eval-region))

;; move-text binds
(keymap-global-set "M-<up>" 'move-text-up)
(keymap-global-set "M-<down>" 'move-text-down)

(add-to-list 'load-path "~/.emacs.d/lisp")
(load "header-doc")

(defun insert-current-date () (interactive)
       (insert (shell-command-to-string "echo -n $(date +%d/%m/%Y)")))

(add-hook
 'prog-mode-hook
 (lambda ()
   (push '(">=" . "≥") prettify-symbols-alist)
   (push '("<=" . "≤") prettify-symbols-alist)
   (push '("!=" . "≠") prettify-symbols-alist)
   (push '("<<" . "«") prettify-symbols-alist)
   (push '(">>" . "»") prettify-symbols-alist)
   (push '("::" . "∷") prettify-symbols-alist)))
(global-prettify-symbols-mode +1)

(setq make-backup-files nil)
