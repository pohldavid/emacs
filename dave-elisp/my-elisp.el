
;;defun name-of-the-file ()
;; "Gets the name of the file the current buffer is based on."
;; (interactive)
;; (insert (buffer-file-name (window-buffer (minibuffer-selected-window)))))
;;
;;global-set-key (kbd "C-c f") 'name-of-the-file)
;;
(defun insert-filename-at-end ()
  "Insert the current buffer's filename as the last line."
  (interactive)
  (let ((filename (buffer-file-name)))
    (if filename
        (save-excursion
          (goto-char (point-max))
          (unless (bolp)
            (insert "\n"))
          (insert ";; filename: " filename))
      (message "Buffer is not visiting a file"))))

;; filename: /home/dave/.config/emacs/dave-elisp/my-elisp.el

(provide 'my-elisp)

