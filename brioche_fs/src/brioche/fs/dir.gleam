import brioche/fs/dirent.{type Dirent}
import gleam/javascript/promise.{type Promise}
import gleam/option.{type Option}

/// A class representing a directory stream.
pub type Dir

/// Asynchronously close the directory's underlying resource handle.
/// Subsequent reads will result in errors.
///
/// A promise is returned that will be fulfilled after the resource has been closed.
@external(javascript, "./dir.ffi.mjs", "close")
pub fn close(dir: Dir) -> Promise(Nil)

/// The read-only path of this directory as was provided to `fs.opendir()`,
/// or `fs.opendir()`.
@external(javascript, "./dir.ffi.mjs", "path")
pub fn path(dir: Dir) -> String

/// Asynchronously read the next directory entry via
/// [`readdir(3)`](http://man7.org/linux/man-pages/man3/readdir.3.html) as a
/// `Dirent`.
///
/// A promise is returned that will be fulfilled with an `Some(Dirent)`, or
/// `None` if there are no more directory entries to read.
///
/// Directory entries returned by this function are in no particular order as
/// provided by the operating system's underlying directory mechanisms. Entries
/// added or removed while iterating over the directory might not be included
/// in the iteration results.
@external(javascript, "./dir.ffi.mjs", "read")
pub fn read(dir: Dir) -> Promise(Option(Dirent))
