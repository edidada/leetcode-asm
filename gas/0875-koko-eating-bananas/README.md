# 875. Koko Eating Bananas（GAS 版）

[LeetCode](https://leetcode.com/problems/koko-eating-bananas/)

## 思路

答案具有单调性：速度 k 越大耗时越短。在 `[1, max(piles)]` 上二分 k，判定函数为 `sum(ceil(p/k)) <= h`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log max)
- 空间：O(1)
