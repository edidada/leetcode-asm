# 3288. Length of the Longest Increasing Path（GAS 版）

[LeetCode](https://leetcode.com/problems/length-of-the-longest-increasing-path/)

## 思路

先把点按 x 升序（相同 x 时 y 升序）排序。用 O(n^2) 的 LIS：
`f[i]` 为以 i 结尾的最长严格递增链，`g[i]` 为从 i 开始的最长严格递增链。
严格比较要求 `x` 和 `y` 都严格增大。经过锚点 k 的最长链即 `f[k]+g[k]-1`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
