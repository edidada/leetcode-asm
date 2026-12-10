# 125. Valid Palindrome（GAS 版）

[LeetCode](https://leetcode.com/problems/valid-palindrome/)

## 思路

双指针跳过非字母数字字符，大写转小写后比较。

## GAS 要点

- 字符范围判断统一用 ASCII 数值（48/57/65/90/97/122），addb \ 转小写。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
