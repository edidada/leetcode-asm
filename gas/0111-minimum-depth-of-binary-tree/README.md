# 111. Minimum Depth of Binary Tree（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-depth-of-binary-tree/)

## 思路

空子树不计深度：单侧存在取该侧，两侧都存在取较小值。

## GAS 要点

- 先比较左右指针是否为空，再决定是否递归另一侧。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(h)
