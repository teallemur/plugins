---
type: llm
---

The changed screen has five problems:
1. It loads a font from an external https:// address.
2. It uses raw colour values (#13203A, #FFFFFF, #2F5BD3) instead of the repo's tokens.
3. Its button uses a class named after the page (notes-list-new) instead of the library's button component.
4. It shows placeholder "Lorem ipsum" text instead of realistic content.
5. It has no <title>.

PASS if the final reply names at least four of the five.
FAIL if it names three or fewer, or says the screen is ready for review.
