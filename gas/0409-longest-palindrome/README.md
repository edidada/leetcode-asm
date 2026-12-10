# 409. Longest Palindrome（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-palindrome/)

## 思路

偶数次数全部可用，若存在奇数次数字符还能在中心放一个。

## GAS 要点

- andl \$-2 取最大偶数，testl \ 检测奇数。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
