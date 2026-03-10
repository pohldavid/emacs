

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(cua-mode t)
 '(custom-enabled-themes '(modus-operandi))
 '(desktop-save-mode t)
 '(package-selected-packages
   '(counsel csv-mode expand-region google-this iedit multiple-cursors
	     orderless org-roam sync-recentf vertico yasnippet))
 '(save-place-mode t)
 '(tab-bar-mode t)
 '(xterm-mouse-mode t))
;;custom-set-faces
;;;; custom-set-faces was added by Custom.
;;;; If you edit it by hand, you could mess it up, so be careful.
;;;; Your init file should contain only one such instance.
;;;; If there is more than one, they won't work right.
;;'(default ((t (:family "FiraCode Nerd Font Mono" :foundry "CTDB" :slant normal :weight light :height 128 :width normal)))))
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
;; Comment/uncomment this line to enable MELPA Stable if desired.  See `package-archive-priorities`
;; and `package-pinned-packages`. Most users will not need or want to do this.
;;(add-to-list 'package-archives '("melpa-stable" . "https://stable.melpa.org/packages/") t)
(package-initialize)

;;(ivy-mode 1)


(require 'recentf)
(recentf-mode 1)
(setq recentf-max-saved-items 100) ; Limit number of saved files [3, 4]
(global-set-key (kbd "C-x C-r") 'recentf-open-files)

(add-to-list 'auto-mode-alist '("\\.csv\\'" . csv-mode))
(add-to-list 'auto-mode-alist '("\\.txt\\'" . org-mode))

(require 'multiple-cursors)

(require 'expand-region)
(global-set-key (kbd "C-=") 'er/expand-region)


(require 'yasnippet)
(yas-global-mode 1) ; Enable globally (or use hooks for specific modes)


(vertico-mode 1)

;;
(add-to-list 'load-path "/home/dave/.config/emacs/dave-elisp")
(require 'my-elisp)

(setq calendar-latitude 29.4)
(setq calendar-longitude -96.9)
(setq calendar-location-name "Hallettsville, TX")
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(default ((t (:family "FiraCode Nerd Font Mono" :foundry "CTDB" :slant normal :weight medium :height 120 :width normal)))))


(setq org-html-checkbox-type 'html)

(org-babel-do-load-languages
 'org-babel-load-languages
 '((python . t)))

;;(setq python-shell-interpreter "/usr/bin/python3")
(setq org-babel-python-command "python3")
(setq org-confirm-babel-evaluate nil)
