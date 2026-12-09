# 3992. Rearrange String to Avoid Character Pair

[LeetCode](https://leetcode.com/problems/rearrange-string-to-avoid-character-pair/)

## 思路

按三段拼接：全部 `y`、其余非 `x` 字符、全部 `x`，即可保证每个 `y` 都在每个 `x` 之前。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
