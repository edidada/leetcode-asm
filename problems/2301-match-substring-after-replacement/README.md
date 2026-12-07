# 2301. Match Substring After Replacement

[LeetCode](https://leetcode.com/problems/match-substring-after-replacement/)

## 思路

`mappings` 中的 `[old, new]` 表示 `sub` 中的字符 `old` 可以匹配 `s` 中的字符
`new`。先建立一张 `256 × 256` 的替换表，然后枚举 `s` 中所有长度等于 `sub`
的起点，逐字符检查：字符相同，或替换表中存在对应关系。

## 复杂度

- 时间：O(|s| * |sub| + |mappings|)
- 空间：O(256²)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
