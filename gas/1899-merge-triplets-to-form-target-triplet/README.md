# 1899. Merge Triplets to Form Target Triplet（GAS 版）

[LeetCode](https://leetcode.com/problems/merge-triplets-to-form-target-triplet/)

## 思路

合并只会让分量变大，所以任何分量超过 `target` 对应分量的三元组都不能用。筛掉这些之后，只要某个可用三元组在某个分量上等于 `target` 分量，该分量就"可达成"；三个分量都可达成即为 `true`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
