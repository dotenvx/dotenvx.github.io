---
author: "Scott Motte"
title: "Making .env: Post-Quantum Encryption"
excerpt: "Post-quantum encryption is now optionally available in Dotenvx 3.0.0 RC4. Same Dotenvx workflow, with ML-KEM-768."
image: "https://github.com/user-attachments/assets/1ff0779a-8703-4965-a5b4-bfed94274cf6"
---

<a href="https://github.com/user-attachments/assets/1ff0779a-8703-4965-a5b4-bfed94274cf6"><img src="https://github.com/user-attachments/assets/1ff0779a-8703-4965-a5b4-bfed94274cf6" alt="Cover image for Post-Quantum Encryption"></a>

Yesterday the [NSA](https://nsa.gov) issued an advisory to accelerate the transition to post-quantum cryptography. [1]

We are taking this seriously. Two things:

1. **Dotenvx:** This is not an immediate threat to you. Using dotenvx is currently secure, and we continue to use it throughout our own infrastructure and code in its default form (secp256k1 elliptic curve).
2. **Dotenv-Vault:** This is not a threat to .env.vault files which use symmetric AES-256-GCM encryption. [2]

However, this advisory moved up our timeline on providing post-quantum encryption to you, and it's now optionally available via `--algo mlkem768` in [Dotenvx 3.0.0](/blog/2026/11/24/dotenvx-3-0-0-rc0-91x-faster.html) RC4.

```console
$ curl -sfS "https://dotenvx.sh?version=3.0.0-rc8" | sh
$ dotenvx encrypt --algo mlkem768
◈ encrypted .env (j1o +fV) via .env.keys ⛉
```
{: copy="curl -sfS \"https://dotenvx.sh?version=3.0.0-rc8\" | sh
dotenvx encrypt --algo mlkem768"}

That's it. Same Dotenvx workflow.

## Design

Our new key format in Dotenvx 3.0.0 made this possible. It looks like this:

```dotenv
# ◈ encrypted with Dotenvx
DOTENV_PUBLIC_KEY="DOTENV-PUBLIC-KEY-3-SECP256K1-02442373decbfa685d327a14d309ec949763bfa9ea1e150db709968abce6d17606?custody=.env.keys"

# .env
HELLO="DOTENV-CIPHERTEXT-3-SECP256K1-AES256GCM-02442373de-BOz+ELLhS2lXaxjCogNMtCQLUiJYgpI/Z6gQYW1+oCCNhs4ekejBtQ4wYCPbVIzgwepc2LnPQ/FzIuLJfTrfiemXp91RL1ygSsuaWG+qCucqAc8OKmHGoibfRTHwqmKiEDjiekn/"
```

```dotenv
# ⛉ private decryption keys (.env.keys)
DOTENV_PRIVATE_KEY=DOTENV-PRIVATE-KEY-3-SECP256K1-c78599247410b02ad5c6b5e4268cc089a102715ea286ca39cd9a3a1ee876633b
```

Broken down it is this:

```text
DOTENV-PUBLIC-KEY-3-<algorithm>-<public-key>
DOTENV-PRIVATE-KEY-3-<algorithm>-<private-key>
DOTENV-CIPHERTEXT-3-<algorithm>-<cipher>-<key-id>-<encrypted-value>
```

Which we've now extended to post-quantum [ML-KEM](https://en.wikipedia.org/wiki/ML-KEM) keys:

```text
DOTENV-PUBLIC-KEY-3-MLKEM768-<base64-public-key>
DOTENV-PRIVATE-KEY-3-MLKEM768-<base64-seed>
DOTENV-CIPHERTEXT-3-MLKEM768-AES256GCM-<key-id>-<base64-payload>
```

## What's Next

We are watching more of this news unfold and will inform you appropriately. Until then it is back to normal for us getting Dotenvx 3.0.0 out of release candidate and into general release.

---

[1] [NSA advisory — Immediate transition to post-quantum cryptography](https://www.nsa.gov/Press-Room/Press-Releases-Statements/Press-Release-View/Article/4662430/nsa-advises-immediate-transition-to-post-quantum-cryptography-to-protect-nation/)

[2] [NIST — Post-Quantum Cryptography FAQ (symmetric encryption)](https://csrc.nist.gov/Projects/Post-Quantum-Cryptography/faqs)

