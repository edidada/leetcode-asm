# 3405. Count the Number of Arrays with K Matching Adjacent Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/count-the-number-of-arrays-with-k-matching-adjacent-elements/)

## 思路

数组长度 `n`，相邻位置共 `n-1` 对。先选出恰好 `k` 对“相等”的位置，方案数为
`C(n-1, k)`。

- 第一个位置有 `m` 种取值；
- 其余 `n-1-k` 个位置都必须与前一个位置不同，各有 `m-1` 种取值。

所以答案为 `C(n-1, k) * m * (m-1)^(n-1-k) mod 1e9+7`。组合数用
`C(N, K) = ∏ (N-K+i)/i` 计算，除法用费马小定理求模逆元；幂用快速幂。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(k log p)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
