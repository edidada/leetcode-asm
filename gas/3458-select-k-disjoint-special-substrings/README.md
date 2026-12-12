# 3458. Select K Disjoint Special Substrings（GAS 版）

[LeetCode](https://leetcode.com/problems/select-k-disjoint-special-substrings/)

## 思路

特殊子串必须是若些字母的全部出现位置的闭包：取某字母的 [首次, 末次] 区间，不断把区间内字母的末次出现并入右端直到稳定；若区间内每个字母的首次出现都不早于区间左端（这些字母在区间外不出现），且区间不是整个字符串，就得到候选区间。候选区间按右端点排序后贪心取不重叠的个数，判断是否 >= k。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(26n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
