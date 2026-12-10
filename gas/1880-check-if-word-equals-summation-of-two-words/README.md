# 1880. Check if Word Equals Summation of Two Words（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-word-equals-summation-of-two-words/)

## 思路

把每个单词按 a=0 到 z=25 转成十进制数，判断两数之和是否等于目标数。

## GAS 要点

- 用汇编宏复用同一段解析逻辑，参数为指针寄存器；宏内使用数字局部标签避免重名。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
