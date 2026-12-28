;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!


;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets. It is optional.
(setq user-full-name "mateusabrahao")

;; Doom exposes five (optional) variables for controlling fonts in Doom:
;;
;; - `doom-font' -- the primary font to use
;; - `doom-variable-pitch-font' -- a non-monospace font (where applicable)
;; - `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;; - `doom-unicode-font' -- for unicode glyphs
;; - `doom-serif-font' -- for the `fixed-pitch-serif' face
;;
;; See 'C-h v doom-font' for documentation and more examples of what they
;; accept. For example:
;;
;;(setq doom-font (font-spec :family "Fira Code" :size 12 :weight 'semi-light)
;;      doom-variable-pitch-font (font-spec :family "Fira Sans" :size 13))
;;
;; If you or Emacs can't find your font, use 'M-x describe-font' to look them
;; up, `M-x eval-region' to execute elisp code, and 'M-x doom/reload-font' to
;; refresh your font settings. If Emacs still can't find your font, it likely
;; wasn't installed correctly. Font issues are rarely Doom issues!

;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. This is the default:
(setq doom-font (font-spec :family "Adwaita Mono" :size 13))
(setq doom-theme 'doom-gruvbox)

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type t)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/org/")
(setq org-roam-directory (file-truename "~/org/roam/"))
(after! org
  (setq org-agenda-files
        '("~/org/daily/"
          "~/org/todo.org")))

(setq org-roam-file-extensions '("org"))

(setq org-id-locations-file "~/org/roam/.orgids")
(setq org-attach-id-dir "~/org/roam/.attach/")

;; (use-package! pangu-spacing
;;   :ensure t
;;   :config
;;   (global-pangu-spacing-mode 1))

;; (cl-defmethod org-roam-node-type ((node org-roam-node))
;;   "Return the TYPE of NODE."
;;   (condition-case nil
;;       (file-name-nondirectory
;;        (directory-file-name
;;         (file-name-directory
;;          (file-relative-name (org-roam-node-file node) org-roam-directory))))
;;     (error "")))
;;
(setq org-roam-node-display-template
      (concat "${title:*} " (propertize "${tags:10}" 'face 'org-tag)))

(setq org-roam-capture-templates
      '(("d" "default" plain "%?"
         :if-new (file+head "%<%Y%m%d>-${slug}.org"
                    "#+title: ${title}\n")
         :unnarrowed t)
        ("r" "reference" plain "%?"
         :if-new (file+head "reference/${title}.org"
                            "#+title: ${title}\n")
         :immediate-finish t
         :unnarrowed t)
        ("b" "book" plain "%?"
         :if-new (file+head "%<%Y%m%d>-${slug}.org"
                    "#+title: ${title}\n#+filetags: :books:\n#+author:\n")
         :unnarrowed t)))

(use-package! org-roam
  :bind (("C-c n l" . org-roam-buffer-toggle)
         ("C-c n f" . org-roam-node-find)
         ("C-c n g" . org-roam-graph)
         ("C-c n i" . org-roam-node-insert)
         ("C-c n c" . org-roam-capture))
  :config
  (org-roam-db-autosync-mode)
  (require 'org-roam-protocol)) ;; If using org-roam-protocol

(use-package! org-roam-ui
  :after org-roam
  :hook (org-roam-mode . org-roam-ui-mode)
  :config
  (setq org-roam-ui-sync-theme t
        org-roam-ui-follow t
        org-roam-ui-update-on-save t
        org-roam-ui-open-on-start t))

(setq default-input-method "japanese")

(general-define-key
 :states 'insert
 "q" (general-key-dispatch 'self-insert-command
       :timeout 0.25
       "q" 'toggle-input-method))

(setq projectile-enable-caching nil)

(after! browse-url
  (when (eq system-type 'android)
    (setq browse-url-browser-function #'browse-url-xdg-open)))

(setq amalgamating-undo-limit 2)
(after! vundo
  (setq vundo-compact-display t))

(after! org
  (setq org-startup-with-inline-images t))

(map! :leader
      :prefix ("o" . "open")
      :desc "Org directory"
      "o" (lambda ()
            (interactive)
            (dired org-directory)))

(use-package! jinx
  :hook (doom-first-buffer . global-jinx-mode)
  :bind (("M-$" . jinx-correct)
         ("C-M-$" . jinx-languages))
  :config
  (setq jinx-languages "en_US pt_BR"))

(with-eval-after-load 'dired
  (require 'dired-x)
  (setq dired-omit-files (concat dired-omit-files "\\|^\\..+$")))
(add-hook 'dired-mode-hook 'dired-omit-mode)

(after! org
  (setq org-hide-emphasis-markers t
        org-pretty-entities t
        org-pretty-entities-include-sub-superscripts t
        org-use-sub-superscripts t))

(use-package! org-appear
  :hook (org-mode . org-appear-mode)
  :config
  (setq org-appear-autoemphasis t
        org-appear-autolinks t
        org-appear-autosubmarkers t))

;; Citar
(after! citar
  (setq!
   citar-bibliography '("~/org/roam/references.bib")

   org-cite-global-bibliography
   '("~/org/roam/references.bib")

   org-cite-insert-processor 'citar
   org-cite-follow-processor 'citar
   org-cite-activate-processor 'citar))

(use-package! citar-org-roam
  :after (citar org-roam)
  :config
  (citar-org-roam-mode 1))

(after! citar
  (setq citar-templates
        '((main . "${author:25}  ${date year issued:4}  ${title:*}")
          (suffix . "${=key=}")
          (preview . "${author} (${year issued date}) ${title}")
          (note . "Notes on ${author}, ${title}"))))

;; Company
(after! company
  (map! :map company-active-map
        "TAB" #'company-complete-common
        [tab] #'company-complete-common))

;; Daily note
(defun my/capture-today ()
  (interactive)
  (let* ((dir (expand-file-name "~/org/daily/"))
         (date (format-time-string "%Y-%m-%d"))
         (file (expand-file-name (concat date ".org") dir))
         (template (expand-file-name "template.org" dir)))
    (unless (file-exists-p file)
      (unless (file-readable-p template)
        (user-error "Template not found: %s" template))
      (with-temp-file file
        (insert (format "#+title: %s\n" date))
        (insert-file-contents template)))
    (find-file file)
    (let ((pos (save-excursion
                 (goto-char (point-min))
                 (search-forward "%?" nil t))))
      (when pos
        (evil-insert-state)
        (goto-char (- pos 2))
        (delete-char 2)
        (save-buffer)))))

(defun my/goto-yesterday ()
  (interactive)
  (let* ((dir (expand-file-name "~/org/daily/"))
         (date (format-time-string "%Y-%m-%d"
                                   (time-subtract (current-time)
                                                  (days-to-time 1))))
         (file (expand-file-name (concat date ".org") dir))
         (template (expand-file-name "template.org" dir)))
    (cond
     ((file-exists-p file)
      (find-file file))

     ((y-or-n-p (format "Daily note for %s does not exist! Create it? "
                        date))
      (unless (file-readable-p template)
        (user-error "Template not found: %s" template))
      (with-temp-file file
        (insert (format "#+title: %s\n" date))
        (insert-file-contents template))
      (find-file file)))))

(defun my/create-tomorrow ()
  (interactive)
  (let* ((dir (expand-file-name "~/org/daily/"))
         (date (format-time-string "%Y-%m-%d"
                                   (time-add (current-time)
                                             (days-to-time 1))))
         (file (expand-file-name (concat date ".org") dir))
         (template (expand-file-name "template.org" dir)))
    (if (file-exists-p file)
        (find-file file)
      (unless (file-readable-p template)
        (user-error "Template not found: %s" template))
      (with-temp-file file
        (insert (format "#+title: %s\n" date))
        (insert-file-contents template))
      (find-file file)
      (let ((pos (save-excursion
                   (goto-char (point-min))
                   (search-forward "%?" nil t))))
        (when pos
          (evil-insert-state)
          (goto-char (- pos 2))
          (delete-char 2)
          (save-buffer))))))

(defun my/find-date ()
  (interactive)
  (require 'org)
  (let* ((date (org-read-date nil nil nil "Find daily-note: "))
         (dir (expand-file-name "~/org/daily/"))
         (file (expand-file-name (concat date ".org") dir))
         (template (expand-file-name "template.org" dir)))
    (if (file-exists-p file)
        (find-file file)
      (when (y-or-n-p (format "Daily note for %s does not exist! Create it? "
                              date))
        (unless (file-readable-p template)
          (user-error "Template not found: %s" template))
        (with-temp-file file
          (insert (format "#+title: %s\n" date))
          (insert-file-contents template))
        (find-file file)
        (let ((pos (save-excursion
                     (goto-char (point-min))
                     (search-forward "%?" nil t))))
          (when pos
            (evil-insert-state)
            (goto-char (- pos 2))
            (delete-char 2)
            (save-buffer)))))))

(map! :leader
      (:prefix ("n d" . "daily")
       :desc "today" "j" #'my/capture-today
       :desc "tomorrow" "t" #'my/create-tomorrow
       :desc "yesterday" "y" #'my/goto-yesterday
       :desc "find date" "d" #'my/find-date))

;; Pushes the dashboard further away (useful only if the font size is 13 or larger, since anything bigger than that causes the dashboard to no longer fit on the screen)
(defun my/doom-dashboard-font-size ()
  (face-remap-add-relative 'default :height 90)
  (face-remap-add-relative 'doom-dashboard-banner :height 90))
(add-hook '+doom-dashboard-mode-hook
          #'my/doom-dashboard-font-size)

(defun my/doom-dashboard-fix-centering (&rest _)
  (when-let ((win (get-buffer-window +doom-dashboard-name)))
    (with-current-buffer (window-buffer win)
      (let* ((char-width (frame-char-width (window-frame win)))
             (margins (window-margins win))
             (left (or (car margins) 0))
             (right (or (cdr margins) 0))
             (body-width (window-body-width win t))
             (available-width
              (+ body-width (* (+ left right) char-width)))
             (text-width
              (car (window-text-pixel-size
                    win (point-min) (point-max))))
             (new-margin
              (max 0
                   (round (/ (- available-width text-width)
                             (* 2.0 char-width))))))
        (set-window-margins win new-margin 0)))))

(advice-remove '+doom-dashboard-resize-h
               #'my/doom-dashboard-fix-centering)

(advice-add '+doom-dashboard-resize-h
            :after
            #'my/doom-dashboard-fix-centering)

(defun my/doom-dashboard-fix-vertical-centering (&rest _)
  (when-let ((win (get-buffer-window +doom-dashboard-name)))
    (with-current-buffer (window-buffer win)
      (let ((inhibit-read-only t))
        (save-excursion
          (goto-char (point-min))
          (delete-region
           (point-min)
           (progn
             (skip-chars-forward "\n")
             (point)))

          (let* ((body-height (window-body-height win t))
                 (content-height
                  (cdr (window-text-pixel-size
                        win (point-min) (point-max))))
                 (line-height
                  (frame-char-height (window-frame win)))
                 (top-padding
                  (+ (car +doom-dashboard-banner-padding)
                     (max 0
                          (round
                           (/ (- body-height content-height)
                              (* 2.0 line-height)))))))
            (goto-char (point-min))
            (insert (make-string top-padding ?\n))))))))

(advice-add '+doom-dashboard-resize-h
            :after
            #'my/doom-dashboard-fix-vertical-centering)

;; Org capture
(after! org

  ;; Tasks
  (defvar my/org-task-files-directory "~/org/")

  (defun my/org-select-task-file ()
    (let* ((root (file-name-as-directory
                  (expand-file-name my/org-task-files-directory)))
           (todo (expand-file-name "todo.org" root))
           (files (directory-files-recursively
                   root "\\.org\\'"))
           (enabled nil))
      (dolist (file files)
        (when
            (with-temp-buffer
              (insert-file-contents file)
              (goto-char (point-min))
              (let ((case-fold-search t))
                (re-search-forward
                 "^[ \t]*#\\+tasks:[ \t]*y[ \t]*$"
                 nil t)))
          (push file enabled)))

      (setq enabled (delete-dups (cons todo enabled)))

      (if (= (length enabled) 1)
          todo
        (let* ((choices
                (mapcar
                 (lambda (file)
                   (cons (file-relative-name file root) file))
                 enabled))
               (choice
                (completing-read
                 "File: "
                 (mapcar #'car choices)
                 nil t)))
          (cdr (assoc choice choices))))))

  (defun my/org-capture-task-target ()
    (let ((file (my/org-select-task-file)))
      (set-buffer (find-file-noselect file))
      (goto-char (point-max))

      (let* ((targets
              (delq nil
                    (org-map-entries
                     (lambda ()
                       (unless (org-get-todo-state)
                         (cons
                          (substring-no-properties
                           (org-display-outline-path nil t "/" t))
                          (point-marker))))
                     nil 'file)))
             (headings (delete-dups (mapcar #'car targets))))

        (cond
         ;; No headings: insert task directly into the file
         ((null headings)
          (goto-char (point-max)))

         ;; Only one heading: use it automatically
         ((= (length headings) 1)
          (goto-char (cdr (assoc (car headings) targets))))

         ;; Multiple headings: ask which one
         (t
          (let* ((choice (completing-read
                          "Heading: " headings nil t))
                 (marker (cdr (assoc choice targets))))
            (goto-char marker)))))))

  ;; Links
  (defvar my/org-capture-link-url nil)
  (defvar my/org-capture-link-description nil)

  (defun my/org-capture-link-template ()
    (org-link-make-string
     my/org-capture-link-url
     my/org-capture-link-description))

  (defun my/org-capture-link-target ()
    (setq my/org-capture-link-url
          (string-trim (read-string "URL: ")))

    (when (string-empty-p my/org-capture-link-url)
      (user-error "Link cannot be empty"))

    (setq my/org-capture-link-description
          (string-trim (read-string "Description: ")))

    (when (string-empty-p my/org-capture-link-description)
      (setq my/org-capture-link-description nil))

    (let (targets)
      (org-map-entries
       (lambda ()
         (let* ((parts
                 (save-excursion
                   (let ((path (list (org-get-heading t t t t))))
                     (while (org-up-heading-safe)
                       (push (org-get-heading t t t t) path))
                     path)))
                (heading (mapconcat #'identity parts "/")))
           (push (cons heading (copy-marker (point))) targets)))
       nil 'file)

      (setq targets (nreverse targets))

      (if targets
          (let* ((headings (delete-dups (mapcar #'car targets)))
                 (inbox
                  (cl-find-if
                   (lambda (heading)
                     (string=
                      (car (last (split-string heading "/" t)))
                      "inbox"))
                   headings))
                 (choice
                  (completing-read
                   (if inbox
                       (format "Heading (default %s): " inbox)
                     "Heading: ")
                   headings nil t nil nil inbox))
                 (marker (cdr (assoc choice targets))))

            ;; Position at the end of the selected heading's body immediately before the next heading
            (goto-char marker)
            (org-back-to-heading t)
            (forward-line 1)

            (if (re-search-forward org-heading-regexp nil t)
                (beginning-of-line)
              (goto-char (point-max)))

            (unless (bolp)
              (insert "\n")))

        ;; Create inbox if the file has no headings
        (goto-char (point-max))
        (unless (bolp)
          (insert "\n"))
        (insert "* inbox\n"))))

  ;; English
  (defun my/org-capture-english-target ()
    (goto-char (point-max))
    (unless (bolp)
      (insert "\n")))

  ;; Capture templates
  (setq org-capture-templates
        '(("t" "task" entry
           (function my/org-capture-task-target)
           "* TODO %?\n"
           :empty-lines 0)

          ("r" "refile" plain
           (file "~/org/refile.org")
           "%?\n"
           :empty-lines 1)

          ("i" "idea" item
           (file "~/org/ideas.org")
           "- %?\n"
           :prepend t
           :empty-lines 1)

          ("e" "english" checkitem
           (file+function "~/org/notes/english.org"
                          my/org-capture-english-target)
           nil
           :empty-lines 0)

          ("l" "link" plain
           (file+function "~/org/notes/links.org"
                          my/org-capture-link-target)
           "%(my/org-capture-link-template)\n"
           :empty-lines 0
           :empty-lines-after 1))))

;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `after!' block, otherwise Doom's defaults may override your settings. E.g.
;;
;;   (after! PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look up their documentation).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `use-package!' for configuring packages
;; - `after!' for running code after a package has loaded
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;; Alternatively, use `C-h o' to look up a symbol (functions, variables, faces,
;; etc).
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.
