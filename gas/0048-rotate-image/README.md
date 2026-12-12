# 48. Rotate Image

[LeetCode](https://leetcode.com/problems/rotate-image/)

## 思路

顺时针旋转 90 度可以拆成两步，且两步都能原地做：

1. 沿主对角线转置：只遍历 `j > i`，交换 `matrix[i][j]` 与 `matrix[j][i]`；
2. 逐行左右反转：每行用双指针对调首尾。

`matrix` 是行指针数组，行内元素按 4 字节索引；转置时先取出行首指针 `row_i`，避免反复做二级寻址。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（官方样例 + 200 组随机与朴素映射对拍，尺寸 1..20）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
