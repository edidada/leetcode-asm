# 2301. Match Substring After Replacement（GAS 版）

[LeetCode](https://leetcode.com/problems/match-substring-after-replacement/)

## 思路

`mappings` 中的 `[old, new]` 表示 `sub` 中的字符 `old` 可以匹配 `s` 中的字符
`new`。先建立一张 `256 × 256` 的替换表，然后枚举 `s` 中所有长度等于 `sub`
的起点，逐字符检查：字符相同，或替换表中存在对应关系。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(|s| * |sub| + |mappings|)
- 空间：O(256²)

