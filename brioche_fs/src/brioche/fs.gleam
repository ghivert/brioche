import brioche/fs/dir.{type Dir}
import brioche/fs/dirent.{type Dirent}
import brioche/fs/file_handle.{type FileHandle}
import brioche/fs/stat_fs.{type StatFs}
import brioche/fs/stats.{type Stats}
import gleam/javascript/promise.{type Promise}
import gleam/option.{type Option}

/// Tests a user's permissions for the file or directory specified by `path`.
/// The `mode` argument is an integer that specifies the accessibility checks
/// to be performed. `mode` should be either the value `constants.f_ok` or a
/// mask consisting of the bitwise OR of any of `constants.r_ok`,
/// `constants.w_ok`, and `constants.x_ok`.
/// Check [File access constants](https://nodejs.org/api/fs.html#file-access-constants)
/// for possible values of `mode`.
///
/// If the accessibility check is successful, the promise is fulfilled with no
/// value. If any of the accessibility checks fail, an Error is returned.
@external(javascript, "./fs.ffi.mjs", "access")
pub fn access(path path: String, mode mode: Int) -> Promise(Result(Nil, Nil))

/// Asynchronously append data to a file, creating the file if it does not yet exist.
@external(javascript, "./fs.ffi.mjs", "appendFile")
pub fn append_file(
  path path: String,
  data data: String,
) -> Promise(Result(Nil, Nil))

/// Asynchronously append data to a file, creating the file if it does not yet exist.
@external(javascript, "./fs.ffi.mjs", "appendFile")
pub fn append_binary(
  path path: String,
  data data: BitArray,
) -> Promise(Result(Nil, Nil))

/// Changes the permissions of a file.
@external(javascript, "./fs.ffi.mjs", "chmod")
pub fn chmod(path path: String, mode mode: Int) -> Promise(Result(Nil, Nil))

/// Changes the ownership of a file.
@external(javascript, "./fs.ffi.mjs", "chown")
pub fn chown(
  path path: String,
  uid uid: Int,
  gid gid: Int,
) -> Promise(Result(Nil, Nil))

/// Asynchronously copies `src` to `dest`. By default, `dest` is overwritten
/// if it already exists.
///
/// No guarantees are made about the atomicity of the copy operation. If an
/// error occurs after the destination file has been opened for writing, an
/// attempt will be made to remove the destination.
@external(javascript, "./fs.ffi.mjs", "copyFile")
pub fn copy_file(
  src src: String,
  dest dest: String,
  mode mode: Int,
) -> Promise(Result(Nil, Nil))

/// Asynchronously copies the entire directory structure from `src` to `dest`,
/// including subdirectories and files.
///
/// When copying a directory to another directory, globs are not supported and
/// behavior is similar to `cp dir1/ dir2/`.
@external(javascript, "./fs.ffi.mjs", "cp")
pub fn cp(
  src src: String,
  dest dest: String,
  mode mode: Int,
  recursive recursive: Bool,
) -> Promise(Result(Nil, Nil))

/// Test whether or not the element at the given path exists by checking with
/// the file system.
///
/// If path is a symbolic link, it is followed. Thus, if path exists but points
/// to a non-existent element, the callback will receive the value false.
///
/// Using `fs.exists()` to check for the existence of a file before calling
/// `fs.open()`, `fs.read_file()`, or `fs.write_file()` is not recommended.
/// Doing so introduces a race condition, since other processes may change the
/// file's state between the two calls. Instead, user code should
/// open/read/write the file directly and handle the error raised if the
/// file does not exist.
@external(javascript, "./fs.ffi.mjs", "exists")
pub fn exists(path: String) -> Promise(Bool)

@external(javascript, "./fs.ffi.mjs", "glob")
pub fn glob(pattern: String, cwd: String) -> Promise(List(Dirent))

/// Changes the ownership on a symbolic link.
@external(javascript, "./fs.ffi.mjs", "lchown")
pub fn lchown(
  path path: String,
  uid uid: Int,
  gid gid: Int,
) -> Promise(Result(Nil, Nil))

/// Creates a new link from the `existing_path` to the `new_path`. \
/// See the POSIX [`link(2)`](http://man7.org/linux/man-pages/man2/link.2.html)
/// documentation for more detail.
@external(javascript, "./fs.ffi.mjs", "link")
pub fn link(
  existing_path existing_path: String,
  new_path new_path: String,
) -> Promise(Result(Nil, Nil))

/// Equivalent to `fs.stat()` unless path refers to a symbolic link, in which
/// case the link itself is stat-ed, not the file that it refers to. \
/// Refer to the POSIX [`lstat(2)`](http://man7.org/linux/man-pages/man2/lstat.2.html)
/// document for more detail.
@external(javascript, "./fs.ffi.mjs", "lstat")
pub fn lstat(path path: String) -> Promise(Result(Stats, Nil))

/// Changes the access and modification times of a file in the same way as
/// `fs.utimes()`, with the difference that if the path refers to a symbolic
/// link, then the link is not dereferenced: instead, the timestamps of the
/// symbolic link itself are changed.
@external(javascript, "./fs.ffi.mjs", "lutimes")
pub fn lutimes(
  path path: String,
  atime atime: Int,
  mtime mtime: Int,
) -> Promise(Result(Nil, Nil))

/// Creates a directory with a `mode` property and a `recursive` property
/// indicating whether parent directories should be created. Calling
/// `fs.mkdir()` when path is a directory that exists results in a rejection
/// only when recursive is false.
@external(javascript, "./fs.ffi.mjs", "mkdir")
pub fn mkdir(
  path path: String,
  mode mode: Int,
  recursive recursive: Bool,
) -> Promise(Result(Option(String), Nil))

/// Creates a unique temporary directory. A unique directory name is generated
/// by appending six random characters to the end of the provided `prefix`.
/// Due to platform inconsistencies, avoid trailing `X` characters in `prefix`.
/// Some platforms, notably the BSDs, can return more than six random characters,
/// and replace trailing `X` characters in `prefix` with random characters.
///
/// Returns a string containing the file system path of the newly created
/// temporary directory.
@external(javascript, "./fs.ffi.mjs", "mkdtemp")
pub fn mkdtemp(prefix prefix: String) -> Promise(Result(String, Nil))

/// Opens a `FileHandle` with its [flag](https://nodejs.org/api/fs.html#file-system-flags).
///
/// Refer to the POSIX [`open(2)`](http://man7.org/linux/man-pages/man2/open.2.html)
/// documentation for more detail.
///
/// Some characters (`< > : " / \ | ? *`) are reserved under Windows as
/// documented by [Naming Files, Paths, and Namespaces](https://docs.microsoft.com/en-us/windows/desktop/FileIO/naming-a-file).
/// Under NTFS, if the filename contains a colon, Node.js will open a file
/// system stream, as described by this
/// [MSDN page](https://docs.microsoft.com/en-us/windows/desktop/FileIO/using-streams).
@external(javascript, "./fs.ffi.mjs", "open")
pub fn open(
  path path: String,
  flags flags: String,
) -> Promise(Result(FileHandle, Nil))

/// Asynchronously open a directory for iterative scanning.
/// See the POSIX [`opendir(3)`](http://man7.org/linux/man-pages/man3/opendir.3.html)
/// documentation for more detail.
///
/// Creates a `Dir`, which contains all further functions for reading from and
/// cleaning up the directory.
///
/// The `encoding` option sets the encoding for the `path` while opening the
/// directory and subsequent read operations.
@external(javascript, "./fs.ffi.mjs", "opendir")
pub fn opendir(path path: String) -> Promise(Result(Dir, Nil))

/// Reads the contents of a directory, excluding `"."` and `".."`.
/// In recursive mode, it will list all files, sub files, and directories.
@external(javascript, "./fs.ffi.mjs", "readdir")
pub fn readdir(
  path path: String,
  recursive recursive: Bool,
) -> Promise(Result(List(Dirent), Nil))

/// Asynchronously reads the entire contents of a file as string encoded in UTF-8.
///
/// When the path is a directory, the behavior of `fs.read_file()` is
/// platform-specific. On macOS, Linux, and Windows, an error will be returned.
/// On FreeBSD, a representation of the directory's contents will be returned.
@external(javascript, "./fs.ffi.mjs", "readFile")
pub fn read_file(path path: String) -> Promise(Result(String, Nil))

/// Asynchronously reads the entire contents of a file as a buffer.
///
/// When the path is a directory, the behavior of `fs.read_file()` is
/// platform-specific. On macOS, Linux, and Windows, an error will be returned.
/// On FreeBSD, a representation of the directory's contents will be returned.
@external(javascript, "./fs.ffi.mjs", "readBinaryFile")
pub fn read_binary_file(path path: String) -> Promise(Result(BitArray, Nil))

/// Reads the contents of the symbolic link referred to by path.
/// See the POSIX [`readlink(2)`](https://man7.org/linux/man-pages/man2/readlink.2.html)
/// documentation for more detail. The promise is fulfilled with the
/// `link_string` upon success.
@external(javascript, "./fs.ffi.mjs", "readlink")
pub fn readlink(path path: String) -> Promise(Result(String, Nil))

/// Determines the actual location of `path`.
@external(javascript, "./fs.ffi.mjs", "realpath")
pub fn realpath(path path: String) -> Promise(Result(String, Nil))

/// Renames `old_path` to `new_path`.
@external(javascript, "./fs.ffi.mjs", "rename")
pub fn rename(
  old_path old_path: String,
  new_path new_path: String,
) -> Promise(Result(Nil, Nil))

/// Removes files and directories (modeled on the standard POSIX `rm` utility).
@external(javascript, "./fs.ffi.mjs", "rm")
pub fn rm(
  path path: String,
  force force: Bool,
  recursive recursive: Bool,
) -> Promise(Result(Nil, Nil))

/// Removes the directory identified by `path`.\
/// Using `fs.rmdir()` on a file (not a directory) results in an error.
@external(javascript, "./fs.ffi.mjs", "rmdir")
pub fn rmdir(path path: String) -> Promise(Result(Nil, Nil))

@external(javascript, "./fs.ffi.mjs", "stat")
pub fn stat(path path: String) -> Promise(Result(Stats, Nil))

@external(javascript, "./fs.ffi.mjs", "statfs")
pub fn statfs(path path: String) -> Promise(Result(StatFs, Nil))

/// Creates a symbolic link.
@external(javascript, "./fs.ffi.mjs", "symlink")
pub fn symlink(
  target target: String,
  path path: String,
) -> Promise(Result(Nil, Nil))

/// Truncates (shortens or extends the length) of the content at `path`
/// to `to` bytes.
@external(javascript, "./fs.ffi.mjs", "truncate")
pub fn truncate(path path: String, to to: Int) -> Promise(Result(Nil, Nil))

/// If `path` refers to a symbolic link, then the link is removed without
/// affecting the file or directory to which that link refers. If the `path`
/// refers to a file path that is not a symbolic link, the file is deleted.
/// See the POSIX [`unlink(2)`](http://man7.org/linux/man-pages/man2/unlink.2.html)
/// documentation for more detail.
@external(javascript, "./fs.ffi.mjs", "unlink")
pub fn unlink(path path: String) -> Promise(Result(Nil, Nil))

/// Change the file system timestamps of the object referenced by path. \
/// The `atime` and `mtime` arguments should be Unix epoch time.
@external(javascript, "./fs.ffi.mjs", "utimes")
pub fn utimes(
  path path: String,
  atime atime: Int,
  mtime mtime: Int,
) -> Promise(Result(Nil, Nil))

// @external(javascript, "./fs.ffi.mjs", "watch")
// pub fn watch() -> Promise(Result(Nil, Nil))

/// Asynchronously writes data to a file, replacing the file if it already
/// exists.
@external(javascript, "./fs.ffi.mjs", "writeFile")
pub fn write_file(
  path path: String,
  data data: String,
  flag flag: String,
  mode mode: Int,
) -> Promise(Result(Nil, Nil))
