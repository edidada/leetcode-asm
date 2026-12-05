# 3330. Find the Original Typed String I

[LeetCode](https://leetcode.com/problems/find-the-original-typed-string-i/)

## 思路

每个长度为 L 的连续相同字符块，原串可能比它少 0 到 L-1 个字符。
把所有块的贡献相乘等价于 `1 + 相邻相等字符的对数`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
