# 2195. Append K Integers With Minimal Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/append-k-integers-with-minimal-sum/)

## 思路

要总和最小，就从 1 开始按顺序补缺失的正整数。先把数组复制一份并堆排序，
顺序扫描每个不重复的值 `v`：若当前待补值 `cur < v`，说明 `cur..v-1` 都
没出现过，可以优先补这些；补满 `k` 个就结束，否则跳过 `v` 继续。补到数组
末尾还没够，就从 `cur` 继续往后取。

每一段的和用等差数列公式 `take * (2*cur + take - 1) / 2` 一次算出，避免逐项累加。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)（复制数组的静态缓冲区）

