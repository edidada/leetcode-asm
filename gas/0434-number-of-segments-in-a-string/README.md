# 434. Number of Segments in a String

[LeetCode](https://leetcode.com/problems/number-of-segments-in-a-string/)

## 思路

扫描字符串，用 in-word 标记判断每次从空白进入单词时计数。

## 复杂度

- 时间 O(n)，空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
