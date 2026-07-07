package dev.tuist.onceexample

object Core {
    init {
        System.loadLibrary("core")
    }

    external fun greeting(): String
}
