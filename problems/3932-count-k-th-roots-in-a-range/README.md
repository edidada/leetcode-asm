# 3932. Count K-th Roots in a Range

[LeetCode](https://leetcode.com/problems/count-k-th-roots-in-a-range/)

## 思路

`k = 1` 时直接返回区间长度；否则从底数 1 开始逐个累乘 `k` 次，用溢出检测截断，落在 `[l, r]` 内就计数，超过 `r` 即停止。

## 复杂度

- 时间：O(r^(1/k) * k)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
