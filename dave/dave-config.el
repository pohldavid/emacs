;;; --- Package Management ---
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))
(require 'use-package)
(setq use-package-always-ensure t) ; Saves you from typing :ensure t everywhere

;;; --- UI & Visuals ---
(setq inhibit-startup-screen t)
(show-paren-mode 1)
(tab-bar-mode 1)
(global-hl-line-mode 1)
(global-auto-revert-mode 1)

(use-package doom-themes
  :config (load-theme 'doom-dracula t))

(use-package rainbow-delimiters
  :hook (prog-mode . rainbow-delimiters-mode))

(use-package vertico
  :init (vertico-mode 1))

(use-package beacon
  :config
  (beacon-mode 1))

;;; --- modern looks for org >>> https://elpa.gnu.org/packages/org-modern.html ---
(use-package org-modern
  :ensure t
  :after org
  :hook (org-mode . org-modern-mode)
  :custom
  ;; Optional: Customize individual elements if you prefer the default Org look for some
  ;; (org-modern-star nil)    ; Keep standard Org stars
  ;; (org-modern-table nil)   ; Keep standard Org tables
  (org-modern-keyword nil)) ; Keep standard #+KEYWORDS:

(setq-default line-spacing 0.2) ; Value between 0.1 and 0.4 recommended
;;; --- end org modern

;;; --- File & Editing Behavior ---
(cua-mode t)
(desktop-save-mode 1)
(save-place-mode 1)
(add-hook 'text-mode-hook 'turn-on-auto-fill)

(use-package recentf
  :config
  (setq recentf-max-saved-items 100)
  (recentf-mode 1)
  :bind ("C-x C-r" . recentf-open-files))

(use-package expand-region
  :bind ("C-=" . er/expand-region))

(use-package multiple-cursors)

(use-package yasnippet
  :config (yas-global-mode 1))

(use-package company
  :ensure t
  :init
  (global-company-mode))

;; Configure Tempel <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
(use-package tempel
  :bind (("M-+" . tempel-complete) ;; Alternative tempel-expand
         ("M-*" . tempel-insert))

  :init

  ;; Setup completion at point
  (defun tempel-setup-capf ()
    ;; Add the Tempel Capf to `completion-at-point-functions'.  `tempel-expand'
    ;; only triggers on exact matches. We add `tempel-expand' *before* the main
    ;; programming mode Capf, such that it will be tried first.
    (setq-local completion-at-point-functions
                (cons #'tempel-expand completion-at-point-functions))

    ;; Alternatively use `tempel-complete' if you want to see all matches.  Use
    ;; a trigger prefix character in order to prevent Tempel from triggering
    ;; unexpectly.
    ;; (setq-local corfu-auto-trigger "/"
    ;;             completion-at-point-functions
    ;;             (cons (cape-capf-trigger #'tempel-complete ?/)
    ;;                   completion-at-point-functions))
  )

  (add-hook 'conf-mode-hook 'tempel-setup-capf)
  (add-hook 'prog-mode-hook 'tempel-setup-capf)
  (add-hook 'text-mode-hook 'tempel-setup-capf)

  ;; Optionally make the Tempel templates available to Abbrev,
  ;; either locally or globally. `expand-abbrev' is bound to C-x '.
  ;; (add-hook 'prog-mode-hook #'tempel-abbrev-mode)
  ;; (global-tempel-abbrev-mode)
)

;; Optional: Add tempel-collection if you want ready-made templates.
(use-package tempel-collection)

;; Optional: Use the Corfu completion UI
(use-package corfu
  :init
  (global-corfu-mode))
;; End Configure Tempel <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<


;;; --- Language & Tools ---
(setq auto-mode-alist
      (append '(("\\.csv\\'" . csv-mode)
                ("\\.txt\\'" . org-mode))
              auto-mode-alist))

;; Shell (Zsh)
(setq shell-file-name "/bin/zsh")
(setq explicit-shell-file-name shell-file-name)

;; Location
(setq calendar-latitude 29.3
      calendar-longitude -96.9
      calendar-location-name "Hallettsville, TX")

;;; --- Org Mode & Babel ---
(use-package org
  :config
  (setq org-html-checkbox-type 'html
        org-babel-python-command "python3"
        org-confirm-babel-evaluate nil)
  (org-babel-do-load-languages
   'org-babel-load-languages
   '((python . t)
     (shell . t))))
;;; ----- org-roam ---
(use-package org-roam
  :ensure t
  :init
  (setq org-roam-v2-ack t) ; Acknowledge V2 migration (needed for new users)
  :custom
  ;; Replace the path below with your preferred notes directory
  (org-roam-directory (file-truename "~/Dropbox/0rg-roam"))
  (org-roam-completion-everywhere t)
  :bind (("C-c n l" . org-roam-buffer-toggle)
         ("C-c n f" . org-roam-node-find)
         ("C-c n g" . org-roam-graph)
         ("C-c n i" . org-roam-node-insert)
         ("C-c n c" . org-roam-capture)
         ;; Dailies configuration
         ("C-c n d" . org-roam-dailies-capture-today))
  :config
  ;; If you're using a vertical completion framework, you might want to force from-scratch
  (org-roam-db-autosync-mode))



(provide 'dave-config)
