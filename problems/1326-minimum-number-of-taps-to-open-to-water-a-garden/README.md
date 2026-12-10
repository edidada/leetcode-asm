# 1326. Minimum Number of Taps to Open to Water a Garden

[LeetCode](https://leetcode.com/problems/minimum-number-of-taps-to-open-to-water-a-garden/)

## 思路

每个水龙头 `i` 对应区间 `[i - ranges[i], i + ranges[i]]`，问题变成用最少的区间覆盖 `[0, n]`。

贪心：维护已覆盖到的前缀 `covered`，在「左端点 ≤ covered」的区间里选右端点最远的一个，把它选上后 `covered` 更新为该右端点，计数加一。若某一轮找不到能继续延伸的区间则返回 -1。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)
## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
