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

;; my datetimestamp function
(defun insert-now-timestamp ()
  "Insert the current date and time."
  (interactive)
  (insert (format-time-string "%Y-%m-%d %H:%M")))

;; Bind it to a key combination
(global-set-key (kbd "C-c T") 'insert-now-timestamp)


;; my datestamp function
(defun insert-now-date ()
  "Insert the current date."
  (interactive)
  (insert (format-time-string "%Y-%m-%d %A")))

;; Bind it to a key combination
(global-set-key (kbd "C-c d") 'insert-now-date)


;; my timestamp function
(defun insert-now-timeonly ()
  "Insert the current and time."
  (interactive)
  (insert (format-time-string "%H:%M")))
;; Bind it to a key combination
(global-set-key (kbd "C-c t") 'insert-now-timeonly)

(defun dave-eye-drops (eye drop)
  "Record eye drops with preset choices for EYE and DROP."
  (interactive (list
                (completing-read "Eye: " '("O.D.(right)" "O.S.(left)") nil t)
                (completing-read "Drop: " '("Prednisone" "Moxifloxacin") nil t)))
  (insert (format "| %s %s %s\n" 
                  (format-time-string "%H:%M") 
                  eye 
                  drop)))
;; Bind it to a key combination
(global-set-key (kbd "C-c e") 'dave-eye-drops)

;; insert new day structure for journal entry
(defalias 'dave-insert-day-heading
  (kmacro "* SPC C-c d <return> * * SPC T O D O SPC [ / ] <return> - SPC [ SPC ] SPC"))
(global-set-key (kbd "C-c H") 'dave-insert-day-heading)


(provide 'my-elisp)

