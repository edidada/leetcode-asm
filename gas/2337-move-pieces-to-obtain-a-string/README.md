# 2337. Move Pieces to Obtain a String（GAS 版）

[LeetCode](https://leetcode.com/problems/move-pieces-to-obtain-a-string/)

## 思路

空格只提供移动空间，不改变 `L` 和 `R` 的相对顺序。因此先忽略所有下划线，两个字符串的 `L/R` 序列必须完全相同。

再用双指针逐一匹配每个非空字符及其下标：

- `L` 只能向左移动，所以它在 `start` 中的下标必须大于等于在 `target` 中的下标；
- `R` 只能向右移动，所以它在 `start` 中的下标必须小于等于在 `target` 中的下标。

任何一条不满足就返回 `false`。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

