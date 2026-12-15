;;; package --- Summary -*- lexical-binding: nil -*-
;;; Commentary:
;;; Code:

(defun adam/eshell-find-replacement-buffers ()
  "Find `eshell' buffers that can be reused."
  (let ((cached-cwd default-directory))
    (seq-filter
     (lambda (x) (with-current-buffer x
                   (equal cached-cwd default-directory)))
     (adam/get-all-buffers-of-major-mode 'eshell-mode))))

(defun adam/eshell-get-all-eshell-buffer-numbers ()
  (seq-keep
   (lambda (x)
     (when (string-match "\\*eshell\\*<\\([0-9]+\\)>" (buffer-name x))
       (string-to-number (match-string 1 (buffer-name x)))))
   (adam/get-all-buffers-of-major-mode 'eshell-mode)))

(defun adam/eshell-buffer-next-number ()
  "Get the next valid number for a new `eshell' buffer"
  (1+ (seq-reduce #'max (adam/eshell-get-all-eshell-buffer-numbers) -1)))

(defun adam/eshell-sudo-auth ()
  "Cache sudo credentials for the current Emacs session."
  (interactive)
  (unless (zerop (process-file "sudo" nil nil nil "-n" "-v"))
    (let ((pass (read-passwd "sudo password: "))
          (proc (make-process :name "sudo-auth"
                              :command '("sudo" "-S" "-v")
                              :connection-type 'pipe
                              :noquery t)))
      (process-send-string proc (concat pass "\n"))
      (process-send-eof proc))))

(defun adam/eshell-buffer-silent (n)
  "Create an eshell buffer silently."
  (let ((buf (get-buffer-create (format "*eshell*<%d>" n))))
    (with-current-buffer buf (eshell-mode))
    (adam/eshell-sudo-auth)
    buf))

(defun adam/eshell-new ()
  "Create a new `eshell' buffer"
  (interactive)
  (switch-to-buffer (adam/eshell-buffer-silent (adam/eshell-buffer-next-number))))

(defun adam/eshell ()
  "Start `eshell' mode in the current directory."
  (interactive)
  (switch-to-buffer (if-let ((buffers (adam/eshell-find-replacement-buffers)))
                        (car buffers)
                      (adam/eshell-buffer-silent (adam/eshell-buffer-next-number)))))

(defun adam/eshell-home ()
  "Start `eshell' mode at the home directory."
  (interactive)
  (find-file "~")
  (adam/eshell))

(defun adam/eshell-projectile ()
  "Start `eshell' mode in the current project root."
  (interactive)
  (if (projectile-project-p)
      (progn
        (find-file (projectile-project-root))
        (adam/eshell))
    (message "not currently in a projectile project")))

(defun adam/eshell-clear ()
  "Clear the eshell buffer like a terminal reset, then show a fresh prompt."
  (interactive)
  (when (derived-mode-p 'eshell-mode)
    (let ((inhibit-read-only t))
      (erase-buffer))
    (eshell-emit-prompt)
    (goto-char (point-max))))

(defun eshell/cls ()
  "`eshell' command to clear the terminal."
  (let ((inhibit-read-only t))
    (erase-buffer)))

(defun eshell/clear ()
  "`eshell' command to clear the terminal."
  (let ((inhibit-read-only t))
    (erase-buffer)))

(provide 'adam-eshell)
;;; adam-eshell.el ends here
