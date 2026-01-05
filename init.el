

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(cua-mode t)
 '(desktop-save-mode t)
 '(package-selected-packages
   '(yasnippet iedit expand-region doom-themes multiple-cursors csv-mode sync-recentf counsel))
 '(save-place-mode t))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(default ((t (:family "FiraCode Nerd Font Mono" :foundry "CTDB" :slant normal :weight light :height 128 :width normal)))))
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

(use-package doom-themes
  :ensure t
  :custom
  ;; Global settings (defaults)
  (doom-themes-enable-bold t)   ; if nil, bold is universally disabled
  (doom-themes-enable-italic t) ; if nil, italics is universally disabled
  ;; for treemacs users
  (doom-themes-treemacs-theme "doom-atom") ; use "doom-colors" for less minimal icon theme
  :config
  (load-theme 'doom-nord t)

  ;; Enable flashing mode-line on errors
  (doom-themes-visual-bell-config)
  ;; Enable custom neotree theme (nerd-icons must be installed!)
  (doom-themes-neotree-config)
  ;; or for treemacs users
  (doom-themes-treemacs-config)
  ;; Corrects (and improves) org-mode's native fontification.
  (doom-themes-org-config))

(require 'expand-region)
(global-set-key (kbd "C-=") 'er/expand-region)



;;defun name-of-the-file ()
;; "Gets the name of the file the current buffer is based on."
;; (interactive)
;; (insert (buffer-file-name (window-buffer (minibuffer-selected-window)))))
;;
;;global-set-key (kbd "C-c f") 'name-of-the-file)
;;
;;defun insert-filename-at-end ()
;; "Insert the current buffer's filename as the last line."
;; (interactive)
;; (let ((filename (buffer-file-name)))
;;   (if filename
;; (save-excursion
;;   (goto-char (point-max))
;;   (unless (bolp)
;;     (insert "\n"))
;;   (insert ";; filename :" filename))
;;message "Buffer is not visiting a file"))))
;;
;;add-hook 'before-save-hook #'insert-filename-at-end)
;;
;;setq org-directory "~/Nextcloud/1/org/")
;;setq org-default-notes-file (concat org-directory "/notes.org"))
;; filename :/home/dave/.config/emacs/init.el ;;
