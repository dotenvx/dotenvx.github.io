---
title: Python
description: Load encrypted environment values with the Python SDK.
permalink: "/docs/sdk/python/"
icon: python
---

## Packages

<div class="design-list">
<ul class="design-list-items">
<li>
<a class="design-link" href="https://pypi.org/project/python-dotenvx/" target="_blank" rel="noopener noreferrer">python-dotenvx</a>
<span class="design-list-meta">PyPI</span>
</li>
</ul>
</div>

## Install

```console
$ pip install python-dotenvx
```
{: copy="pip install python-dotenvx"}

## Usage

```python
from dotenvx import load_dotenv

load_dotenv()
```
{: copy="false"}

See the [Python](/docs/python/), [Flask](/docs/flask/), or [uv](/docs/uv/) quickstart for a full walkthrough.
## Reference

- [load_dotenv](/docs/sdk/python/load-dotenv/)
- [load_dotenvx](/docs/sdk/python/load-dotenvx/)
- [dotenv_values](/docs/sdk/python/dotenv-values/)
- [find_dotenv](/docs/sdk/python/find-dotenv/)

Stored-key custody uses a compatible Dotenvx CLI with sdk and the required provider feature on PATH. Matching environment keys and local .env.keys do not require remote custody.

The [python-dotenvx 3.1.7 release](https://pypi.org/project/python-dotenvx/3.1.7/) exports four functions. Run each example in a fresh Python process in an empty project directory.

## load_dotenv

Load values into os.environ. The return value is True if the resolved values dictionary is nonempty. Existing environment values win by default. Pass override=True to replace them.

```python
import os
from io import StringIO
from dotenvx import load_dotenv

os.environ["DEMO_COLOR"] = "green"
loaded = load_dotenv(stream=StringIO("DEMO_COLOR=blue"), override=True)
print(loaded, os.environ["DEMO_COLOR"])  # True blue
```

### Loader parameters

| Parameter | Accepted by | Meaning |
| --- | --- | --- |
| dotenv_path=None | All three loaders | A string or path-like object, or a sequence of paths. With no explicit source the loader uses its file discovery rules. |
| stream=None | load_dotenv, dotenv_values | Read a text stream instead of the file paths. |
| override=False | load_dotenv, load_dotenvx | Allow incoming values to replace existing environment values when True. |
| strict=False | All three loaders | Raise RuntimeError for strict diagnostics. Otherwise diagnostics can be written to stderr. |
| ignore=() | All three loaders | A diagnostic code or iterable of codes to suppress, such as "MISSING_ENV_FILE". |
| convention=None | All three loaders | Choose a file-loading convention, such as "nextjs". |
| key_files=None | All three loaders | A path or sequence of paths to private-key files used for decryption. The loader also checks for adjacent key files. |
| resolve_references=False | All three loaders | Opt in to resolution of supported secret references. |

The two functions that update os.environ also install policy-based stdout redaction. Set PYTHON_DOTENV_DISABLED=1 to skip loading through those functions.

## load_dotenvx

Load files into os.environ and return the resolved values as a dictionary. Its first two arguments are dotenv_path and override. The remaining options are keyword-only. This function reads files and has no stream parameter.

```python
import os
from pathlib import Path
from dotenvx import load_dotenvx

path = Path("demo.env")
path.write_text("DEMO_PORT=3000\n", encoding="utf-8")
values = load_dotenvx([path], override=True, strict=True)
print(values["DEMO_PORT"], os.environ["DEMO_PORT"])  # 3000 3000
```

## dotenv_values

Return a dictionary without changing os.environ. Values from the input have precedence. All options after dotenv_path are keyword-only, as they are for load_dotenv.

```python
import os
from io import StringIO
from dotenvx import dotenv_values

os.environ["DEMO_COLOR"] = "green"
values = dotenv_values(stream=StringIO("DEMO_COLOR=blue"), strict=True)
print(values["DEMO_COLOR"], os.environ["DEMO_COLOR"])  # blue green
```

## find_dotenv

Search from the current working directory toward the filesystem root for filename (default ".env"). Return the path as a string or an empty string if there is no match. Set raise_error_if_not_found=True to raise IOError instead.

```python
import os
from pathlib import Path
from dotenvx import find_dotenv

root = Path.cwd()
(root / "demo.env").write_text("DEMO_PORT=3000\n", encoding="utf-8")
(root / "app").mkdir(exist_ok=True)
os.chdir(root / "app")
found = find_dotenv("demo.env", raise_error_if_not_found=True)
print(Path(found) == root / "demo.env")  # True
```
