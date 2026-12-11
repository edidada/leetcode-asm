# 2243. Calculate Digit Sum of a String（GAS 版）

[LeetCode](https://leetcode.com/problems/calculate-digit-sum-of-a-string/)

## 思路

把当前字符串按每 `k` 个字符分组（最后一组可以不足 `k` 个），对每组内的数字求和，再把每个和转成十进制按组顺序拼接。重复该过程直到字符串长度不超过 `k`。实现中用两个静态缓冲区轮换保存当前串和下一轮串。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n × 迭代次数)，每次长度至少减少 1
- 空间：O(n)

