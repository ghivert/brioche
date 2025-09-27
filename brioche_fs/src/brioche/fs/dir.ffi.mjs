import * as $option from '../../../gleam_stdlib/gleam/option.mjs'

export const close = dir => dir.close()
export const path = dir => dir.path
export const read = async dir => {
  const next = await dir.read()
  if (next) {
    return new $option.Some(next)
  } else {
    return new $option.None()
  }
}
