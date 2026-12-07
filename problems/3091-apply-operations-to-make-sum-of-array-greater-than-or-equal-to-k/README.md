# 3091. Apply Operations to Make Sum of Array Greater Than or Equal to k

[LeetCode](https://leetcode.com/problems/apply-operations-to-make-sum-of-array-greater-than-or-equal-to-k/)

## 思路

最优策略是先把唯一的元素增加到 `x`，再复制它。自增次数为 `x - 1`，复制次数为 `ceil(k / x) - 1`。由于 `k <= 10^5`，直接枚举 `x` 取最小值即可。

## 复杂度

- 时间：O(k)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
