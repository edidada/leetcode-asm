# 1774. Closest Dessert Cost（GAS 版）

[LeetCode](https://leetcode.com/problems/closest-dessert-cost/)

## 思路

对每个 base 做 DFS，遍历每个配料的 0、1、2 份，维护最接近 target 的成本。

## GAS 要点

- 距离相同时取更小成本；DFS 的上下文放在静态变量里，叶子节点统一比较。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(len(base) * 3^len(topping))
- 空间：O(len(topping))
