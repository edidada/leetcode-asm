# 2462. Total Cost to Hire K Workers

[LeetCode](https://leetcode.com/problems/total-cost-to-hire-k-workers/)

## 思路

把候选区间分成左右两部分，各自维护一个数组实现的小根堆。每一轮比较两个堆顶，
取出较小者累加代价，再从同侧尚未分配的元素中补充一个候选。堆大小不超过
`candidates`，总复杂度为 O((n + k) log candidates)。

## 复杂度

- 时间：O((n + k) log candidates)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
