# 136. Single Number（GAS 版）

[LeetCode](https://leetcode.com/problems/single-number/)

## 思路

利用 `x ^ x = 0` 与 `x ^ 0 = x`，把全部元素异或起来，成对数字抵消，剩下出现一次的数字。

## GAS 要点

- `xorl %eax, %eax` 清零累加器；`xorl (%rdi,%rcx,4), %eax` 使用基址 + 变址寻址读取 `nums[i]`。
- 调用约定：`rdi = nums`，`esi = numsSize`，返回值放在 `eax`。

## 复杂度

- 时间：O(n)
- 空间：O(1)
