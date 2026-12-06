# 1674. Minimum Moves to Make Array Complementary

[LeetCode](https://leetcode.com/problems/minimum-moves-to-make-array-complementary/)

## 思路

将数组首尾配对，记一对元素为 `a <= b`、目标和为 `s`：

- `s == a + b`：不需要修改；
- `a + 1 <= s <= b + limit`：改一个元素即可；
- 其它情况：需要改两个元素。

对每个目标和用差分数组累加代价：先令整个区间代价为 2，再对 `[a+1, b+limit]` 减 1，对单点 `a+b` 再减 1。最后做前缀和，所有目标和中的最小代价即为答案。

## 复杂度

- 时间：O(n + limit)
- 空间：O(limit)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
