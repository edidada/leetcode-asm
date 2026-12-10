# 2135. Count Words Obtained After Adding a Letter（GAS 版）

[LeetCode](https://leetcode.com/problems/count-words-obtained-after-adding-a-letter/)

## 思路

每个单词只关心出现过哪些字母，可以压缩成 26 位掩码。先把所有 `startWords` 的掩码插入哈希表（开放寻址）。对每个 `targetWords`，枚举删掉其中一个字母后的掩码，如果能在表中找到，就说明该目标词可以由某个起始词添加一个字母并重排得到。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(总字母数 + |startWords| + 26 * |targetWords|)（期望）
- 空间：O(|startWords|)

