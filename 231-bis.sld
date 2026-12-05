(define-library (srfi 231-bis)
  (export
    ;; Miscellaneous Functions
    translation?
    permutation?
    interval-specifier?
    index-rotate
    index-first
    index-last
    index-swap

    ;; Intervals
    make-interval
    interval->specifier
    interval?
    interval-dimension
    interval-lower-bound interval-upper-bound interval-width
    interval-lower-bounds->list interval-upper-bounds->list
    interval-lower-bounds->vector interval-upper-bounds->vector
    interval=
    interval-widths interval-volume interval-empty?
    interval-subset?
    interval-contains-multi-index?
    interval-projections
    interval-for-each
    interval-fold-left interval-fold-right
    interval-every interval-any
    interval-dilate
    interval-intersect
    interval-insert-axis
    compute-broadcast-interval
    interval-translate
    interval-rebase
    interval-permute
    interval-scale
    interval-cartesian-product

    ;; Storage Classes
    make-storage-class
    storage-class?
    storage-class-getter
    storage-class-setter
    storage-class-checker
    storage-class-maker
    storage-class-copier
    storage-class-length
    storage-class-default
    storage-class-data?
    storage-class-data->body
    generic-storage-class
    char-storage-class
    s8-storage-class
    s16-storage-class
    s32-storage-class
    s64-storage-class
    u1-storage-class
    u8-storage-class
    u16-storage-class
    u32-storage-class
    u64-storage-class
    f16-storage-class
    f32-storage-class
    f64-storage-class
    c64-storage-class
    c128-storage-class

    ;; Arrays
    make-array
    array?
    array-domain
    array-getter
    array-dimension
    mutable-array?
    array-setter
    specialized-array-default-mutable?
    array-broadcasting?
    array-empty?
    make-specialized-array
    make-specialized-array-from-data
    specialized-array?
    array-storage-class
    array-indexer
    array-body
    array-packed?
    specialized-array-share
    array-curry
    array-extract
    array-tile
    array-translate
    array-rebase
    array-permute
    array-reverse
    array-sample
    array-insert-axis
    array-broadcast
    array-outer-product
    array-inner-product
    array-map
    array-for-each
    array-fold-left
    array-fold-right
    array-reduce
    array-any
    array-every
    array->list
    list->array
    list*->array
    object->array
    array->list*
    array->vector
    vector->array
    vector*->array
    array->vector*
    array-assign! array-assign-in-order!
    array-copy    array-copy!
    array-append  array-append!
    array-block   array-block!
    array-stack   array-stack!
    array-decurry array-decurry!
    specialized-array-reshape
    array-ref
    array-set!
    )

  (cond-expand
    (gambit
     (import (gambit)))
    (else
     (import (scheme base))))

  (include "generic-arrays.scm"))
