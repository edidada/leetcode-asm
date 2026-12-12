# 765. Couples Holding Hands（GAS 版）

[LeetCode](https://leetcode.com/problems/couples-holding-hands/)

## 思路

每个座位对 `(2i, 2i+1)` 上的两个人如果本来不是一对，就把这两人的情侣编号并入同一集合。一次交换能消掉一个置换环，答案 = 情侣数 − 并查集连通分量数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n α(n))
- 空间：O(n)

