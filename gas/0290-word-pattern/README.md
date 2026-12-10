# 290. Word Pattern（GAS 版）

[LeetCode](https://leetcode.com/problems/word-pattern/)

## 思路

pattern 字符与单词槽位双向绑定，重复字符必须对应完全相同的单词。

## GAS 要点

- 槽位表存单词起点/长度/所属字符，rep stosq 清空字符映射。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
