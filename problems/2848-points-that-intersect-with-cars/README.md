# 2848. Points That Intersect With Cars

[LeetCode](https://leetcode.com/problems/points-that-intersect-with-cars/)

## 思路

把所有区间 `[start, end]` 内的整数点标到一个大小为 101 的布尔数组中，最后统计 `1..100` 内被标记的点的数量。区间端点和坐标范围都很小，直接覆盖即可。

## 复杂度

- 时间：O(区间总长度 + 100)
- 空间：O(100)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
