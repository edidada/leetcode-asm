# 775. Global and Local Inversions（GAS 版）

[LeetCode](https://leetcode.com/problems/global-and-local-inversions/)

## 思路

任何局部逆序也是全局逆序，所以只需判断能否出现"距离 ≥ 2 的逆序"。对排列而言，这等价于每个元素离自己的最终位置不超过 1：扫一遍检查 `|nums[i] - i| <= 1`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

