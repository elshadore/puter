;;; adam-agent-shell.el --- agent-shell helpers -*- lexical-binding: nil -*-
;;; Commentary:
;; Desktop notifications for `agent-shell' events.
;;
;; Subscribes (buffer-locally, via `agent-shell-mode-hook') to the
;; `turn-complete' and `error' events emitted by `agent-shell' and
;; raises a desktop notification when the agent shell buffer is not
;; visible (e.g. prompt finished while working in another window).
;;
;; This is very vibecoded code lmao.
;; Have fun.
;;
;;; Code:

(require 'agent-shell)
(require 'adam-puter)

(defgroup adam/agent-shell nil
  "agent-shell helpers."
  :prefix "adam/agent-shell"
  :group 'agent-shell)

(defcustom adam/agent-shell-notify-turn t
  "Send a desktop notification when an agent turn completes."
  :group 'adam/agent-shell
  :type 'boolean)

(defcustom adam/agent-shell-notify-error t
  "Send a desktop notification when an agent request fails."
  :group 'adam/agent-shell
  :type 'boolean)

(defcustom adam/agent-shell-notify-when-visible nil
  "If non-nil, notify even when the agent-shell buffer is focused.

When nil (the default), notifications are suppressed while the
agent-shell buffer is displayed in the selected window of a
focused frame."
  :group 'adam/agent-shell
  :type 'boolean)

(defcustom adam/agent-shell-notify-title "Agent Shell"
  "Title used for agent-shell desktop notifications."
  :group 'adam/agent-shell
  :type 'string)

(defvar adam/agent-shell-notify-subscriptions nil
  "List of subscription tokens, buffer-locally set.")

(defvar adam/agent-shell-stop-reason-messages
  '(("end_turn" . "Prompt finished")
    ("cancelled" . "Prompt cancelled")
    ("refusal" . "Agent refused the request")
    ("max_tokens" . "Hit the token limit")
    ("max_turn_requests" . "Hit the request limit")
    ("other" . "Prompt ended"))
  "Alist mapping ACP stop reasons to human-readable messages.")

(defun adam/agent-shell--stop-reason-message (stop-reason)
  "Return a human-readable string for STOP-REASON."
  (or (cdr (assoc stop-reason adam/agent-shell-stop-reason-messages))
      (format "Prompt ended (%s)" (or stop-reason "unknown"))))

(defun adam/agent-shell--session-title ()
  "Return the current agent-shell session title, or the buffer name."
  (or (ignore-errors
        (map-nested-elt (agent-shell--state) '(:session :title)))
      (buffer-name)))

(defun adam/agent-shell--buffer-focused-p (buffer)
  "Return non-nil if BUFFER is displayed in a focused frame's selected window."
  (when-let* ((window (get-buffer-window buffer t)))
    (let ((frame (window-frame window)))
      (and (eq window (frame-selected-window frame))
           (not (null (frame-focus-state frame)))))))

(defun adam/agent-shell-on-turn-complete (event)
  "Raise a desktop notification for a `turn-complete' EVENT."
  (when adam/agent-shell-notify-turn
    (let* ((data (map-elt event :data))
           (stop-reason (map-elt data :stop-reason))
           (focused (adam/agent-shell--buffer-focused-p (current-buffer))))
      (when (or adam/agent-shell-notify-when-visible (not focused))
        (adam/puter-notify
         adam/agent-shell-notify-title
         (format "%s (%s)"
                 (adam/agent-shell--stop-reason-message stop-reason)
                 (adam/agent-shell--session-title)))))))

(defun adam/agent-shell-on-error (event)
  "Raise a desktop notification for an `error' EVENT."
  (when adam/agent-shell-notify-error
    (let ((data (map-elt event :data))
          (focused (adam/agent-shell--buffer-focused-p (current-buffer))))
      (unless (and focused (not adam/agent-shell-notify-when-visible))
        (adam/puter-notify
         adam/agent-shell-notify-title
         (format "Agent error %s: %s"
                 (or (map-elt data :code) "?")
                 (or (map-elt data :message) "unknown"))
         :urgency 'critical)))))

(defun adam/agent-shell-hook ()
  "Visual shell configurations for `agent-shell'."
  (adam-markdown-tools-mode -1)
  (visual-line-mode))

(defun adam/agent-shell-setup ()
  "Subscribe to `agent-shell' events in the current buffer."
  (when (derived-mode-p 'agent-shell-mode)
    (let ((tokens
           (list (agent-shell-subscribe-to
                  :shell-buffer (current-buffer)
                  :event 'turn-complete
                  :on-event #'adam/agent-shell-on-turn-complete)
                 (agent-shell-subscribe-to
                  :shell-buffer (current-buffer)
                  :event 'error
                  :on-event #'adam/agent-shell-on-error))))
      (setq-local adam/agent-shell-notify-subscriptions tokens))))

(provide 'adam-agent-shell)
;;; adam-agent-shell.el ends here
