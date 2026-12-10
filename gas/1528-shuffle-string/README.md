# 1528. Shuffle String（GAS 版）

[LeetCode](https://leetcode.com/problems/shuffle-string/)

## 思路

把 s[i] 放到结果缓冲区 indices[i] 指定的位置。

## GAS 要点

- 结果缓冲区按长度补终止符，返回其地址。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
