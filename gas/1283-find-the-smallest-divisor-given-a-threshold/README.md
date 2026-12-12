# 1283. Find the Smallest Divisor Given a Threshold（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-smallest-divisor-given-a-threshold/)

## 思路

`sum(ceil(nums[i] / d))` 随 `d` 单调不增，因此在 `[1, max(nums)]` 上二分最小的 `d`，使该和不超过 `threshold`。

取中点后用整数除法计算 `ceil(v / d) = (v + d - 1) / d`，一旦累加超过阈值就提前跳出。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log max)
- 空间：O(1)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
