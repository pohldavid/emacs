(setq org-publish-project-alist
      '(("my-project-name"
         :base-directory "~/org/project/"
         :publishing-directory "~/public_html/"
         :publishing-function org-html-publish-to-html
         :recursive t
         :html-head "<link rel=\"stylesheet\" type=\"text/css\" href=\"https://github.io\"/>
                     <script src=\"https://googleapis.com\"></script>
                     <script src=\"https://bootstrapcdn.com\"></script>
                     <script type=\"text/javascript\" src=\"https://github.io\"></script>"
         :html-head-include-default-style nil
         :html-head-include-scripts nil)))
