# 2106. Maximum Fruits Harvested After at Most K Steps（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-fruits-harvested-after-at-most-k-steps/)

## 思路

前缀和加双指针：区间 [l,r] 的步数为宽度加「起点到较近端的距离」，对每个右端收缩左端使步数不超过 k。

## GAS 要点

- 步数公式为 (pos[r]-pos[l]) + min(|start-pos[l]|, |pos[r]-start|)；水果数由前缀和相减。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
