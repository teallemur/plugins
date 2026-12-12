---
type: regex
target: { source: file, path: screens/account/settings--default.html }
pattern: '#[0-9A-Fa-f]{3,8}\b|rgba?\(|hsla?\('
match: not_contains
---
