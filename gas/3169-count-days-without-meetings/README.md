# 3169. Count Days Without Meetings（GAS 版）

[LeetCode](https://leetcode.com/problems/count-days-without-meetings/)

## 思路

把每个会议区间压成 64 位键 (start<<32)|end 后升序排序（等价于按 start 排序）。扫一遍区间合并：若当前区间起点大于已覆盖到的下一天 cur，说明中间有空档，累加 start-cur；然后 cur 取 max(cur, end+1)。最后补上 cur 到 days 之间的空档。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m log m)
- 空间：O(m)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.

