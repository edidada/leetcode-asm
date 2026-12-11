# 2305. Fair Distribution of Cookies（GAS 版）

[LeetCode](https://leetcode.com/problems/fair-distribution-of-cookies/)

## 思路

回溯枚举每块饼干分给哪个孩子。递归时维护每个孩子当前分到的饼干总量，以及当前
方案中的最大值。若某个孩子加入当前饼干后的最大值已经不小于已知最优解，就剪枝。
所有饼干分配完成后用当前最大值更新答案。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(kⁿ)
- 空间：O(k)

