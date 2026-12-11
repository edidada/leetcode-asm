# 2734. Lexicographically Smallest String After Substring Operation（GAS 版）

[LeetCode](https://leetcode.com/problems/lexicographically-smallest-string-after-substring-operation/)

## 思路

找到第一个不是 `'a'` 的字符，从该位置开始把连续的非 `'a'` 字符全部减一，遇到 `'a'` 或字符串结束就停止。这样只进行一次操作且字典序最小。如果整个串都是 `'a'`，把最后一个字符改为 `'z'`。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)（原地修改）

