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
