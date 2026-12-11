# 3012. Minimize Length of Array Using Operations（GAS 版）

[LeetCode](https://leetcode.com/problems/minimize-length-of-array-using-operations/)

## 思路

设数组最小值为 `mi`。如果存在元素不是 `mi` 的倍数，做一次取模就能得到小于 `mi` 的正数，再用它消掉其他元素，答案为 1。否则所有元素都是 `mi` 的倍数，统计 `mi` 的个数 `cnt`，两两配对后剩下 `ceil(cnt / 2)` 个。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

