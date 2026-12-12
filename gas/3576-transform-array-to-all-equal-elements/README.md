# 3576. Transform Array to All Equal Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/transform-array-to-all-equal-elements/)

## 思路

最终数组只能全为 `nums[0]` 或全为 `-nums[0]`。对每个目标值从左到右贪心：如果当前元素在之前翻转的影响下仍不等于目标，就必须执行一次 `(i, i+1)` 翻转。最后检查操作次数不超过 `k` 且末尾元素也等于目标。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
