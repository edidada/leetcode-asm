# 1253. Reconstruct a 2-Row Binary Matrix（GAS 版）

[LeetCode](https://leetcode.com/problems/reconstruct-a-2-row-binary-matrix/)

## 思路

`colsum[i]` 只能是 0/1/2：

- `2` 的列两行都必须填 1，消耗上行与下行各一个；
- `0` 的列两行都必须填 0；
- `1` 的列必须在某一行填 1。

先统计 `c2`（2 的列数）与 `c1`（1 的列数）。可行当且仅当 `upper + lower == 2*c2 + c1` 且 `upper >= c2`、`lower >= c2`。

于是 `1` 的列按剩余额度分配：上行还能填就填上行，否则填下行。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
