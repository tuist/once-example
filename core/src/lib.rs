use std::os::raw::c_char;

const GREETING: &[u8] = b"Hello from the Rust core\0";

// C entry point, linked into the Apple app.
#[no_mangle]
pub extern "C" fn core_greeting() -> *const c_char {
    GREETING.as_ptr() as *const c_char
}

// JNI entry point, loaded by the Android app. Written by hand so the core
// stays free of Cargo and any crate: `env` is a pointer to the JNI function
// table pointer, and NewStringUTF is entry 167 in that table, so we call it
// straight off `env` instead of pulling in the `jni` crate.
#[cfg(target_os = "android")]
type JniEnv = *mut *const std::os::raw::c_void;

#[cfg(target_os = "android")]
#[no_mangle]
pub extern "system" fn Java_dev_tuist_onceexample_Core_greeting(
    env: JniEnv,
    _class: *const std::os::raw::c_void,
) -> *const std::os::raw::c_void {
    use std::os::raw::c_void;
    unsafe {
        let table = (*env) as *const *const c_void;
        let new_string_utf: extern "system" fn(JniEnv, *const c_char) -> *const c_void =
            std::mem::transmute(*table.add(167));
        new_string_utf(env, GREETING.as_ptr() as *const c_char)
    }
}
