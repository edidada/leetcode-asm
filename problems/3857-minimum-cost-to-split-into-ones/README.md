# 3857. Minimum Cost to Split into Ones

[LeetCode](https://leetcode.com/problems/minimum-cost-to-split-into-ones/)

## 思路

把 x 拆成 1 和 x-1 的代价是 x-1，反复只剥一个 1 时总代价为 (n-1)+(n-2)+…+1 = n(n-1)/2；其他拆法（如对半分）代价都不低于它，故直接套公式。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
