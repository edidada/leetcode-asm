# 2165. Smallest Value of the Rearranged Number（GAS 版）

[LeetCode](https://leetcode.com/problems/smallest-value-of-the-rearranged-number/)

## 思路

先统计 `0..9` 每个数字出现的次数。

- 正数：希望高位尽量小，但不能以 0 开头。因此把最小的非零数字放在首位，接着放所有 0，最后按升序放剩余数字。
- 负数：绝对值越大数值越小，所以把所有数字按降序排列，再取负。
- `0` 单独处理。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 64 位除法用 divq，被除数由 rdx:rax 给出。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(数字位数)
- 空间：O(1)

