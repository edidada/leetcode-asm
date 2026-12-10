# 1859. Sorting the Sentence（GAS 版）

[LeetCode](https://leetcode.com/problems/sorting-the-sentence/)

## 思路

每个单词末尾数字就是它在结果中的位置，记录指针与长度后按序拼接。

## GAS 要点

- 指针表长度 10（序号 1..9）；字符串按空格切分，末尾数字不参与拼接。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
