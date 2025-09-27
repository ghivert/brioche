import * as $gleam from '../gleam.mjs'
import * as $option from '../../gleam_stdlib/gleam/option.mjs'
import * as fs from 'node:fs'

export async function access(path, mode) {
  try {
    await fs.promises.access(path, mode)
    return new $gleam.Ok()
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function appendFile(path, data) {
  try {
    data = typeof data === 'string' ? data : data.rawBuffer
    await fs.promises.appendFile(path, data)
    return new $gleam.Ok()
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function chmod(path, mode) {
  try {
    await fs.promises.chmod(path, mode)
    return new $gleam.Ok()
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function chown(path, uid, gid) {
  try {
    await fs.promises.chown(path, uid, gid)
    return new $gleam.Ok()
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function copyFile(src, dest, mode) {
  try {
    await fs.promises.copyFile(src, dest, mode)
    return new $gleam.Ok()
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function cp(src, dest, mode, recursive) {
  try {
    await fs.promises.cp(src, dest, { mode, recursive })
    return new $gleam.Ok()
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function exists(path) {
  try {
    const res = await fs.promises.exists(path)
    return new $gleam.Ok(res)
  } catch (error) {
    return new $gleam.Ok(false)
  }
}

export async function glob(pattern, cwd) {
  try {
    const results = []
    const options = { cwd, withFileTypes }
    const globs = fs.promises.glob(pattern, options)
    for await (const entry of globs) results.push(entry)
    const res = $gleam.List.fromArray(results)
    return new $gleam.Ok(res)
  } catch (error) {
    return new $gleam.Error([])
  }
}

export async function lchown(path, uid, gid) {
  try {
    await fs.promises.lchown(path, uid, gid)
    return new $gleam.Ok()
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function link(existingPath, newPath) {
  try {
    await fs.promises.link(existingPath, newPath)
    return new $gleam.Ok()
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function lstat(path) {
  try {
    await fs.promises.lstat(path)
    return new $gleam.Ok()
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function lutimes(path, atime, mtime) {
  try {
    await fs.promises.lutimes(path, atime, mtime)
    return new $gleam.Ok()
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function mkdir(path, mode, recursive) {
  try {
    const dir = await fs.promises.mkdir(path, { mode, recursive })
    if (dir === undefined) {
      const none = new $option.None()
      return new $gleam.Ok(none)
    } else {
      const some = new $option.Some(dir)
      return new $gleam.Ok(some)
    }
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function mkdtemp(prefix) {
  try {
    const dir = await fs.promises.mkdtemp(prefix)
    return new $gleam.Ok(dir)
  } catch (error) {
    return new $gleam.Error()
  }
}

// export async function mkdtempDisposable(prefix) {
//   try {
//     const dir = await fs.promises.mkdtempDisposable(prefix)
//     const { path, remove } = dir
//     return new $gleam.Ok([path, remove])
//   } catch (error) {
//     return new $gleam.Error()
//   }
// }

export async function open(path, flags) {
  try {
    const dir = await fs.promises.open(path, flags)
    return new $gleam.Ok(dir)
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function opendir(path) {
  try {
    const dir = await fs.promises.opendir(path)
    return new $gleam.Ok(dir)
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function readdir(path, recursive) {
  try {
    const options = { recursive, withFileTypes: true }
    const files = await fs.promises.readdir(path, options)
    const res = $gleam.List.fromArray(files)
    return new $gleam.Ok(res)
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function readFile(path) {
  try {
    const res = await fs.promises.readFile(path, 'utf-8')
    return new $gleam.Ok(res)
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function readBinaryFile(path) {
  try {
    const res = await fs.promises.readFile(path)
    const buf = new Uint8Array(res.buffer)
    const f = $gleam.toBitArray(buf)
    return new $gleam.Ok(f)
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function readlink(path) {
  try {
    const res = await fs.promises.readlink(path)
    return new $gleam.Ok(res)
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function realpath(path) {
  try {
    const res = await fs.promises.realpath(path)
    return new $gleam.Ok(res)
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function rename(oldPath, newPath) {
  try {
    await fs.promises.rename(oldPath, newPath)
    return new $gleam.Ok()
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function rm(path, force, recursive) {
  try {
    await fs.promises.rm(path, { force, recursive })
    return new $gleam.Ok()
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function rmdir(path) {
  try {
    await fs.promises.rmdir(path)
    return new $gleam.Ok()
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function stat(path) {
  try {
    const stats = await fs.promises.stat(path)
    return new $gleam.Ok(stats)
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function statfs(path) {
  try {
    const stat = await fs.promises.statfs(path)
    return new $gleam.Ok(stat)
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function symlink(target, path) {
  try {
    await fs.promises.symlink(target, path)
    return new $gleam.Ok()
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function truncate(path, len) {
  try {
    await fs.promises.truncate(path, len)
    return new $gleam.Ok()
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function unlink(path) {
  try {
    await fs.promises.unlink(path)
    return new $gleam.Ok()
  } catch (error) {
    return new $gleam.Error()
  }
}

export async function utimes(path, atime, mtime) {
  try {
    await fs.promises.utimes(path, atime, mtime)
    return new $gleam.Ok()
  } catch (error) {
    return new $gleam.Error()
  }
}

// export async function watch() {
//   try {
//     await fs.promises.watch()
//     return new $gleam.Ok()
//   } catch (error) {
//     return new $gleam.Error()
//   }
// }

export async function writeFile(path, data, flag, mode) {
  try {
    data = typeof data === 'string' ? data : data.rawBuffer
    await fs.promises.writeFile(path, data, { flag, mode })
    return new $gleam.Ok()
  } catch (error) {
    return new $gleam.Error()
  }
}
