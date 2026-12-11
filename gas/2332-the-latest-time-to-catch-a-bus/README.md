# 2332. The Latest Time to Catch a Bus（GAS 版）

[LeetCode](https://leetcode.com/problems/the-latest-time-to-catch-a-bus/)

## 思路

两个数组都不一定有序，先分别排序。然后按时间顺序模拟乘客上车：双指针 `j` 指向下一个尚未上车的乘客，每辆公交车最多再装 `capacity` 人。

模拟结束后看最后一辆车：

- 如果还有空位，最晚可以在末班车发车时刻到达；
- 如果已经坐满，最晚只能赶在最后一名上车的乘客之前到达。

候选时刻可能正好和某位乘客相同，而题目要求不能同时到达，因此沿着乘客数组向前回退到第一个未被占用的时刻。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n + m log m)
- 空间：O(1)（不计排序栈）

