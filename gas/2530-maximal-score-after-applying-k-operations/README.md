# 2530. Maximal Score After Applying K Operations（GAS 版）

[LeetCode](https://leetcode.com/problems/maximal-score-after-applying-k-operations/)

## 思路

直接在 `nums` 上原地建大顶堆。每次取堆顶元素累加到得分，并把堆顶替换为 `ceil(x / 3)`，再做一次下沉，重复 `k` 次。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n + k) log n)
- 空间：O(1)（原地堆）

