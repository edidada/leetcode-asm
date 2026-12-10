# 1598. Crawler Log Folder（GAS 版）

[LeetCode](https://leetcode.com/problems/crawler-log-folder/)

## 思路

维护当前目录深度：普通文件夹加一，返回上级减一且不小于 0，当前目录不变。

## GAS 要点

- 只需看首字符是否为点号，再看第二个字符判断是上级还是当前目录。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
