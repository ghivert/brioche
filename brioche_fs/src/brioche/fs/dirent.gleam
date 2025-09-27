/// A representation of a directory entry, which can be a file or a subdirectory
/// within the directory, as returned by reading from a `Dir`. The directory
/// entry is a combination of the file name and file type pairs.
pub type Dirent

/// Returns `True` if the `Dirent` object describes a block device.
@external(javascript, "./dirent.ffi.mjs", "isBlockDevice")
pub fn is_block_device(dirent: Dirent) -> Bool

/// Returns `True` if the `Dirent` object describes a character device.
@external(javascript, "./dirent.ffi.mjs", "isCharacterDevice")
pub fn is_character_device(dirent: Dirent) -> Bool

/// Returns `True` if the `Dirent` object describes a file system directory.
@external(javascript, "./dirent.ffi.mjs", "isDirectory")
pub fn is_directory(dirent: Dirent) -> Bool

/// Returns `True` if the `Dirent` object describes a first-in-first-out (FIFO) pipe.
@external(javascript, "./dirent.ffi.mjs", "isFIFO")
pub fn is_fifo(dirent: Dirent) -> Bool

/// Returns `True` if the `Dirent` object describes a regular file.
@external(javascript, "./dirent.ffi.mjs", "isFile")
pub fn is_file(dirent: Dirent) -> Bool

/// Returns `True` if the `Dirent` object describes a socket.
@external(javascript, "./dirent.ffi.mjs", "isSocket")
pub fn is_socket(dirent: Dirent) -> Bool

/// Returns `True` if the `Dirent` object describes a symbolic link.
@external(javascript, "./dirent.ffi.mjs", "isSymbolicLink")
pub fn is_symbolic_link(dirent: Dirent) -> Bool

/// The file name that this `Dirent` object refers to. The type of this value
/// is determined by the `encoding` passed to `fs.readdir()`.
@external(javascript, "./dirent.ffi.mjs", "name")
pub fn name(dirent: Dirent) -> String

/// The path to the parent directory of the file this `Dirent` object refers to.
@external(javascript, "./dirent.ffi.mjs", "parentPath")
pub fn parent_path(dirent: Dirent) -> String
