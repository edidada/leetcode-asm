# 3979. Maximum Valid Pair Sum

[LeetCode](https://leetcode.com/problems/maximum-valid-pair-sum/)

## 思路

枚举右端点 j，合法的左端点必须在 [0, j-k] 里，因此只要维护这个前缀的最大值 best，答案就是 max(nums[j] + best)。前缀最大值随 j 递增单调扩张，整体一次扫描。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
