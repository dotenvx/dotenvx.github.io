---
title: Encryption Formats
description: "Specifications for Dotenvx Classic and 3 keys and ciphertext, plus the proposed upcoming ML-KEM-768 suite."
permalink: /docs/encryption-formats/
---

Dotenvx has two supported encryption formats: [Classic](#classic) and [3](#3). Each defines a private key, a public key, and a ciphertext envelope. Both use secp256k1 ECIES with HKDF-SHA256 and AES-256-GCM. Format 3 adds explicit version and algorithm identifiers and a recipient key identifier; its binary encryption payload is the same as Classic.

This reference describes the formats implemented by Dotenvx 3. For file usage, see [.env (encrypted)](/docs/encrypted-env-file/) and [.env.keys](/docs/env-keys-file/).

The upcoming [ML-KEM-768 suite](#mlkem768-proposed) is documented separately below as a proposal. Its wire format is not final.

## Classic
{: #classic}

Classic keys are hexadecimal strings without a version or algorithm prefix. Classic ciphertext begins with the case-sensitive prefix `encrypted:`.

### Private key
{: #classic-private-key}

```text
<private_key_hex>
```
{: copy="false"}

The private key is a 32-byte, big-endian secp256k1 scalar encoded as 64 hexadecimal characters, including leading zeroes. It must be in the range `1 <= d < n`, where the curve order `n` is `fffffffffffffffffffffffffffffffebaaedce6af48a03bbfd25e8cd0364141`. Hexadecimal letters may be uppercase or lowercase; generated keys use lowercase.

### Public key
{: #classic-public-key}

```text
<public_key_hex>
```
{: copy="false"}

The public point is `Q = d × G`, where `G` is the secp256k1 generator. Dotenvx derives compressed SEC1 public keys: 33 bytes encoded as 66 hexadecimal characters, starting with `02` or `03` followed by the 32-byte x-coordinate. The prefix selects the even or odd y-coordinate, respectively.

Classic encryption also accepts uncompressed SEC1 keys: 65 bytes encoded as 130 hexadecimal characters, starting with `04` followed by the 32-byte x-coordinate and 32-byte y-coordinate. The underlying ECIES encryptor additionally accepts the legacy 64-byte `x || y` representation without `04`; the public-key validation helper accepts only the compressed and uncompressed SEC1 forms. Public points must be valid secp256k1 points.

### Ciphertext
{: #classic-ciphertext}

```text
encrypted:<base64_payload>
```
{: copy="false"}

The payload uses standard Base64 with the `A–Z`, `a–z`, `0–9`, `+`, and `/` alphabet and `=` padding when needed. It is not Base64url. Decode it to obtain the [binary payload](#binary-payload). The envelope contains no version, algorithm, or recipient key identifier.

### Test vector
{: #classic-test-vector}

These public test keys and ciphertext decrypt to the UTF-8 string `World`. Do not use these private keys for real secrets.

```dotenv
# .env.keys
DOTENV_PRIVATE_KEY="a4547dcd9d3429615a3649bb79e87edb62ee6a74b007075e9141ae44f5fb412c"
```
{: copy="false"}

```dotenv
# .env
DOTENV_PUBLIC_KEY="03da6adce70a0e5b1b518357e8b5ecc9d85e79284908b4a87ed0c9974bcae60fa4"
HELLO="encrypted:BE9Y7LKANx77X1pv1HnEoil93fPa5c9rpL/1ps48uaRT9zM8VR6mHx9yM+HktKdsPGIZELuZ7rr2mn1gScsmWitppAgE/1lVprNYBCqiYeaTcKXjDUXU5LfsEsflnAsDhT/kWG1l"
```
{: copy="false"}

## 3
{: #3}

Format 3 uses explicit, case-sensitive prefixes. The supported algorithm combination is `SECP256K1` with `AES256GCM`.

### Private key
{: #format-3-private-key}

```text
DOTENV-PRIVATE-KEY-3-SECP256K1-<private_key_hex>
```
{: copy="false"}

The suffix has the same 32-byte scalar encoding and validity requirements as a [Classic private key](#classic-private-key): exactly 64 hexadecimal characters. The prefix is part of the serialized key.

### Public key
{: #format-3-public-key}

```text
DOTENV-PUBLIC-KEY-3-SECP256K1-<compressed_public_key_hex>
```
{: copy="false"}

The suffix is a compressed SEC1 secp256k1 point: 33 bytes encoded as 66 hexadecimal characters beginning with `02` or `03`. Derivation from a format 3 private key produces this prefixed, compressed form. Format 3 encryption requires the compressed form, even though the public-key validation helper also recognizes prefixed uncompressed SEC1 keys.

A public key can carry an optional custody hint:

```text
DOTENV-PUBLIC-KEY-3-SECP256K1-<compressed_public_key_hex>?custody=<provider>
```
{: copy="false"}

For example, `?custody=.env.keys` identifies local file custody. The query begins at the first `?`; fields are separated by `&`. The current parser reads the first `custody=` field literally, without URL decoding. The entire query is removed before encryption or key identification. It describes key custody and does not change the cryptographic identity or the ciphertext. Private keys and ciphertext do not carry this query suffix.

### Ciphertext
{: #format-3-ciphertext}

```text
DOTENV-CIPHERTEXT-3-SECP256K1-AES256GCM-<kid>-<base64_payload>
```
{: copy="false"}

| Field | Encoding and meaning |
| --- | --- |
| `DOTENV-CIPHERTEXT` | Ciphertext marker. |
| `3` | Format version. |
| `SECP256K1` | Curve used by ECIES. |
| `AES256GCM` | Authenticated symmetric encryption algorithm. |
| `kid` | First 10 hexadecimal characters of the recipient's compressed public-key hex, excluding the public-key prefix and any query. |
| `base64_payload` | Standard, padded Base64 of the shared [binary payload](#binary-payload), using the same encoding as Classic. |

The key identifier is a public-key prefix, not a hash or a unique identifier. It includes the `02` or `03` point prefix. For the public key below, it is `03da6adce7`. Generated keys produce lowercase identifiers; decryption compares identifiers without regard to hex letter case.

Before decrypting, Dotenvx requires a format 3 private key, derives its compressed public key, and checks the key identifier. A matching identifier alone does not establish a matching key; AES-GCM authentication must also succeed.

### Test vector
{: #format-3-test-vector}

This vector uses the same scalar, public point, and binary payload as the Classic vector. It decrypts to `World`.

```dotenv
# .env.keys
DOTENV_PRIVATE_KEY="DOTENV-PRIVATE-KEY-3-SECP256K1-a4547dcd9d3429615a3649bb79e87edb62ee6a74b007075e9141ae44f5fb412c"
```
{: copy="false"}

```dotenv
# .env
DOTENV_PUBLIC_KEY="DOTENV-PUBLIC-KEY-3-SECP256K1-03da6adce70a0e5b1b518357e8b5ecc9d85e79284908b4a87ed0c9974bcae60fa4"
HELLO="DOTENV-CIPHERTEXT-3-SECP256K1-AES256GCM-03da6adce7-BE9Y7LKANx77X1pv1HnEoil93fPa5c9rpL/1ps48uaRT9zM8VR6mHx9yM+HktKdsPGIZELuZ7rr2mn1gScsmWitppAgE/1lVprNYBCqiYeaTcKXjDUXU5LfsEsflnAsDhT/kWG1l"
```
{: copy="false"}

## Binary payload
{: #binary-payload}

Both envelopes Base64-encode the following concatenation. Offsets are zero-based; ranges include the first byte and exclude the last.

```text
ephemeral_public_key || nonce || authentication_tag || ciphertext
```
{: copy="false"}

| Byte range | Length | Contents |
| --- | --- | --- |
| `[0, 65)` | 65 bytes | Uncompressed SEC1 ephemeral public key: `04 || x || y`. |
| `[65, 81)` | 16 bytes | AES-GCM nonce. |
| `[81, 97)` | 16 bytes | AES-GCM authentication tag. |
| `[97, end)` | Plaintext UTF-8 byte length | Encrypted bytes. |

The payload overhead is 97 bytes before Base64 encoding and the text envelope. An empty plaintext still has a 97-byte payload. The ephemeral public key is uncompressed even when the recipient's public key is compressed. The tag precedes the ciphertext; libraries that return `ciphertext || tag` need to rearrange those fields.

The test vectors above decode into these fields, shown as hex:

```text
ephemeral_public_key = 044f58ecb280371efb5f5a6fd479c4a2297dddf3dae5cf6ba4bff5a6ce3cb9a453f7333c551ea61f1f7233e1e4b4a76c3c621910bb99eebaf69a7d6049cb265a2b
nonce                = 69a40804ff5955a6b358042aa261e693
authentication_tag   = 70a5e30d45d4e4b7ec12c7e59c0b0385
ciphertext           = 3fe4586d65
```
{: copy="false"}

## Encryption and decryption
{: #encryption-and-decryption}

Both formats use the following ECIES construction. `||` means byte concatenation, and `SEC1_uncompressed` encodes a point as `04 || x || y`, with each coordinate occupying 32 big-endian bytes.

1. Encode the plaintext string as UTF-8.
2. Generate a fresh random valid secp256k1 ephemeral private scalar `r` and its public point `R = r × G`.
3. Compute the shared point `S = r × Q`, where `Q` is the recipient's public point.
4. Set the HKDF input key material to `SEC1_uncompressed(R) || SEC1_uncompressed(S)` (130 bytes). This uses the full shared point, including y, rather than only the ECDH x-coordinate.
5. Derive a 32-byte AES key using HKDF-SHA256 with no supplied salt and empty `info`. Under HKDF, the absent salt is equivalent to 32 zero bytes.
6. Generate a fresh random 16-byte nonce. Encrypt with AES-256-GCM using that nonce, a 16-byte tag, and empty additional authenticated data (AAD).
7. Concatenate the fields in the [binary payload](#binary-payload) order, encode with standard Base64, and add the appropriate text envelope.

To decrypt, parse the envelope, decode Base64, validate the ephemeral public point, and compute `S = d × R` using the recipient's private scalar. Derive the same AES key and authenticate/decrypt using the stored nonce and tag. Return the plaintext only after authentication succeeds and its bytes decode as UTF-8.

For both test vectors, the derived AES key is:

```text
95953aaa59bd634497ae9be44aa08ca727f5761d5c0bd2c5b19074f5f5f1c481
```
{: copy="false"}

Encryption is randomized: encrypting the same string for the same recipient produces different ciphertexts. The text envelope, key identifier, custody query, and .env variable name are not supplied as AAD. The AES-GCM tag authenticates the encrypted message; it does not authenticate those surrounding fields or identify a sender.

## Format selection and validation
{: #format-selection-and-validation}

Newly generated keypairs use format 3. Encryption selects its output envelope from the public key: a format 3 public key produces format 3 ciphertext, and a raw hexadecimal Classic public key produces Classic ciphertext.

Decryption expects the matching serialization: Classic ciphertext takes a raw hexadecimal private key, while format 3 ciphertext takes a `DOTENV-PRIVATE-KEY-3-SECP256K1-` private key. The current API does not automatically strip or add key prefixes to cross between formats. Both formats use the same cryptography, but changing a version label is not key rotation.

Dotenvx recognizes any value starting with `encrypted:` or `DOTENV-CIPHERTEXT-` as encrypted, even when malformed. Recognition alone does not validate the ciphertext. Unknown versions or algorithm labels under `DOTENV-CIPHERTEXT-` fail decryption; they are not treated as plaintext. Values without either prefix pass through the primitive decrypt function unchanged.

A missing private key, an invalid scalar or point, malformed Base64 or payload, a mismatched key identifier, failed authentication, or invalid plaintext UTF-8 causes decryption to fail.

## Storage in .env files
{: #storage-in-env-files}

The encryption format describes the serialized key and ciphertext values. The surrounding file remains the ordinary [.env format](/docs/env-file/). Store the public key in `DOTENV_PUBLIC_KEY`, ciphertext in each encrypted variable's value, and the private key separately as `DOTENV_PRIVATE_KEY`, for example in [.env.keys](/docs/env-keys-file/).

For environment-specific files, use the corresponding suffix on the key variable names: `.env.production` uses `DOTENV_PUBLIC_KEY_PRODUCTION` and `DOTENV_PRIVATE_KEY_PRODUCTION`. These variable names and file conventions do not change the serialized encryption format.

## ML-KEM-768 — proposed
{: #mlkem768-proposed}

**Upcoming proposal.** This section records the agreed envelope, encoding, key identifier, cryptography, and CLI-selection decisions for a planned post-quantum suite. It is not a statement of currently available support. Envelope-header authentication through additional authenticated data (AAD) remains an open design decision.

Dotenvx’s upcoming post-quantum encryption suite uses `ecies-post-quantum`: **ML-KEM-768 to establish an encryption key** and **AES-256-GCM to encrypt and authenticate each environment variable value**, with a 16-byte nonce and a 16-byte authentication tag.

It is a standalone post-quantum suite. It does not combine ML-KEM with secp256k1.

The proposed envelope identifies the format version and algorithms explicitly:

```text
DOTENV-PUBLIC-KEY-3-MLKEM768-<base64-public-key>
DOTENV-PRIVATE-KEY-3-MLKEM768-<base64-seed>
DOTENV-CIPHERTEXT-3-MLKEM768-AES256GCM-<kid>-<base64-payload>
```
{: copy="false"}

### Encoding
{: #mlkem768-encoding}

All three ML-KEM envelope payloads use **canonical standard Base64 (RFC 4648)**: the `A–Z`, `a–z`, `0–9`, `+`, and `/` alphabet, required `=` padding where applicable, and no whitespace. This is not Base64url. Canonical encoding uses zero-valued unused pad bits.

| Envelope | Bytes encoded as Base64 |
| --- | --- |
| Public key | The complete 1,184-byte ML-KEM-768 encapsulation key. |
| Private key | The 64-byte seed, not the 2,400-byte expanded private key. |
| Ciphertext | The library’s complete binary payload, unchanged. |

### Public and private keys
{: #mlkem768-keys}

The public key contains the ML-KEM-768 encapsulation key. It can be shared and committed alongside encrypted environment variables.

The private-key envelope stores a **64-byte seed**. Dotenvx deterministically expands this seed into the full ML-KEM private key when loading it. The seed is sufficient to decrypt and must be protected as private-key material.

There is no `-SEED` suffix: the format specification defines the seed representation. The private-key payload is the canonical Base64 encoding of the seed.

```dotenv
# .env
DOTENV_PUBLIC_KEY="DOTENV-PUBLIC-KEY-3-MLKEM768-<base64-public-key>"
```
{: copy="false"}

Stored separately, for example in .env.keys:

```dotenv
# .env.keys
DOTENV_PRIVATE_KEY="DOTENV-PRIVATE-KEY-3-MLKEM768-<base64-seed>"
```
{: copy="false"}

### Recipient key identifier
{: #mlkem768-kid}

`<kid>` is the **first 10 characters of the canonical Base64 public-key payload**. Exclude the `DOTENV-PUBLIC-KEY-3-MLKEM768-` envelope prefix and any custody hints before selecting those characters.

Preserve case: Base64 key identifiers are **case-sensitive**. The identifier is not a hash of the public key, and it is not extended to 32 characters.

The KID is a recipient lookup hint, not a unique identity or an authentication check. Matching a KID does not establish that a key is the correct recipient key; authenticated decryption must still succeed.

### Encrypted values
{: #mlkem768-values}

Each encryption produces a fresh ML-KEM encapsulation and shared secret. The selected `ecies-post-quantum` construction uses that 32-byte shared secret directly as the AES-256-GCM key.

Base64-encode the library’s payload unchanged. Its binary layout is:

```text
ML-KEM encapsulation ciphertext
  || 16-byte nonce
  || 16-byte authentication tag
  || encrypted value
```
{: copy="false"}

The AES key is not stored in the payload. The recipient’s private key recovers it through ML-KEM decapsulation.

```dotenv
HELLO="DOTENV-CIPHERTEXT-3-MLKEM768-AES256GCM-<kid>-<base64-payload>"
```
{: copy="false"}

`AES256GCM` denotes AES-256-GCM with the suite’s fixed 16-byte nonce and 16-byte tag, matching the nonce and tag lengths of Dotenvx’s existing secp256k1 suite. Keep the algorithm name `AES256GCM`; do not add a `16` suffix.

Whether envelope metadata is authenticated through AAD is still open. The agreed payload layout does not settle that question.

### Sizes
{: #mlkem768-sizes}

| Component | Raw size | Envelope representation |
| --- | ---: | --- |
| Public key | 1,184 bytes | 1,580 Base64 characters, including one `=`. |
| Stored private seed | 64 bytes | 88 Base64 characters, including two `=` characters. |
| Expanded private key | 2,400 bytes | Derived from the seed; not serialized in the envelope. |
| Ciphertext overhead per value | 1,120 bytes | Included in the complete payload before Base64 encoding. |

The overhead consists of a 1,088-byte ML-KEM encapsulation ciphertext, a 16-byte nonce, and a 16-byte authentication tag.

Encrypting `World`, a five-byte UTF-8 value, produces **1,125 payload bytes**, or **1,500 Base64 characters**, before the envelope prefix and key identifier. That payload needs no padding because its byte length is divisible by three.

### Compatibility and migration
{: #mlkem768-migration}

The existing secp256k1 envelopes retain their meaning and encoding: private key hexadecimal, public key hexadecimal, and ciphertext payload Base64. Their existing KID rule remains unchanged. In particular, the [format 3 secp256k1 KID](#format-3-ciphertext) remains the first 10 hexadecimal characters of the compressed public key, with its existing case-insensitive comparison. The ML-KEM suite instead uses Base64 for all three payloads and case-sensitive Base64 KIDs.

Moving to ML-KEM requires generating a new keypair and actually re-encrypting values; changing an envelope prefix alone does not convert existing encryption.

Previously committed ciphertext remains protected by its original algorithm.

### Armor Enclaved provisioning (rc4)
{: #mlkem768-armor-enclave}

ML-KEM-768 is not limited to local .env.keys custody. Support for the Armor **Enclaved** provisioning flow is targeted for the CLI and Node **3.0.0-rc4** releases; these client changes are not included in **3.0.0-rc3**.

In this flow, the client sends the selected algorithm to Armor when requesting a keypair for the chosen platform. It checks the returned public key’s declared algorithm and rejects a different algorithm with `ALGORITHM_MISMATCH` before encrypting the file.

Enclaved provisioning places the private key in the selected platform’s secret store and returns the public key for local encryption. The running app then decrypts locally using its platform-provided private key. This is distinct from Armor’s server-side decryption feature and does not imply that every remote or native custody path supports new ML-KEM keys.

See [ML-KEM-768 with Armor](/docs/custody/armor/#mlkem768-enclaved-keys) and the [Heroku Enclaved walkthrough](/docs/custody/armor/heroku/#mlkem768-enclaved-keys). Existing secp256k1 flows and the requirement to re-encrypt when changing algorithms remain unchanged.

### Open decisions
{: #mlkem768-open-decisions}

Encoding, KID derivation and length, payload layout, algorithm names, and the CLI-selection flag above are agreed decisions within this proposed/upcoming format.

**Remaining open question:** whether envelope-header metadata is authenticated as additional authenticated data (AAD), and, if so, which bytes are included. Do not assume either that the headers are authenticated or that they are excluded.

### Proposed CLI selection
{: #mlkem768-cli}

The agreed algorithm-selection flag is **`--algo`**. The proposed key-generation usage is:

```text
dotenvx keypair --algo mlkem768
```
{: copy="false"}

Keep algorithm selection separate from envelope-format selection: `--algo mlkem768` selects the cryptography, while `--format 3` selects its representation. Encryption would then follow the public key’s declared algorithm. The flag choice is agreed for this proposal; the example does not claim currently available CLI support.
