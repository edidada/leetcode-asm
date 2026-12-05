# 3258. Count Substrings That Satisfy K-Constraint I

[LeetCode](https://leetcode.com/problems/count-substrings-that-satisfy-k-constraint-i/)

## 思路

枚举每个起点，向右扩展终点并维护 0、1 的计数。子串满足约束当且仅当 `zeros <= k` 或 `ones <= k`；当两者都超过 `k` 时，继续扩展也不可能满足，直接换下一个起点。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
