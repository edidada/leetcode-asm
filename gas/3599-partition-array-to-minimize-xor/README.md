# 3599. Partition Array to Minimize XOR（GAS 版）

[LeetCode](https://leetcode.com/problems/partition-array-to-minimize-xor/)

## 思路

给定接口只有数组参数（没有 `k`），因此实现为**可划分成任意多段（至少一段）**的版本：把每一段的 XOR 求出来后，最小化这些 XOR 的最大值。

设 `dp[i]` 表示前 `i` 个元素的最优值，则

```
dp[i] = min_{0 <= j < i} max(dp[j], xor(nums[j..i-1]))
```

用前缀 XOR 可以在 O(1) 内得到任意一段的 XOR，总复杂度 O(n²)。`dp` 与答案均使用 32 位值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
