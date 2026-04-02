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

(provide 'dave-config)
