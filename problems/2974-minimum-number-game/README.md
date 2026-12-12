# 2974. Minimum Number Game

[LeetCode](https://leetcode.com/problems/minimum-number-game/)

## 思路

模拟规则：每轮 Alice 取最小、Bob 取次小，然后 Bob 先把自己那个放进结果，再放 Alice 的。等价于先升序排序，然后每两个一组交换后输出。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
