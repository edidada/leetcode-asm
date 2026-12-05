# 1974. Minimum Time to Type Word Using Special Typewriter

[LeetCode](https://leetcode.com/problems/minimum-time-to-type-word-using-special-typewriter/)

## 思路

指针初始在 `'a'`。对每个字符，移动到它的最短距离是
`min(|diff|, 26 - |diff|)`，再加上按下字符本身的 1 秒。
累加后更新当前字符。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
