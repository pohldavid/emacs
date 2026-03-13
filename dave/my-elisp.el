;;DGP <2026-02-06 Fri>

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

;;add-hook 'before-save-hook #'insert-filename-at-end)

;; my timestamp function
(defun insert-now-timestamp ()
  "Insert the current date and time."
  (interactive)
  (insert (format-time-string "%Y-%m-%d %H:%M")))

;; Bind it to a key combination, for example C-c i (Control + C, I)
(global-set-key (kbd "C-c T") 'insert-now-timestamp)

(defun insert-now-timeonly ()
  "Insert the current date and time."
  (interactive)
  (insert (format-time-string "%H:%M")))
(global-set-key (kbd "C-c t") 'insert-now-timeonly)


(provide 'my-elisp)

