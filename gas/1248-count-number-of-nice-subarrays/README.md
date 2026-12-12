# 1248. Count Number of Nice Subarrays（GAS 版）

[LeetCode](https://leetcode.com/problems/count-number-of-nice-subarrays/)

## 思路

把奇数当 1、偶数当 0，「恰好含 `k` 个奇数」的子数组就是「元素和恰为 `k`」的子数组。

用前缀和 `pref` 扫描，同时用 `cnt[x]` 记录前面出现过多少个前缀和为 `x` 的位置。扫到位置 `i` 时，以 `i` 结尾的合法子数组数就是 `cnt[pref - k]`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
