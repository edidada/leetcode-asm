# 3453. Separate Squares I（GAS 版）

[LeetCode](https://leetcode.com/problems/separate-squares-i/)

## 思路

答案随水平线 y 单调：线下面积是 y 的单调不减函数。先算出总面积的一半，然后对 y 二分（200 次迭代足够到 1e-5），每次 O(n) 计算线下面积：每个正方形贡献 l * clamp(y - y_i, 0, l)。注意重叠区域按重叠次数重复计入。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log(1/eps))
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
