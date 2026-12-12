# 118. Pascal's Triangle

[LeetCode](https://leetcode.com/problems/pascals-triangle/)

## 思路

逐行构造。每行 `malloc` `i+1` 个 int，首尾置 1，中间元素取上一行同列与前一项之和。行指针数组与列宽数组也都用 `malloc` 分配，最后回写 `returnSize` 与 `returnColumnSizes`。

## 复杂度

- 时间 O(n·2^n) 级别或按题目规模（见实现），空间 O(输出规模)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
