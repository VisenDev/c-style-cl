(defpackage #:c-style-cl
  )
(in-package #:c-style-cl)


;(cl:deftype scalar-types () '(member :short :int :long :float :double :bool :char))
;(cl:deftype type-tag () '(
;
;(cl:defclass type_t ()
;  (


(cl:define-symbol-macro int_t     fixnum)
(cl:define-symbol-macro int_t[]   (vector int_t))

(cl:define-symbol-macro short_t   (integer 0 65535))
(cl:define-symbol-macro short_t[] (vector short_t))

(cl:define-symbol-macro long_t    integer)
(cl:define-symbol-macro long_t[]  (vector long_t))

(cl:define-symbol-macro float_t   float)
(cl:define-symbol-macro float_t[] (vector float_t))

(cl:define-symbol-macro double_t   real)
(cl:define-symbol-macro double_t[] (vector double_t))



(cl:defmacro fn (return-type name params &body body)
  (cl:let* ((types (cl:mapcar #'(cl:lambda (a) (cl:first a)) params))
         (names (cl:mapcar #'(cl:lambda (a) (cl:second a)) params))
         )
  `(cl:progn
     (cl:declaim (ftype (function ,types ,return-type) ,name))
     (cl:defun ,name ,names ,@body))))


(cl:defmacro parse-fn-body (body)
  (cl

;(cl:defmacro var (name = value)
