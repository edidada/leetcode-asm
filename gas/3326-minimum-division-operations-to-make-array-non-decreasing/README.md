# 3326. Minimum Division Operations to Make Array Non Decreasing（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-division-operations-to-make-array-non-decreasing/)

## 思路

一次操作是“除以最大真因数”。对合数 `x`，最大真因数是 `x / lpf[x]`，
因此操作后 `x` 变成它的最小质因数 `lpf[x]`；质数没有更小的真因数，
无法再变化。

从右往左贪心：右侧已经确定，若 `nums[i] > nums[i+1]`，就把它变成 `lpf[nums[i]]`。
若仍然大于右侧则无解。每个位置最多操作一次。

最小质因数用筛法预计算到数组最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(V log log V + n)
- 空间：O(V + n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
