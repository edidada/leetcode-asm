# 2601. Prime Subtraction Operation（GAS 版）

[LeetCode](https://leetcode.com/problems/prime-subtraction-operation/)

## 思路

从数组末尾向前贪心处理。对于位置 `i`，下一个位置的结果已经确定，记为 `next`。
如果 `nums[i] < next`，则不需要操作；否则需要减去一个素数 `p`，使得
`nums[i] - p < next`。为了给更前面的数字留出尽可能大的空间，应选择满足条件的
最小素数。预先用埃氏筛得到 1000 以内的素数表。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 1000 log log 1000)
- 空间：O(1000)

