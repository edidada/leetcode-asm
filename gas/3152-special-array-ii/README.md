# 3152. Special Array II（GAS 版）

[LeetCode](https://leetcode.com/problems/special-array-ii/)

## 思路

子数组特殊等价于其中每一对相邻元素奇偶性都不同。预处理前缀和 `pref[i]`，
表示前 i 个位置中有多少对相邻元素奇偶性相同。查询 `[l, r]` 时，
若 `pref[r] - pref[l] == 0` 则该子数组特殊。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + q)
- 空间：O(n)

