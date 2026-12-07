# 3143. Maximum Points Inside the Square

[LeetCode](https://leetcode.com/problems/maximum-points-inside-the-square/)

## 思路

以原点为中心、边平行于坐标轴的方形能包含一个点，当且仅当半边长不小于
`d = max(|x|, |y|)`。把所有点按 d 排序后分组：距离相同的点要么全部包含，
要么全部不包含。用 26 位掩码记录已经包含的标签，若某一组内部出现重复标签，
或与更小距离的标签冲突，则这一组不能包含，之前的点数就是答案。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
