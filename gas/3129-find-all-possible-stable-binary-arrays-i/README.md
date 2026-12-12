# 3129. Find All Possible Stable Binary Arrays I（GAS 版）

[LeetCode](https://leetcode.com/problems/find-all-possible-stable-binary-arrays-i/)

## 思路

二维 DP。dp0[z][o] 表示用 z 个 0、o 个 1 且以 0 结尾的方案数，dp1 同理以 1 结尾。稳定条件等价于每一段连续相同数字长度不超过 limit，于是 dp0[z][o] = sum_{t=1..limit} dp1[z-t][o]，dp1 对称。边界：只有一种数字时长度为 1..limit 才有 1 种方案。答案取两个 DP 之和，全程对 1e9+7 取模。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(zero*one*limit)
- 空间：O(zero*one)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.

