# 3979. Maximum Valid Pair Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-valid-pair-sum/)

## 思路

枚举右端点 j，合法的左端点必须在 [0, j-k] 里，因此只要维护这个前缀的最大值 best，答案就是 max(nums[j] + best)。前缀最大值随 j 递增单调扩张，整体一次扫描。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
