# 1788. Maximize the Beauty of the Garden（GAS 版）

[LeetCode](https://leetcode.com/problems/maximize-the-beauty-of-the-garden/)

## 思路

左右端点值必须相同，中间负数花可移除，因此记录每种值首次出现时的正数前缀和，再次出现时更新候选。

## GAS 要点

- 候选为当前前缀和减首次前缀和加两倍端点值；首次前缀和取 P 加 max(v,0)。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + V)
- 空间：O(V)
