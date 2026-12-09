;;; package --- Summary -*- lexical-binding: nil -*-
;;; Commentary:
;;; Code:

(defun adam/goto-init-file ()
  "Open init file."
  (interactive)
  (find-file user-init-file))

(defun adam/goto-todos ()
  "Find the misc todos page."
  (interactive)
  (find-file "~/adam/TODO.md"))

(provide 'adam-goto)
;;; adam-goto.el ends here
