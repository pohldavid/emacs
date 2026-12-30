;; start of dave's new config 2026-03-10
(add-to-list 'load-path (expand-file-name "dave" user-emacs-directory))
(require 'dave-config)
;;(require 'dave-org-publish-project-alist)
(require 'my-elisp)
(setq org-publish-project-alist
      `(("my-project"
         :base-directory "~/Dropbox/0rg/"
         :base-extension "org"
         :components ("content" "static"))
        ("content"
         :base-directory "~/Dropbox/0rg/"
         :base-extension "org"
         :exclude "config/.*\\|static/.*"
         :publishing-directory "~/Dropbox/0rg/public/"
         :publishing-function org-html-publish-to-html
         :recursive t
         :html-head ,(concat 
                      "<link rel=\"stylesheet\" type=\"text/css\" href=\"https://fniessen.github.io/org-html-themes/src/readtheorg_theme/css/htmlize.css\"/>\n"
                      "<link rel=\"stylesheet\" type=\"text/css\" href=\"https://fniessen.github.io/org-html-themes/src/readtheorg_theme/css/readtheorg.css\"/>\n"
                      "<link rel=\"stylesheet\" type=\"text/css\" href=\"https://fniessen.github.io/org-html-themes/src/readtheorg_theme/css/code-copy.css\"/>\n"
                      "<link rel=\"stylesheet\" type=\"text/css\" href=\"https://github.io\"/>\n"
                      "<script src=\"https://ajax.googleapis.com/ajax/libs/jquery/2.1.3/jquery.min.js\"></script>\n"
                      "<script src=\"https://maxcdn.bootstrapcdn.com/bootstrap/3.3.4/js/bootstrap.min.js\"></script>\n"
                      "<script type=\"text/javascript\" src=\"https://fniessen.github.io/org-html-themes/src/lib/js/jquery.stickytableheaders.min.js\"></script>\n"
                      "<script type=\"text/javascript\" src=\"https://fniessen.github.io/org-html-themes/src/readtheorg_theme/js/search.js\"></script>\n"
                      "<script type=\"text/javascript\" src=\"https://fniessen.github.io/org-html-themes/src/readtheorg_theme/js/readtheorg.js\"></script>\n"
                      "<script type=\"text/javascript\" src=\"https://fniessen.github.io/org-html-themes/src/readtheorg_theme/js/code-copy.js\"></script>\n")
         :html-head-include-default-style nil
         :html-head-include-scripts nil
         :auto-sitemap t
         :sitemap-filename "sitemap.org"
         :sitemap-title "Site Map"
         :makeindex t)
        ("static"
         :base-directory "~/Dropbox/0rg/static/"
         :base-extension "css\\|js\\|png\\|jpg\\|gif\\|pdf"
         :publishing-directory "~/Dropbox/0rg/public/static/"
         :publishing-function org-publish-attachment
         :recursive t)))
(setq org-publish-use-timestamps-flag nil)


;;(custom-set-variables
;; ;; custom-set-variables was added by Custom.
;; ;; If you edit it by hand, you could mess it up, so be careful.
;; ;; Your init file should contain only one such instance.
;; ;; If there is more than one, they won't work right.
;; '(custom-safe-themes
;;   '("7fb7c5601d8c8434df5a0217925a1b72896b55b459cb61be2192a6766a371421" "0c85f7c35159e4de3f0a8f02023880a72202a7082ea88d59887c1ea47b343963" "972f792651d32b0506481b9e87b2fbc9b732ae9da2527562668c6e7d149fefda" "6fc9e40b4375d9d8d0d9521505849ab4d04220ed470db0b78b700230da0a86c1" "b11edd2e0f97a0a7d5e66a9b82091b44431401ac394478beb44389cf54e6db28" "6bdc4e5f585bb4a500ea38f563ecf126570b9ab3be0598bdf607034bb07a8875" default))
;; '(package-selected-packages
;;   '(rainbow-delimiters eat neotree htmlize zerodark-theme zenburn-theme yasnippet yaml-mode vertico sync-recentf org-roam orderless multiple-cursors iedit google-this expand-region csv-mode counsel company color-theme-sanityinc-tomorrow)))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(cua-mode t)
 '(custom-enabled-themes '(modus-operandi))
 '(custom-safe-themes
   '("720838034f1dd3b3da66f6bd4d053ee67c93a747b219d1c546c41c4e425daf93" "6bdc4e5f585bb4a500ea38f563ecf126570b9ab3be0598bdf607034bb07a8875" "8c7e832be864674c220f9a9361c851917a93f921fedb7717b1b5ece47690c098" default))
 '(package-selected-packages
   '(obsidian nyan-mode ssh org-zettelkasten orgit org-modern beacon doom-themes zerodark-theme zenburn-theme yasnippet yaml-mode vertico sync-recentf rainbow-delimiters org-roam orderless neotree multiple-cursors iedit htmlize google-this expand-region eat csv-mode counsel company color-theme-sanityinc-tomorrow))
 '(tab-bar-mode t))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
(put 'upcase-region 'disabled nil)

(setf (cdr (assoc 'file org-link-frame-setup)) 'find-file)
(global-auto-revert-mode 1)
(add-to-list 'auto-mode-alist '("\\.md\\'" . org-mode))
