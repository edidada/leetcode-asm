# 2451. Odd String Difference（GAS 版）

[LeetCode](https://leetcode.com/problems/odd-string-difference/)

## 思路

对每个单词计算相邻字符差分的签名。先找第一个与 `words[0]` 签名不同的单词 `j`；若还有其他单词与 `words[0]` 签名相同，则 `j` 是唯一不同的单词，否则 `words[0]` 就是答案。结果复制到静态缓冲区后返回。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n · L)
- 空间：O(L)

