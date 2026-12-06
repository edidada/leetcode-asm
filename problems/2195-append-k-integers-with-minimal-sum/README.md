# 2195. Append K Integers With Minimal Sum

[LeetCode](https://leetcode.com/problems/append-k-integers-with-minimal-sum/)

## 思路

要总和最小，就从 1 开始按顺序补缺失的正整数。先把数组复制一份并堆排序，
顺序扫描每个不重复的值 `v`：若当前待补值 `cur < v`，说明 `cur..v-1` 都
没出现过，可以优先补这些；补满 `k` 个就结束，否则跳过 `v` 继续。补到数组
末尾还没够，就从 `cur` 继续往后取。

每一段的和用等差数列公式 `take * (2*cur + take - 1) / 2` 一次算出，避免逐项累加。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)（复制数组的静态缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
