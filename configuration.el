(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(add-to-list 'package-archives '("nongnu" . "https://elpa.nongnu.org/nongnu/") t)
(unless (fboundp 'package-activate-all) (package-initialize))

(when (not (package-installed-p 'use-package))
  (package-refresh-contents)
  (package-install 'use-package))

(require 'use-package-ensure)
(setq use-package-always-ensure t)

;; (use-package auto-package-update
;;   :config
;;   (setq auto-package-update-delete-old-versions t)
;;   (setq auto-package-update-hide-results t)
;;   (auto-package-update-maybe))

(use-package auto-compile
  :config 
  (auto-compile-on-load-mode)
  (setq load-prefer-newer t)
  )

(use-package pkg-info)

(use-package better-defaults
  :config
  (menu-bar-mode t)
  (setq ido-enable-flex-matching t)
  (setq ido-everywhere t)
  )

(fset 'yes-or-no-p 'y-or-n-p)

(save-place-mode 1)

(setq use-dialog-box nil)

(when (eq system-type 'darwin)
  (setq mac-right-option-modifier nil))

(save-place-mode t)

(global-font-lock-mode t)
(setq font-lock-maximum-decoration t)

;; Time stamping
(setq  time-stamp-active t          ; do enable time-stamps
       time-stamp-line-limit 70     ; check first 70 buffer lines for Time-stamp:
       time-stamp-format "%Y-%02m-%02d %02H:%02M:%02S (%u)") ; date format
(add-hook 'write-file-hooks 'time-stamp)

(use-package exec-path-from-shell
  :custom
  (shell-file-name "/bin/zsh")
  (exec-path-from-shell-variables '("PATH" "MANPATH" "PKG_CONFIG_PATH")
                                  :init
                                  (if (string-equal system-type "darwin")
                                      (exec-path-from-shell-initialize)))
  )

(setq inhibit-startup-screen t)
(global-hl-line-mode t)
(global-display-line-numbers-mode)
(show-paren-mode t)
(setq-default frame-title-format (list "%65b %f"))
(setq-default icon-title-format (list "%b"))

(load-theme 'afternoon t)

(vertico-mode 1)
(marginalia-mode 1)
(electric-pair-mode 1)

(global-set-key (kbd "C-<tab>") 'other-window)

(use-package vterm-toggle
:ensure t
:bind (("<C-return>" . vterm-toggle)      ;; Ouvre le terminal depuis n'importe où
       :map vterm-mode-map
       ("<C-return>" . vterm-toggle))     ;; Ferme le terminal quand tu es dedans
:config
;; Configuration de l'affichage en bas (30% de hauteur)
(setq vterm-toggle-scope 'project)
(add-to-list 'display-buffer-alist
             '((lambda (buffer-or-name _)
                 (let ((buffer (get-buffer buffer-or-name)))
                   (with-current-buffer buffer
                     (or (equal major-mode 'vterm-mode)
                         (string-prefix-p vterm-buffer-name (buffer-name buffer))))))
               (display-buffer-reuse-window display-buffer-at-bottom)
               (window-height . 0.3))))
