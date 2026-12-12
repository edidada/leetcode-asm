# 3824. Minimum K to Reduce Array Within Limit（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-k-to-reduce-array-within-limit/)

## 思路

`nonPositive(nums,k) = sum(ceil(nums[i]/k))` 随 k 单调下降，`k^2` 单调上升，故对 k 在 `[1, max(max(nums), n)]` 上二分，找最小可行 k；累加与乘积用 64 位。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log(max))
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
