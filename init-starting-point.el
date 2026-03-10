

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("972f792651d32b0506481b9e87b2fbc9b732ae9da2527562668c6e7d149fefda" "e8bd9bbf6506afca133125b0be48b1f033b1c8647c628652ab7a2fe065c10ef0" "0c85f7c35159e4de3f0a8f02023880a72202a7082ea88d59887c1ea47b343963" default)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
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
(put 'downcase-region 'disabled nil)

(setq calendar-latitude 29.3)
(setq calendar-longitude -96.9)
(setq calendar-location-name "Hallettsville, TX")


;;DGP <2026-02-06 Fri>

(defun name-of-the-file ()
 "Gets the name of the file the current buffer is based on."
 (interactive)
 (insert (buffer-file-name (window-buffer (minibuffer-selected-window)))))

(global-set-key (kbd "C-c f") 'name-of-the-file)


(defun insert-filename-at-end ()
  "Insert the current buffer's filename as the last line."
  (interactive)
  (let ((filename (buffer-file-name)))
    (if filename
        (save-excursion
          (goto-char (point-max))
          ;; Ensure we start on a new line if the file doesn't end with one
          (unless (bolp)
            (insert "\n"))
          (insert ";; filename : " filename))
      (message "Buffer is not visiting a file"))))

;;add-hook 'before-save-hook #'insert-filename-at-end)


;; filename: /home/dave/.config/emacs/init.el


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

(defun insert-now-timestamp ()
  "Insert the current date and time."
  (interactive)
  (insert (format-time-string "%Y-%m-%d %H:%M")))

;; Bind it to a key combination, for example C-c i (Control + C, I)
(global-set-key (kbd "C-c t") 'insert-now-timestamp)

(org-babel-do-load-languages
 'org-babel-load-languages
 '((python . t)))

;;(setq python-shell-interpreter "/usr/bin/python3")
(setq org-babel-python-command "python3")
(setq org-confirm-babel-evaluate nil)
