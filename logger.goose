// trace, debug, info, warn, error, and fatal write one line. Each takes
// the text, or a tag and one to four key/value pairs. The file and the
// row default to src_file() and src_line() of the call that leaves them
// out. More than four pairs, and a buffer the caller owns, use
// emit::begin and emit::field. Import sanitize for redaction on its
// own. `goose tests/self_check.goose` checks the line.

import emit;
import levels;
import sanitize;

namespace logger;

fn trace(text: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) { emit::write(levels::Level.Trace, text, file, row); }
fn debug(text: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) { emit::write(levels::Level.Debug, text, file, row); }
fn info(text: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) { emit::write(levels::Level.Info, text, file, row); }
fn warn(text: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) { emit::write(levels::Level.Warn, text, file, row); }
fn error(text: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) { emit::write(levels::Level.Error, text, file, row); }
fn fatal(text: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) { emit::write(levels::Level.Fatal, text, file, row); }

fn body(tag: u8[:], k1: u8[:], v1: u8[:]) -> u8[>..] {
    var out: u8[>..] = [];
    emit::begin(out, tag);
    emit::field(out, k1, v1);
    return out;
}

fn body(tag: u8[:], k1: u8[:], v1: u8[:], k2: u8[:], v2: u8[:]) -> u8[>..] {
    var out: u8[>..] = [];
    emit::begin(out, tag);
    emit::field(out, k1, v1);
    emit::field(out, k2, v2);
    return out;
}

fn body(tag: u8[:], k1: u8[:], v1: u8[:], k2: u8[:], v2: u8[:], k3: u8[:], v3: u8[:]) -> u8[>..] {
    var out: u8[>..] = [];
    emit::begin(out, tag);
    emit::field(out, k1, v1);
    emit::field(out, k2, v2);
    emit::field(out, k3, v3);
    return out;
}

fn body(tag: u8[:], k1: u8[:], v1: u8[:], k2: u8[:], v2: u8[:], k3: u8[:], v3: u8[:], k4: u8[:], v4: u8[:]) -> u8[>..] {
    var out: u8[>..] = [];
    emit::begin(out, tag);
    emit::field(out, k1, v1);
    emit::field(out, k2, v2);
    emit::field(out, k3, v3);
    emit::field(out, k4, v4);
    return out;
}

fn trace(tag: u8[:], k1: u8[:], v1: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) {
    let text = body(tag, k1, v1);
    emit::write(levels::Level.Trace, text, file, row);
}
fn trace(tag: u8[:], k1: u8[:], v1: u8[:], k2: u8[:], v2: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) {
    let text = body(tag, k1, v1, k2, v2);
    emit::write(levels::Level.Trace, text, file, row);
}
fn trace(tag: u8[:], k1: u8[:], v1: u8[:], k2: u8[:], v2: u8[:], k3: u8[:], v3: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) {
    let text = body(tag, k1, v1, k2, v2, k3, v3);
    emit::write(levels::Level.Trace, text, file, row);
}
fn trace(tag: u8[:], k1: u8[:], v1: u8[:], k2: u8[:], v2: u8[:], k3: u8[:], v3: u8[:], k4: u8[:], v4: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) {
    let text = body(tag, k1, v1, k2, v2, k3, v3, k4, v4);
    emit::write(levels::Level.Trace, text, file, row);
}

fn debug(tag: u8[:], k1: u8[:], v1: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) {
    let text = body(tag, k1, v1);
    emit::write(levels::Level.Debug, text, file, row);
}
fn debug(tag: u8[:], k1: u8[:], v1: u8[:], k2: u8[:], v2: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) {
    let text = body(tag, k1, v1, k2, v2);
    emit::write(levels::Level.Debug, text, file, row);
}
fn debug(tag: u8[:], k1: u8[:], v1: u8[:], k2: u8[:], v2: u8[:], k3: u8[:], v3: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) {
    let text = body(tag, k1, v1, k2, v2, k3, v3);
    emit::write(levels::Level.Debug, text, file, row);
}
fn debug(tag: u8[:], k1: u8[:], v1: u8[:], k2: u8[:], v2: u8[:], k3: u8[:], v3: u8[:], k4: u8[:], v4: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) {
    let text = body(tag, k1, v1, k2, v2, k3, v3, k4, v4);
    emit::write(levels::Level.Debug, text, file, row);
}

fn info(tag: u8[:], k1: u8[:], v1: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) {
    let text = body(tag, k1, v1);
    emit::write(levels::Level.Info, text, file, row);
}
fn info(tag: u8[:], k1: u8[:], v1: u8[:], k2: u8[:], v2: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) {
    let text = body(tag, k1, v1, k2, v2);
    emit::write(levels::Level.Info, text, file, row);
}
fn info(tag: u8[:], k1: u8[:], v1: u8[:], k2: u8[:], v2: u8[:], k3: u8[:], v3: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) {
    let text = body(tag, k1, v1, k2, v2, k3, v3);
    emit::write(levels::Level.Info, text, file, row);
}
fn info(tag: u8[:], k1: u8[:], v1: u8[:], k2: u8[:], v2: u8[:], k3: u8[:], v3: u8[:], k4: u8[:], v4: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) {
    let text = body(tag, k1, v1, k2, v2, k3, v3, k4, v4);
    emit::write(levels::Level.Info, text, file, row);
}

fn warn(tag: u8[:], k1: u8[:], v1: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) {
    let text = body(tag, k1, v1);
    emit::write(levels::Level.Warn, text, file, row);
}
fn warn(tag: u8[:], k1: u8[:], v1: u8[:], k2: u8[:], v2: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) {
    let text = body(tag, k1, v1, k2, v2);
    emit::write(levels::Level.Warn, text, file, row);
}
fn warn(tag: u8[:], k1: u8[:], v1: u8[:], k2: u8[:], v2: u8[:], k3: u8[:], v3: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) {
    let text = body(tag, k1, v1, k2, v2, k3, v3);
    emit::write(levels::Level.Warn, text, file, row);
}
fn warn(tag: u8[:], k1: u8[:], v1: u8[:], k2: u8[:], v2: u8[:], k3: u8[:], v3: u8[:], k4: u8[:], v4: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) {
    let text = body(tag, k1, v1, k2, v2, k3, v3, k4, v4);
    emit::write(levels::Level.Warn, text, file, row);
}

fn error(tag: u8[:], k1: u8[:], v1: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) {
    let text = body(tag, k1, v1);
    emit::write(levels::Level.Error, text, file, row);
}
fn error(tag: u8[:], k1: u8[:], v1: u8[:], k2: u8[:], v2: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) {
    let text = body(tag, k1, v1, k2, v2);
    emit::write(levels::Level.Error, text, file, row);
}
fn error(tag: u8[:], k1: u8[:], v1: u8[:], k2: u8[:], v2: u8[:], k3: u8[:], v3: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) {
    let text = body(tag, k1, v1, k2, v2, k3, v3);
    emit::write(levels::Level.Error, text, file, row);
}
fn error(tag: u8[:], k1: u8[:], v1: u8[:], k2: u8[:], v2: u8[:], k3: u8[:], v3: u8[:], k4: u8[:], v4: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) {
    let text = body(tag, k1, v1, k2, v2, k3, v3, k4, v4);
    emit::write(levels::Level.Error, text, file, row);
}

fn fatal(tag: u8[:], k1: u8[:], v1: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) {
    let text = body(tag, k1, v1);
    emit::write(levels::Level.Fatal, text, file, row);
}
fn fatal(tag: u8[:], k1: u8[:], v1: u8[:], k2: u8[:], v2: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) {
    let text = body(tag, k1, v1, k2, v2);
    emit::write(levels::Level.Fatal, text, file, row);
}
fn fatal(tag: u8[:], k1: u8[:], v1: u8[:], k2: u8[:], v2: u8[:], k3: u8[:], v3: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) {
    let text = body(tag, k1, v1, k2, v2, k3, v3);
    emit::write(levels::Level.Fatal, text, file, row);
}
fn fatal(tag: u8[:], k1: u8[:], v1: u8[:], k2: u8[:], v2: u8[:], k3: u8[:], v3: u8[:], k4: u8[:], v4: u8[:], file: u8[:] = src_file(), row: i64 = src_line()) {
    let text = body(tag, k1, v1, k2, v2, k3, v3, k4, v4);
    emit::write(levels::Level.Fatal, text, file, row);
}

fn ::main() {
    print("goose tests/self_check.goose");
}
