# 3318. Find X-Sum of All K-Long Subarrays I（GAS 版）

[LeetCode](https://leetcode.com/problems/find-x-sum-of-all-k-long-subarrays-i/)

## 思路

对每个长度为 `k` 的窗口：

1. 统计每个值出现的次数；
2. 重复 `x` 次，每次在尚未选择的不同的值中，选出频率最高、
   频率相同则数值最大的一个，把 `值 × 频率` 累加到答案。

由于 `nums[i] <= 50`，频率数组固定为 51 项，暴力枚举即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n-k+1) · k · x · V)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
