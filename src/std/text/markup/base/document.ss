;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; The passes over a whole document, after a parser has made its tree.
(import (only-in :std/error raise/context)
        ./ast
        ./text)
(export check-document-nesting!
        collect-definitions!
        finalize-headings!
        sectionize!
        document-headings
        rewrite-destinations!)

;;; Check combined block/inline nesting before recursive document finalization.
;;; Text and other atomic nodes do not introduce another open container.
(def (check-document-nesting! (nodes : List)
                              (depth : :fixnum)) => :void
  (for-each
    (lambda ((node : markup-node)) => :void
      (when (markup-container? node)
        (using (node :- markup-container)
          (when (>= depth 512)
            (raise/context (MarkupResourceError "markup nesting limit exceeded"
                                                irritants: [depth: (fx+ depth 1) limit: 512])
                           where: check-document-nesting!))
          (check-document-nesting! node.children (+ depth 1)))))
    nodes))

(definstance ReferenceEntries (Table :string (Pair :string markup-reference)))
(definstance FootnoteEntries (Table :string (Pair :string markup-footnote)))
(definstance LabelSet (Table :string :boolean))
(definstance HeadingSuffixes (Table :string :integer))

;;; Index definitions while collecting their ordered public alists. Definitions never
;;; remain in visible children, including definitions nested in quotes or lists.
(def (collect-definitions! (document : markup-document)) => :void
  (let ((references (:> ReferenceEntries (make-hash-table-string)))
        (footnotes (:> FootnoteEntries (make-hash-table-string)))
        (reference-entries [])
        (footnote-entries []))
    (def (collect (nodes : List)) => List
      (let loop ((rest nodes) (result [])) => List
        (if (null? rest) (reverse result)
            (let (node (:- (car rest) markup-node))
              (when (markup-container? node)
                (using (node :- markup-container)
                  (set! node.children (collect node.children))))
              (cond
               ((markup-reference? node)
                (using (node :- markup-reference)
                  (unless (string=? node.label "")
                    (let* ((label (normalize-reference-label node.label))
                           (entry (references.ref label #f)))
                      (set! node.label label)
                      (if entry (set-cdr! entry node)
                          (let (entry (cons label node))
                            (references.set! label entry)
                            (set! reference-entries (cons entry reference-entries))))))
                  (loop (cdr rest) result)))
               ((markup-footnote? node)
                (using (node :- markup-footnote)
                  (let* ((label (normalize-reference-label node.label))
                         (entry (footnotes.ref label #f)))
                    (set! node.label label)
                    (if entry (set-cdr! entry node)
                        (let (entry (cons label node))
                          (footnotes.set! label entry)
                          (set! footnote-entries (cons entry footnote-entries)))))
                  (loop (cdr rest) result)))
               (else (loop (cdr rest) (cons node result))))))))
    (set! document.children (collect document.children))
    (set! document.references (reverse reference-entries))
    (set! document.footnotes (reverse footnote-entries))))

(def (node-identifier (node : markup-node)) => (Maybe :string)
  (let loop ((attributes node.attributes)) => (Maybe :string)
    (and (pair? attributes)
         (let (attribute (:- (car attributes) markup-attribute))
           (if (string=? (markup-attribute-name attribute) "id")
             (markup-attribute-value attribute) (loop (cdr attributes)))))))

;;; Gives each heading without an id one, and makes the implicit reference to it, which
;;; links [its text] to it. heading-id makes the id from the text of the heading, before
;;; it is made unique. make-reference takes the arguments of make-markup-reference, and
;;; makes the reference in the language of the document.
(def (finalize-headings! (document       : markup-document)
                         (make-reference : :procedure)
                         (heading-id     : :procedure))
  => :void
  (let ((identifiers (:> LabelSet (make-hash-table-string)))
        (suffixes (:> HeadingSuffixes (make-hash-table-string)))
        (references (:> LabelSet (make-hash-table-string)))
        (automatic []))
    (for-each
      (lambda ((entry : :pair)) => :void
        (references.set! (car entry) #t))
      document.references)

    (def (unique-identifier (text : :string)) => :string
      (let* ((base (: (heading-id text) :string))
             (prefix (if (string=? base "") "s" base)))
        (if (and (not (string=? base "")) (not (identifiers.ref base #f))) base
            (let loop ((suffix (suffixes.ref prefix 1))) => :string
              (let (candidate (string-append prefix "-" (number->string suffix)))
                (if (identifiers.ref candidate #f) (loop (+ suffix 1))
                    (begin
                      (suffixes.set! prefix (+ suffix 1))
                      candidate)))))))

    (def (visit (node : markup-node)) => :void
      (let (identifier (node-identifier node))
        (when identifier (identifiers.set! identifier #t)))
      (when (markup-container? node)
        (using (node :- markup-container) (for-each visit node.children)))
      (when (markup-heading? node)
        (using (node :- markup-heading)
          (let* ((text (inline-string-content node.children))
                 (explicit (node-identifier node))
                 (identifier (if (and explicit (not (string=? explicit "")))
                               explicit
                               (unique-identifier text)))
                 (label (normalize-reference-label text)))
            (unless (and explicit (not (string=? explicit "")))
              (set! node.auto-attributes [(make-markup-attribute "id" identifier)]))
            (identifiers.set! identifier #t)
            (unless (references.ref label #f)
              (references.set! label #t)
              (set! automatic
                (cons (cons label
                            (make-reference [] [] #f label (string-append "#" identifier)))
                      automatic)))))))

    (for-each visit document.children)
    (for-each
      (lambda ((entry : :pair)) => :void (visit (cdr entry)))
      document.footnotes)
    (set! document.auto-references (reverse automatic))))

(defstruct section-frame
  ((node     : markup-section)
   (level    : :fixnum)
   (reversed : List)))

;;; Puts each heading and what follows it in a section, up to the next heading of the
;;; same level or higher. Sections are only at document level, not inside quotes, divs,
;;; lists or notes. make-section takes the arguments of make-markup-section, and makes
;;; the section in the language of the document.
(def (sectionize! (document     : markup-document)
                  (make-section : :procedure))
  => :void
  (let ((stack []) (result []))
    (def (add! (node : markup-node)) => :void
      (if (null? stack) (set! result (cons node result))
          (using (frame (car stack) :- section-frame)
            (set! frame.reversed (cons node frame.reversed)))))

    (def (close!) => :void
      (using (frame (car stack) :- section-frame)
        (using (section frame.node :- markup-section)
          (let* ((reversed frame.reversed)
                 (start section.source)
                 (end (and (pair? reversed) (markup-node-source (car reversed)))))
            (set! section.children (reverse reversed))
            (when (and start end)
              (set! section.source
                (make-markup-source-range (markup-source-range-start start) (markup-source-range-end end)
                                        (markup-source-range-start-line start) (markup-source-range-start-column start)
                                        (markup-source-range-end-line end) (markup-source-range-end-column end))))
            (set! stack (cdr stack))
            (add! section)))))

    (for-each
      (lambda ((node : markup-node)) => :void
        (when (markup-heading? node)
          (using (node :- markup-heading)
            (let (level node.level)
              (let close-sections () => :void
                (when (and (pair? stack) (>= (section-frame-level (car stack)) level))
                  (close!)
                  (close-sections)))
              (let* ((identifier (node-identifier node))
                     (explicit? (and identifier (not (string=? identifier ""))))
                     (section (make-section
                               (if explicit? node.attributes [])
                               node.auto-attributes node.source [])))
                (when explicit? (set! node.attributes []))
                (set! node.auto-attributes [])
                (set! stack (cons (make-section-frame section level []) stack))))))
        (add! node))
      document.children)
    (let close-sections () => :void
      (unless (null? stack)
        (close!)
        (close-sections)))
    (set! document.children (reverse result))))

;;; The id of a node: its own, or the one that a pass gave it.
(def (node-id (node : markup-node)) => (Maybe :string)
  (or (node-identifier node)
      (let loop ((attributes node.auto-attributes)) => (Maybe :string)
        (and (pair? attributes)
             (let (attribute (:- (car attributes) markup-attribute))
               (if (string=? (markup-attribute-name attribute) "id")
                 (markup-attribute-value attribute) (loop (cdr attributes))))))))

;;; The headings of a document in order, as (level id text): a heading in a section has
;;; the id of the section, and id is #f for a heading without one.
(def (document-headings (document : markup-document)) => List
  (let (headings [])
    (let visit ((node document) (section-id #f)) => :void
      (if (markup-heading? node)
        (using (node :- markup-heading)
          (set! headings
            (cons [node.level (or (node-id node) section-id) (inline-string-content node.children)]
                  headings)))
        (when (markup-container? node)
          (let (id (and (markup-section? node) (node-id node)))
            (for-each (lambda ((child : markup-node)) => :void (visit child id))
                      (markup-container-children node))))))
    (reverse headings)))

;;; Replaces the destination of each link, image and reference definition of a document
;;; that has one with what rewrite gives for it, a string. A site can make the links
;;; between its source files links between its pages with this.
(def (rewrite-destinations! (document : markup-document)
                            (rewrite  : :procedure))
  => :void
  (def (visit (node : markup-node)) => :void
    (cond
     ((markup-link? node)
      (using (node :- markup-link)
        (when node.destination (set! node.destination (rewrite node.destination)))))
     ((markup-image? node)
      (using (node :- markup-image)
        (when node.destination (set! node.destination (rewrite node.destination)))))
     ((markup-reference? node)
      (using (node :- markup-reference)
        (set! node.destination (rewrite node.destination)))))
    (when (markup-container? node)
      (using (node :- markup-container) (for-each visit node.children))))
  (visit document)
  (for-each (lambda ((entry : :pair)) => :void (visit (cdr entry))) document.references)
  (for-each (lambda ((entry : :pair)) => :void (visit (cdr entry))) document.footnotes))
