use std::ffi::CString;
use std::os::raw::c_char;

fn greeting() -> String {
    "Hello from the Rust core".to_string()
}

#[no_mangle]
pub extern "C" fn core_greeting() -> *mut c_char {
    CString::new(greeting()).unwrap().into_raw()
}

#[no_mangle]
pub extern "C" fn core_greeting_free(ptr: *mut c_char) {
    if ptr.is_null() {
        return;
    }
    unsafe {
        drop(CString::from_raw(ptr));
    }
}

#[cfg(target_os = "android")]
#[no_mangle]
pub extern "system" fn Java_dev_tuist_onceexample_Core_greeting(
    env: jni::JNIEnv,
    _class: jni::objects::JClass,
) -> jni::sys::jstring {
    env.new_string(greeting())
        .expect("failed to allocate java string")
        .into_raw()
}
