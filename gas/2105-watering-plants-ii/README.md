# 2105. Watering Plants II（GAS 版）

[LeetCode](https://leetcode.com/problems/watering-plants-ii/)

## 思路

双指针模拟：A 从左、B 从右浇水，中途相遇时由剩余水量多的一方浇。

## GAS 要点

- 每次浇水前检查剩余水量，不足则重新装满并计数；相遇判断用 i 与 j 的比较结果。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
