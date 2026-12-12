# 2974. Minimum Number Game（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-game/)

## 思路

模拟规则：每轮 Alice 取最小、Bob 取次小，然后 Bob 先把自己那个放进结果，再放 Alice 的。等价于先升序排序，然后每两个一组交换后输出。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
