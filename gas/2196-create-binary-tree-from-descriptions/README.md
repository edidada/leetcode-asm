# 2196. Create Binary Tree From Descriptions（GAS 版）

[LeetCode](https://leetcode.com/problems/create-binary-tree-from-descriptions/)

## 思路

节点值范围是 `1..100000`，所以直接用静态数组当节点池，按下标取节点，
无需哈希表：对每个 `[parent, child, isLeft]`，把 `child` 节点挂到 `parent`
的 `left` 或 `right` 上，同时标记两个值出现过、`child` 有父亲。最后扫描
所有出现过的值，没有父亲的那个就是根。

每次调用前用 `rep stosq/stosb` 清空节点池与标记数组，保证多次调用互不影响。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + V)，V = 100000
- 空间：O(V) 静态内存

