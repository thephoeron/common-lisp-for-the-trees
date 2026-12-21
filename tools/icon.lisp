;;;; tools/icon.lisp
;;;; Generates the plugin icon for Common Lisp for the Trees as SVG on
;;;; standard output: pixel-art conifers tracing a lambda between blocky
;;;; parentheses, in phosphor green on black, with a glow and scan-lines.
;;;;
;;;; Usage: sbcl --script tools/icon.lisp > .claude-plugin/icon.svg
;;;;        rsvg-convert -w 1024 -h 1024 .claude-plugin/icon.svg -o .claude-plugin/icon.png
;;;;
;;;; Copyright (c) 2026 the common-lisp-for-the-trees Authors. MIT License.

(defpackage #:icon
  (:use #:cl))

(in-package #:icon)

;;; Canvas and palette

(defconstant +size+ 1024
  "Width and height of the square canvas, in pixels.")

(defparameter *background* "#050a05"
  "Near-black background of the filled square.")

(defparameter *tree-colours* '("#39ff14" "#5cff3a" "#2ee86b")
  "Bright phosphor greens, cycled across the trees.")

(defparameter *paren-colour* "#1f8f2a"
  "Dimmer green for the parentheses, so the lambda stands out.")

;;; The conifer glyph, as an 8x10 character cell

(defparameter *conifer*
  '("...##..."
    "..####.."
    "...##..."
    "..####.."
    ".######."
    "..####.."
    ".######."
    "########"
    "...##..."
    "...##...")
  "Bitmap of one tiered conifer: # is lit, . is dark.")

(defun snap (value grid)
  "Round VALUE to the nearest multiple of GRID."
  (* grid (round value grid)))

(defun rect (x y w h colour)
  "Return an SVG rect element as a string."
  (format nil "<rect x=\"~D\" y=\"~D\" width=\"~D\" height=\"~D\" fill=\"~A\"/>"
          x y w h colour))

(defun conifer-rects (cx cy pixel colour)
  "Return rect strings drawing the conifer glyph centred on CX, CY,
with each glyph pixel PIXEL screen pixels wide."
  (let ((left (snap (- cx (* 4 pixel)) 2))
        (top (snap (- cy (* 5 pixel)) 2)))
    (loop for row in *conifer*
          for j from 0
          nconc (loop for char across row
                      for i from 0
                      when (char= char #\#)
                        collect (rect (+ left (* i pixel)) (+ top (* j pixel))
                                      pixel pixel colour)))))

;;; The lambda, as two strokes of trees

(defun lerp (a b s)
  "Interpolate linearly from A to B by S in [0, 1]."
  (+ a (* s (- b a))))

(defun stroke-trees (x0 y0 x1 y1 count max-pixel colour-offset)
  "Return rect strings for COUNT trees spaced along the stroke from X0, Y0
to X1, Y1. Trees taper from MAX-PIXEL in the middle toward the ends."
  (loop for k from 0 below count
        for s = (if (= count 1) 0.5 (/ k (1- count)))
        for taper = (+ 0.6 (* 0.4 (sin (* pi s))))
        for pixel = (max 3 (round (* max-pixel taper)))
        for colour = (nth (mod (+ k colour-offset) (length *tree-colours*))
                          *tree-colours*)
        nconc (conifer-rects (lerp x0 x1 s) (lerp y0 y1 s) pixel colour)))

(defun lambda-rects ()
  "Return rect strings for the lambda: a long stroke from top left to
bottom right, and a short leg from its middle to bottom left."
  (append
   ;; The hook at the top left, leading into the long stroke.
   (stroke-trees 296 236 340 250 2 6 1)
   ;; The long stroke.
   (stroke-trees 386 268 712 800 9 10 0)
   ;; The short leg, from just below the long stroke's middle down to the left.
   (stroke-trees 486 582 318 800 4 10 2)))

;;; Blocky parentheses

(defun paren-rects (side)
  "Return rect strings for one parenthesis. SIDE is :left or :right."
  (let ((cell 16)
        (top 176)
        (bottom 848)
        (inner 80)
        (depth 70))
    (loop for y from top below bottom by cell
          for tt = (/ (- (+ y (/ cell 2)) 512) (/ (- bottom top) 2))
          for x = (snap (+ inner (* depth tt tt)) cell)
          for xs = (ecase side
                     (:left x)
                     (:right (- +size+ x (* 2 cell))))
          collect (rect xs y (* 2 cell) cell *paren-colour*))))

;;; Effects and output

(defun scan-lines ()
  "Return SVG for subtle horizontal scan-lines over the whole square."
  (format nil "<pattern id=\"scan\" width=\"4\" height=\"4\" patternUnits=\"userSpaceOnUse\"><rect width=\"4\" height=\"2\" fill=\"#000000\" fill-opacity=\"0.55\"/></pattern>"))

(defparameter *back-layers* '((100 -60 0.25) (50 -30 0.5))
  "Forest lambdas behind the main one, farthest first, as offsets in x and y
from the main one and a brightness from 0 to 1. The offsets run at right
angles to the long stroke, so each layer stays partly visible.")

(defparameter *lambda-offset* '(-44 28)
  "Shift of the whole group of lambdas, to centre it between the parentheses.")

(defun lambda-group (dx dy brightness)
  "Return SVG for the lambda shifted by DX, DY at BRIGHTNESS, with the glow."
  (format nil "<g transform=\"translate(~D ~D)\" opacity=\"~A\" filter=\"url(#glow)\">~%~{~A~%~}</g>"
          dx dy brightness (lambda-rects)))

(defun write-icon (&optional (stream *standard-output*))
  "Write the icon as an SVG document to STREAM."
  (format stream "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"~D\" height=\"~D\" viewBox=\"0 0 ~:*~D ~:*~D\">~%"
          +size+ +size+)
  (format stream "<defs>~A<filter id=\"glow\" x=\"-20%\" y=\"-20%\" width=\"140%\" height=\"140%\"><feGaussianBlur in=\"SourceGraphic\" stdDeviation=\"10\" result=\"blur\"/><feMerge><feMergeNode in=\"blur\"/><feMergeNode in=\"blur\"/><feMergeNode in=\"SourceGraphic\"/></feMerge></filter></defs>~%"
          (scan-lines))
  (format stream "~A~%" (rect 0 0 +size+ +size+ *background*))
  (format stream "<g filter=\"url(#glow)\">~%~{~A~%~}</g>~%"
          (append (paren-rects :left) (paren-rects :right)))
  (destructuring-bind (ox oy) *lambda-offset*
    (loop for (dx dy brightness) in *back-layers*
          do (format stream "~A~%" (lambda-group (+ ox dx) (+ oy dy) brightness)))
    (format stream "~A~%" (lambda-group ox oy 1)))
  (format stream "<rect width=\"~D\" height=\"~:*~D\" fill=\"url(#scan)\"/>~%</svg>~%"
          +size+))

(write-icon)
