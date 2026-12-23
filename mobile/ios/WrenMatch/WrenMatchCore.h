// MusicCraft's library (crates/ffi): one call, JSON in and JSON out. See docs/mobile.md.
#pragma once

// Runs one request. The answer is never null and goes back to wrenmatch_free once.
char *wrenmatch_call(const char *request);

void wrenmatch_free(char *answer);
