# 2380. Time Needed to Rearrange a Binary String（GAS 版）

[LeetCode](https://leetcode.com/problems/time-needed-to-rearrange-a-binary-string/)

## 思路

最终所有 `1` 都要移到所有 `0` 的左边。考虑每个 `1` 需要越过它左边的所有 `0`。

从左到右扫描，记录已经出现的 `0` 的个数 `zeros`。当遇到一个 `1` 且 `zeros > 0` 时：

- 它至少要花 `zeros` 秒越过这些 `0`；
- 同一批移动中的 `1` 不能同时完成，所以还要满足 `seconds + 1`。

取两者最大值更新 `seconds`，最终即为所需秒数。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

