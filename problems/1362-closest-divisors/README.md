# 1362. Closest Divisors

[LeetCode](https://leetcode.com/problems/closest-divisors/)

## 思路

答案一定来自 `num+1` 或 `num+2` 的因子对。对每个候选 `k`：

1. 从 `k` 的平方根往下找第一个能整除 `k` 的 `d`，此时 `d` 与 `k/d` 是这对因子中最接近的（越靠近平方根，差越小）。
2. 两个候选各得一对，比较差的绝对值，取更小的一组。

## 复杂度

- 时间：O(sqrt(num))
- 空间：O(1)
## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
