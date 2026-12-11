# 2870. Minimum Number of Operations to Make Array Empty（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-operations-to-make-array-empty/)

## 思路

相同数字必须一起删除，不同数字互不影响。统计每个值的出现次数 `c`：

- `c == 1` 时无法删除，返回 -1；
- 否则每次删除 2 个或 3 个，最少次数为 `ceil(c / 3)`。

由于值域很大，先排序，再扫描连续相同元素得到每个值的出现次数并累加。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)（原地排序）

