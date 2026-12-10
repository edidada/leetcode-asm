# 1720. Decode XORed Array（GAS 版）

[LeetCode](https://leetcode.com/problems/decode-xored-array/)

## 思路

首元素为 first，后续元素等于前一个结果异或对应的 encoded 值。

## GAS 要点

- 结果数组长度比输入多一；返回长度写入 returnSize。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
