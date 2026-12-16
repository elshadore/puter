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
  (find-file "~/adam/TODO.org"))

(defun adam/goto-project-todos ()
  "Goto the project's TODO.org, or the misc todos page."
  (interactive)
  (if (projectile-project-p)
      (let ((file (expand-file-name "TODO.org" (projectile-project-root))))
        (if (file-exists-p file)
            (find-file file)
          (adam/goto-todos)))
    (adam/goto-todos)))

(defun adam/goto-emacs-lisp ()
  "Goto my Emacs Lisp directory."
  (interactive)
  (find-file "~/puter/config/emacs/lisp/"))

(defun adam/goto-nixos-config ()
  "Goto Nixos `configuration.nix'."
  (interactive)
  (find-file "~/puter/nix/configuration.nix"))

(provide 'adam-goto)
;;; adam-goto.el ends here
