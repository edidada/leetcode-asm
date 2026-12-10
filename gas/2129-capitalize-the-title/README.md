# 2129. Capitalize the Title（GAS 版）

[LeetCode](https://leetcode.com/problems/capitalize-the-title/)

## 思路

原地按空格切分单词。单词长度不超过 2 时全部转小写；长度大于 2 时把首字母转大写、其余字母转小写。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

