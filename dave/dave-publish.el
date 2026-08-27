 ;;; --- publish ---

  (setq org-publish-project-alist
	'(("my-project"
	   :components ("my-notes" "my-static"))
	  ("my-notes"
	   :base-directory "~/Dropbox/0rg/"
	   :publishing-directory "~/Dropbox/0rg/public"
	   :publishing-function org-html-publish-to-html
	   :recursive t
	   ;; Sitemap settings
	   :auto-sitemap t
	   :sitemap-filename "sitemap.org"
	   :sitemap-title "Sitemap")
	  ("my-static"
	   :base-directory "~/Dropbox/0rg/static/readtheorg/"
	   :base-extensions "css\\|js\\|png"
	   :html-head "<link rel=\"stylesheet\" href=\"css/readtheorg.css\" type=\"text/css\" />"
	   :html-head " <script src="/home/dave/Dropbox/0rg/style/readtheorg/js/jquery.min.js"></script>"
	   :html-head " <script src="/home/dave/Dropbox/0rg/style/readtheorg/js/bootstrap.min.js"></script>"
	   :html-head " <script type=/home/dave/Dropbox/0rg/style/readtheorg/js/jquery.stickytableheaders.min.js"></script>"
	   :html-head " <script type="/home/dave/Dropbox/0rg/style/readtheorg/js/readtheorg.js"></script>" 
	   :publishing-directory "~/Dropbox/0rg/public"
	   :publishing-function org-publish-attachment)))

(provide 'dave-publish)
