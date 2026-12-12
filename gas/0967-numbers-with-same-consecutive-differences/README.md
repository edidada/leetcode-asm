# 967. Numbers With Same Consecutive Differences（GAS 版）

[LeetCode](https://leetcode.com/problems/numbers-with-same-consecutive-differences/)

## 思路

按位 BFS：从 1..9 出发，每一位尝试在末位数字上加/减 k（k = 0 时只生成一次），把合法的新数字放进下一层，逐层扩展 n-1 次。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(答案数量)
- 空间：O(答案数量)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
