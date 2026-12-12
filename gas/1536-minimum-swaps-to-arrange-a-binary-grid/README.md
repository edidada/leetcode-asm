# 1536. Minimum Swaps to Arrange a Binary Grid（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-swaps-to-arrange-a-binary-grid/)

## 思路

网格要满足"第 i 行末尾至少有 n-1-i 个 0"，且每行只关心末尾连续 0 的个数。

- 先统计每行的末尾 0 个数 `tz[i]`；
- 从上到下，对第 i 行找最近的、满足 `tz[j] >= n-1-i` 的行 `j`，把它冒泡到位置 i（相邻交换 `j-i` 次），累加次数；
- 找不到则返回 `-1`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
