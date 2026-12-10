# 1237. Find Positive Integer Solution for a Given Equation

[LeetCode](https://leetcode.com/problems/find-positive-integer-solution-for-a-given-equation/)

## 思路

`customfunction` 对 `x`、`y` 都单调递增，因此可以用双指针式搜索：`x` 从 1 开始递增，`y` 从 1000 开始。

对当前的 `(x, y)`：

- 若 `f(x,y) == z`，记录答案，并 `x++`；
- 若 `f(x,y) < z`，`x++` 使函数值变大；
- 若 `f(x,y) > z`，`y--` 使函数值变小。

每个组合最多被访问一次，总共不超过 2000 次调用。

## 复杂度

- 时间：O(x + y)，上限 2000 次函数调用
- 空间：O(答案个数)
## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
