# 2011. Final Value of Variable After Performing Operations（GAS 版）

[LeetCode](https://leetcode.com/problems/final-value-of-variable-after-performing-operations/)

## 思路

每个操作形如 ++X、X++、--X、X--，看第二个字符即可判断加减。

## GAS 要点

- 第二个字符为加号则自增，否则自减。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
