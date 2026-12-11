# 2439. Minimize Maximum of Array（GAS 版）

[LeetCode](https://leetcode.com/problems/minimize-maximum-of-array/)

## 思路

每次操作可以把一个元素的值转移到左边，因此前 `i+1` 个元素的总和可以摊平。答案为所有前缀平均值上取整的最大值：`max(ceil(prefixSum / count))`。使用 64 位前缀和避免溢出。

## GAS 要点

- 64 位除法用 divq，被除数由 rdx:rax 给出。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

