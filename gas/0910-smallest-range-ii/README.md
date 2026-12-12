# 910. Smallest Range II（GAS 版）

[LeetCode](https://leetcode.com/problems/smallest-range-ii/)

## 思路

排序后必然存在一个分界点：前一段都加 k、后一段都减 k。枚举分界点 i，极差为 `max(nums[n-1]-k, nums[i]+k) - min(nums[0]+k, nums[i+1]-k)`，取所有方案最小值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
