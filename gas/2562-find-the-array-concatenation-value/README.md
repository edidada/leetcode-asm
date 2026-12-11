# 2562. Find the Array Concatenation Value（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-array-concatenation-value/)

## 思路

左右双指针向中间移动，每次把左端与右端的十进制表示拼接成一个数并累加。
若最后只剩一个元素，直接把它加入答案。拼接结果可能达到 8 位数，因此使用 64 位累加。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 常量乘法用三操作数 imulq，省掉额外寄存器。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log V)，V 为元素最大值
- 空间：O(1)

