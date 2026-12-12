# 2246. Longest Path With Different Adjacent Characters（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-path-with-different-adjacent-characters/)

## 思路

`parent[i] < i`，所以按下标从大到小处理即可保证子树先于父节点算完。

对每个节点维护「以它为顶端向下延伸的最长链」：从子节点 `i` 只有在 `s[i] != s[parent[i]]` 时才能接到父节点上。父节点保留两条最长的合法子链 `d1`、`d2`，经过该节点的最长路径就是 `1 + d1 + d2`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
