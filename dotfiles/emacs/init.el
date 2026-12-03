(load-theme 'wheatgrass t) 
(xterm-mouse-mode 1)

(use-package eglot
  :ensure t
  :config
  ;; Tell Eglot to use cl-lsp for Common Lisp files
  (add-to-list 'eglot-server-programs
               '(lisp-mode . ("cl-lsp"))))

;; Automatically start Eglot whenever you open a Common Lisp file
(add-hook 'lisp-mode-hook 'eglot-ensure)

;; Set Emacs internal language environment (character sets, input methods, etc.)
(set-language-environment "English")

;; Override system locale environment variables for Emacs and its subprocesses
(setenv "LANG" "en_US.UTF-8")
(setenv "LC_ALL" "en_US.UTF-8")
(setenv "LC_TIME" "en_US.UTF-8") ;; Controls date/time formatting (e.g., Org-mode timestamps)
