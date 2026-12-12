# 756. Pyramid Transition Matrix（GAS 版）

[LeetCode](https://leetcode.com/problems/pyramid-transition-matrix/)

## 思路

把 `(a,b) -> c` 的规则塞进 26×26 的 32 位掩码表。自底向上逐层构造：每层用一个 DFS 生成所有合法的新行，铺满一层就递归进入上一层，直到只剩一个块。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：指数级（但字符串长度 ≤ 6，实际很小）
- 空间：O(字母对表 + 层数 × 长度)

