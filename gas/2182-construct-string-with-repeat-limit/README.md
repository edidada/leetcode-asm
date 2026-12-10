# 2182. Construct String With Repeat Limit（GAS 版）

[LeetCode](https://leetcode.com/problems/construct-string-with-repeat-limit/)

## 思路

统计 26 个小写字母的出现次数。为了得到字典序最大的字符串，每一步都尽量选择当前还能使用的最大的字母：

- 如果这个字母与上一个字母不同，或者当前连续长度还没达到 `repeatLimit`，就直接使用它；
- 否则跳过它，选择下一个更大的可用字母，使用后连续长度重置为 1；
- 若找不到任何可用字母则结束。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(26 * |s|)
- 空间：O(|s|)（结果字符串）

