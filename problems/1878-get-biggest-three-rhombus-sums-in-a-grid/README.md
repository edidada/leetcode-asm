# 1878. Get Biggest Three Rhombus Sums in a Grid

[LeetCode](https://leetcode.com/problems/get-biggest-three-rhombus-sums-in-a-grid/)

## 思路

枚举每个格子作为菱形中心，以及所有可行的半径。对半径 `k`，沿上→右、右→下、
下→左、左→上四条边累加格子值。四个顶点在相邻两条边上都被计算了一次，因此最后
减去四个顶点的值各一次，得到菱形边界和。

维护一个大小为 3 的降序去重表，把每个菱形和插入其中。最后按顺序输出，
不足三个时按实际数量返回。

## 复杂度

- 时间：O(m · n · min(m, n)²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
