# 1567. Maximum Length of Subarray With Positive Product（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-length-of-subarray-with-positive-product/)

## 思路

维护以当前位置结尾的两个长度：乘积为正的最长 `pos`、乘积为负的最长 `neg`。

- 遇到正数：`pos++`，`neg`（若存在）也 `+1`；
- 遇到负数：新的 `pos = neg ? neg+1 : 0`，新的 `neg = pos+1`；
- 遇到 0：两者清零。

答案取 `pos` 的最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
