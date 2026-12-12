# 3100. Water Bottles II（GAS 版）

[LeetCode](https://leetcode.com/problems/water-bottles-ii/)

## 思路

按规则直接模拟。初始喝掉 `numBottles` 瓶，得到同样数量的空瓶。只要空瓶数不少于当前兑换门槛，就用空瓶兑换一瓶，喝完后再得到一个空瓶，同时兑换门槛加一。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(sqrt(n))
- 空间：O(1)

