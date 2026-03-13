;; recent files
(require 'recentf)
(recentf-mode 1)
(setq recentf-max-saved-items 100) ; Limit number of saved files [3, 4]
(global-set-key (kbd "C-x C-r") 'recentf-open-files)

(cua-mode t)
(desktop-save-mode t)
(save-place-mode t)
(tab-bar-mode t)
(setq inhibit-startup-screen t)

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

;;(load-theme 'zerodark t)
;;(custom-set-faces
;; ;; custom-set-faces was added by Custom.
;; ;; If you edit it by hand, you could mess it up, so be careful.
;; ;; Your init file should contain only one such instance.
;; ;; If there is more than one, they won't work right.
;; '(default ((t (:family "Fira Code" :foundry "CTDB" :slant normal :weight regular :height 120 :width normal)))))

(add-to-list 'auto-mode-alist '("\\.csv\\'" . csv-mode))
(add-to-list 'auto-mode-alist '("\\.txt\\'" . org-mode))

(require 'multiple-cursors)
(require 'expand-region)
(global-set-key (kbd "C-=") 'er/expand-region)
(require 'yasnippet)
(yas-global-mode 1) ; Enable globally (or use hooks for specific modes)

(vertico-mode 1)

;; location for sunrise-sunset
(setq calendar-latitude 29.3)
(setq calendar-longitude -96.9)
(setq calendar-location-name "Hallettsville, TX")


;; Set the default shell program to zsh
(setq shell-file-name "/bin/zsh") ; Adjust path if necessary
(setq explicit-shell-file-name shell-file-name)

;; Add a mode hook to ensure zsh is run as an interactive, login shell
(add-hook 'shell-mode-hook (lambda ()
                             (unless (string-match-p "--interactive" (process-command (get-process "shell")))
                               (let ((process (get-process "shell")))
                                 (set-process-command process `(,(car (process-command process)) "--login" "--interactive"))))))

;; Optional: Adjust the prompt regexp if Emacs struggles to detect the prompt
;; (setq shell-prompt-regexp "^[^#$\n]* [$#] ")

(setq org-html-checkbox-type 'html)

(org-babel-do-load-languages
 'org-babel-load-languages
 '((python . t)
 (shell . t)
 ))

;;(setq python-shell-interpreter "/usr/bin/python3")
(setq org-babel-python-command "python3")
(setq org-confirm-babel-evaluate nil)

(provide 'dave-config)




