;;; config.el --- EMO configuration -*- lexical-binding: t; -*-
;;; Commentary:

;;; Code:

(add-to-list 'load-path "~/.config/emacs/scripts/")

(require 'elpaca-setup)  ;; The Elpaca Package Manager

(use-package nerd-icons
  :ensure t
  :after (nerd-icons)
  :config (nerd-icons-completion-mode))

(use-package dashboard
  :ensure t
  :init
  (setq initial-buffer-choice 'dashboard-open)
  (setq dashboard-set-heading-icons t)
  (setq dashboard-set-file-icons t)
  (setq dashboard-banner-logo-title "Emacs Is More Than A Text Editor!")
  ;;(setq dashboard-startup-banner 'logo) ;; use standard emacs logo as banner
  (setq dashboard-startup-banner "~/.config/emacs/images/emacs-dash.txt")  ;; use custom image as banner
  (setq dashboard-center-content t) ;; set to 'nil' for Left-margin content
  (setq dashboard-set-navigator t)
  (setq dashboard-items '((recents . 5)
                          (agenda . 5 )
                          (bookmarks . 3)
                          (projects . 3)
                          (registers . 3)))
  ;;(setq dashboard-icon-type 'nerd-icons)) ;; use `nerd-icons' package
  :custom
  (dashboard-modify-heading-icons '((recents . "file-text")
				      (bookmarks . "book")))
  :config
  (dashboard-setup-startup-hook))

(add-to-list 'custom-theme-load-path "~/.config/emacs/themes/")
(load-theme 'misty t)

(use-package doom-modeline
  :ensure t
  :init (doom-modeline-mode 1)
  :config 
  (setq doom-modeline-height 25
        doom-modeline-bar-width 3
        doom-modeline-remote-host t
        doom-modeline-buffer-file-name-style 'relative-from-project))

;; Define your custom "emo-clean-line" without the 'check' segment
(with-eval-after-load 'doom-modeline
  (doom-modeline-def-modeline 'emo-clean-line
    '(bar matches buffer-info buffer-position parrot selection-info) ; Left side
    '(misc-info minor-modes remote-host input-method major-mode process vcs)) ; Right side

  ;; Apply your custom modeline to the default
  (doom-modeline-set-modeline 'emo-clean-line 'default))

(set-face-attribute 'default nil
                    :family "Intel One Mono"
                    :height 120
                    :weight 'normal
                    :width 'normal)

(use-package mini-frame
  :ensure t
  :config
  (mini-frame-mode 1)
  (setq mini-frame-show-parameters
        '((top . 100)
          (left . 0.5)
          (width . 0.75)
          (height . 10)
          (background-color . "#1c1f24")
          (internal-border-width . 12)
          (child-frame-border-width . 2))))

(use-package evil
  :ensure t
  :init
  (setq evil-want-keybinding nil
        evil-respect-visual-line-mode t
        evil-undo-system 'undo-fu
        evil-vsplit-window-right t
        evil-split-window-below t
        evil-want-C-u-scroll t
        evil-want-C-i-jump nil)
  :config
  (setq evil-respect-visual-line-mode t)
  (setq evil-undo-system 'undo-fu)
  (setq evil-redo-function 'undo-fu-only-redo)
  (evil-mode 1))

(use-package evil-collection
  :ensure t
  :after evil
  :config
  (add-to-list 'evil-collection-mode-list 'help) ;; evilify help mode
  (evil-collection-init))

(use-package evil-tutor
  :ensure t)

;; Using RETURN to follow links in Org/Evil 
;; Unmap keys in 'evil-maps if not done, (setq org-return-follows-link t) will not work
(with-eval-after-load 'evil-maps
  (define-key evil-motion-state-map (kbd "SPC") nil)
  (define-key evil-motion-state-map (kbd "RET") nil)
  (define-key evil-motion-state-map (kbd "TAB") nil))
;; Setting RETURN key in org-mode to follow links
  (setq org-return-follows-link  t)

(use-package general
  :ensure t
  :config
  (general-evil-setup)
  ;; Set 'SPC' as the leader key
  (general-create-definer emo/leader-keys
        :states '(normal visual)
        :keymaps 'override
	:prefix "SPC" ;; set leader
	:global-prefix "M-SPC") ;; access leader in insert mode

  ;; --- Global bindings ---
  (emo/leader-keys
    "SPC" '(counsel-M-x :wk "Counsel M-x")
    "." '(find-file :wk "Find file")
    "=" '(perspective-map :wk "Perspective") ;; Lists all the perspective keybindings
    "TAB TAB" '(comment-line :wk "Comment lines")
    "y" '(evil-yank :wk "yank (copy)")
    "p" '(evil-paste-after :wk "paste after")
    "P" '(evil-paste-before :wk "paset before")
    "u" '(universal-argument :wk "Universal argument"))

  ;; --- Bookmarks & Buffers bindings ---
  (emo/leader-keys
    "b" '(:ignore t :wk "Bookmarks/Buffers")
    "b b" '(switch-to-buffer :wk "Switch to buffer")
    "b c" '(clone-indirect-buffer :wk "Create indirect buffer copy in a split")
    "b C" '(clone-indirect-buffer-other-window :wk "Clone indirect buffer in new window")
    "b d" '(bookmark-delete :wk "Delete bookmark")
    "b i" '(ibuffer :wk "Ibuffer")
    "b k" '(kill-current-buffer :wk "Kill current buffer")
    "b K" '(kill-some-buffers :wk "Kill multiple buffers")
    "b l" '(list-bookmarks :wk "List bookmarks")
    "b m" '(bookmark-set :wk "Set bookmark")
    "b n" '(next-buffer :wk "Next buffer")
    "b p" '(previous-buffer :wk "Previous buffer")
    "b r" '(revert-buffer :wk "Reload buffer")
    "b R" '(rename-buffer :wk "Rename buffer")
    "b s" '(basic-save-buffer :wk "Save buffer")
    "b S" '(save-some-buffers :wk "Save multiple buffers")
    "b w" '(bookmark-save :wk "Save current bookmarks to bookmark file"))

  ;; --- Files ---
  (emo/leader-keys
    "f" '(:ignore t :wk "Files")    
    "f c" '((lambda () (interactive)
            (find-file "~/.nixos-btw/modules/home/editors/emacsConfig/config.org")) 
          :wk "Open emacs config.org")
    "f e" '((lambda () (interactive)
            (dired "~/.emacs.d/")) 
          :wk "Open user-emacs-directory in dired")
    "f d" '(find-grep-dired :wk "Search for string in files in DIR")
    "f g" '(counsel-grep-or-swiper :wk "Search for string current file")
    "f j" '(counsel-file-jump :wk "Jump to a file below current directory")
    "f l" '(counsel-locate :wk "Locate a file")
    "f r" '(counsel-recentf :wk "Find recent files")
    "f u" '(sudo-edit-find-file :wk "Sudo find file")
    "f U" '(sudo-edit :wk "Sudo edit file"))

  ;; --- Treemacs ---
  (emo/leader-keys
    "t" '(:ignore t :wk "Treemacs")
    "t c" '(treemacs-add-and-display-current-project-exclusively :wk "Treemacs current project"))

  ;; --- Windows ---
  (emo/leader-keys
    "w" '(:ignore t :wk "windows")
    "w s" '(split-window-below :wk "split below")
    "w v" '(split-window-right :wk "split right")
    "w d" '(delete-window :wk "delete window")))


;; Which keymaps
(use-package which-key
  :ensure t
  :init (which-key-mode 1)
  :diminish
  :config
  (setq which-key-side-window-location 'bottom
	which-key-allow-imprecise-window-fit nil
	which-key-sort-uppercase-first nil
	which-key-add-column-padding 1
	which-key-max-display-columns nil
        which-key-min-display-lines 6
        which-key-side-window-slot -10
        which-key-side-window-max-height 0.25
	which-key-idle-delay 0.8
	which-key-max-description-length 25
	which-key-allow-imprecise-window-fit nil
	which-key-separator " → " ))

(use-package diminish
  :ensure t)

(use-package flycheck
  :ensure t
  :defer t
  :diminish
  :init (global-flycheck-mode))

(use-package projectile
  :ensure t)

(use-package magit
  :ensure t)

(use-package transient
  :ensure t)

(use-package company
  :ensure t
  :defer 2
  :diminish
  :custom
  (company-begin-commands '(self-insert-command))
  (company-idle-delay .1)
  (company-minimum-prefix-length 2)
  (company-show-numbers t)
  (company-tooltip-align-annotations 't)
  (global-company-mode t))

(use-package company-box
  :ensure t
  :after company
  :diminish
  :hook (company-mode . company-box-mode))

(use-package vertico
  :ensure t
  :custom
  (vertico-scroll-margin 0) ;; Different scroll margin
  (vertico-count 20) ;; Show more candidates
  (vertico-resize nil) ;; Grow and shrink the Vertico minibuffer
  (vertico-cycle t) ;; Enable cycling for `vertico-next/previous'
  :init
  (vertico-mode 1))

(defvar +treemacs-git-mode 'simple
 "This must be set before `treemacs' has loaded.")

(use-package treemacs
  :ensure t
  :init
  (setq treemacs-follow-after-init t
	treemacs-is-never-other-window t
	treemacs-sorting 'alphabetic-case-insensitive-asc)
  :config
  (treemacs-follow-mode 1) ;; Follow cursor

  (when +treemacs-git-mode
    (setq +treemacs-git-mode 'simple))
  (treemacs-git-mode +treemacs-git-mode))

(use-package treemacs-nerd-icons
  :ensure t
  :config (treemacs-load-theme "nerd-icons")) ;; uses Nerd icons automatically

(use-package treemacs-evil
  :ensure t)

(use-package treemacs-projectile
  :ensure t)

(use-package treemacs-magit
  :ensure t
  :after treemacs magit)

(use-package treemacs-persp
  :ensure t
  :after treemacs
  :config (treemacs-set-scope-type 'Perspectives))

(use-package lua-mode
  :ensure t)

(use-package qml-mode
  :ensure t)

(use-package python-mode
  :ensure t)

(use-package undo-fu
  :ensure t)

(use-package undo-fu-session
  :ensure t)

;;; config.el ends here
