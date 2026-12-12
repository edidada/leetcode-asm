# 3674. Minimum Operations to Equalize Array（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-equalize-array/)

## 思路

统计每个值的出现次数并求最大频率 `maxFrequency`。当 `2 × maxFrequency > n` 时，最优做法是保留出现最多的值，删除其余 `n - maxFrequency` 个元素；否则返回 0。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + V)，V 为值的范围
- 空间：O(V)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
