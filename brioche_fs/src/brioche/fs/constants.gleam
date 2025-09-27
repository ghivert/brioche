// File Access Constants
/// Constant for fs.access(). File is visible to the calling process.
pub const f_ok: Int = 0

/// Constant for fs.access(). File can be read by the calling process.
pub const r_ok: Int = 4

/// Constant for fs.access(). File can be written by the calling process.
pub const w_ok: Int = 2

/// Constant for fs.access(). File can be executed by the calling process.
pub const x_ok: Int = 1

// File Copy Constants
/// Constant for fs.copy_file(). Flag indicating the destination file should not
/// be overwritten if it already exists.
pub const copyfile_excl: Int = 1

/// Constant for fs.copy_file. copy operation will attempt to create a
/// copy-on-write reflink. If the underlying platform does not support
/// copy-on-write, then a fallback copy mechanism is used.
pub const copyfile_ficlone: Int = 2

/// Constant for fs.copy_file(). Copy operation will attempt to create a
/// copy-on-write reflink. If the underlying platform does not support
/// copy-on-write, then the operation will fail with an error.
pub const copyfile_ficlone_force: Int = 4

// File Open Constants
/// Constant for fs.open(). Flag indicating to open a file for read-only access.
pub const o_rdonly: Int = 0

/// Constant for fs.open(). Flag indicating to open a file for write-only access.
pub const o_wronly: Int = 1

/// Constant for fs.open(). Flag indicating to open a file for read-write access.
pub const o_rdwr: Int = 2

/// Constant for fs.open(). Flag indicating to create the file
/// if it does not already exist.
pub const o_creat: Int = 512

/// Constant for fs.open(). Flag indicating that opening a file should fail
/// if the `o_creat` flag is set and the file already exists.
pub const o_excl: Int = 2048

/// Constant for fs.open(). Flag indicating that if path identifies a terminal
/// device, opening the path shall not cause that terminal to become the
/// controlling terminal for the process (if the process does not already
/// have one).
pub const o_noctty: Int = 131_072

/// Constant for fs.open(). Flag indicating that if the file exists and is a
/// regular file, and the file is opened successfully for write access, its
/// length shall be truncated to zero.
pub const o_trunc: Int = 1024

/// Constant for fs.open(). Flag indicating that data will be appended to the
/// end of the file.
pub const o_append: Int = 8

/// Constant for fs.open(). Flag indicating that the open should fail if the
/// path is not a directory.
pub const o_directory: Int = 1_048_576

// constant for fs.open_int()
// Flag indicating reading accesses to the file system will no longer result in
// an update to the atime information associated with the file.
// This flag is available on Linux operating systems only.
// pub const o_noatime: Int

/// Constant for fs.open(). Flag indicating that the open should fail if the
/// path is a symbolic link.
pub const o_nofollow: Int = 256

/// Constant for fs.open(). Flag indicating that the file is opened for
/// synchronous I/O.
pub const o_sync: Int = 128

/// Constant for fs.open(). Flag indicating that the file is opened for
/// synchronous I/O with write operations waiting for data integrity.
pub const o_dsync: Int = 4_194_304

/// Constant for fs.open(). Flag indicating to open the symbolic link itself
/// rather than the resource it is pointing to.
pub const o_symlink: Int = 2_097_152

// Constant for fs.open(). When set, an attempt will be made to minimize caching
// effects of file I/O.
// pub const o_direct: Int

/// Constant for fs.open(). Flag indicating to open the file in nonblocking mode
/// when possible.
pub const o_nonblock: Int = 4

// File Type Constants
/// Constant for fs.Stats mode property for determining a file's type. Bit mask
/// used to extract the file type code.
pub const s_ifmt: Int = 61_440

/// Constant for fs.Stats mode property for determining a file's type.
/// File type constant for a regular file.
pub const s_ifreg: Int = 32_768

/// Constant for fs.Stats mode property for determining a file's type.
/// File type constant for a directory.
pub const s_ifdir: Int = 16_384

/// Constant for fs.Stats mode property for determining a file's type.
/// File type constant for a character-oriented device file.
pub const s_ifchr: Int = 8192

/// Constant for fs.Stats mode property for determining a file's type.
/// File type constant for a block-oriented device file.
pub const s_ifblk: Int = 24_576

/// Constant for fs.Stats mode property for determining a file's type.
/// File type constant for a FIFO/pipe.
pub const s_ififo: Int = 4096

/// Constant for fs.Stats mode property for determining a file's type.
/// File type constant for a symbolic link.
pub const s_iflnk: Int = 40_960

/// Constant for fs.Stats mode property for determining a file's type.
/// File type constant for a socket.
pub const s_ifsock: Int = 49_152

// File Mode Constants
/// Constant for fs.Stats mode property for determining access permissions
/// for a file. File mode indicating readable, writable and executable by owner.
pub const s_irwxu: Int = 448

/// Constant for fs.Stats mode property for determining access permissions
/// for a file. File mode indicating readable by owner.
pub const s_irusr: Int = 256

/// Constant for fs.Stats mode property for determining access permissions
/// for a file. File mode indicating writable by owner.
pub const s_iwusr: Int = 128

/// Constant for fs.Stats mode property for determining access permissions
/// for a file. File mode indicating executable by owner.
pub const s_ixusr: Int = 64

/// Constant for fs.Stats mode property for determining access permissions
/// for a file. File mode indicating readable, writable and executable by group.
pub const s_irwxg: Int = 56

/// Constant for fs.Stats mode property for determining access permissions
/// for a file. File mode indicating readable by group.
pub const s_irgrp: Int = 32

/// Constant for fs.Stats mode property for determining access permissions
/// for a file. File mode indicating writable by group.
pub const s_iwgrp: Int = 16

/// Constant for fs.Stats mode property for determining access permissions
/// for a file. File mode indicating executable by group.
pub const s_ixgrp: Int = 8

/// Constant for fs.Stats mode property for determining access permissions
/// for a file. File mode indicating readable, writable and executable by others.
pub const s_irwxo: Int = 7

/// Constant for fs.Stats mode property for determining access permissions
/// for a file. File mode indicating readable by others.
pub const s_iroth: Int = 4

/// Constant for fs.Stats mode property for determining access permissions
/// for a file. File mode indicating writable by others.
pub const s_iwoth: Int = 2

/// Constant for fs.Stats mode property for determining access permissions
/// for a file. File mode indicating executable by others.
pub const s_ixoth: Int = 1
// When set, a memory file mapping is used to access the file. This flag
// is available on Windows operating systems only. On other operating systems,
// this flag is ignored.
// pub const uv_fs_o_filemap: Int = 0
