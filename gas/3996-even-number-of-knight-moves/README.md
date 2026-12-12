# 3996. Even Number of Knight Moves（GAS 版）

[LeetCode](https://leetcode.com/problems/even-number-of-knight-moves/)

## 思路

马的每次移动都把所在格的 `(x + y)` 奇偶性翻转一次，因此走偶数步当且仅当起点与终点的 `(x + y)` 奇偶性相同。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
