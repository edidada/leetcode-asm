# 1739. Building Boxes（GAS 版）

[LeetCode](https://leetcode.com/problems/building-boxes/)

## 思路

按完整三角层贪心放置，剩余盒子在下一层按 1、2、3 递增补齐，每组让地面接触数加一。

## GAS 要点

- 完整层消耗 i*(i+1)/2 个盒子并增加 i 个接触点；余数用递减循环摊销。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(cbrt(n))
- 空间：O(1)
