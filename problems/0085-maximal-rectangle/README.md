# 85. Maximal Rectangle

[LeetCode](https://leetcode.com/problems/maximal-rectangle/)

## 思路

逐行把矩阵转成柱状图高度数组，每行用单调递增栈求最大矩形面积（遇更矮的柱子就弹栈并结算宽度），行间取最大值。

## 复杂度

- 时间 O(m·n)，空间 O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。