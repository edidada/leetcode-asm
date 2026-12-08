# 3574. Maximize Subarray GCD Score

[LeetCode](https://leetcode.com/problems/maximize-subarray-gcd-score/)

## 思路

枚举所有子数组，维护当前 GCD、每个数中因子 2 个数的最小值 `m` 及该最小值的出现次数 `t`。把某个数翻倍最多让它的 2 因子个数加一，所以只有当所有 `t` 个“2 因子最少”的数都翻倍（`t <= k`）时，GCD 才能从 `g` 变成 `2g`。得分即 `len * g` 或 `len * 2g`。

## 复杂度

- 时间：O(n² log V)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
