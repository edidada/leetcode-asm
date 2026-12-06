# 2033. Minimum Operations to Make a Uni-Value Grid

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-a-uni-value-grid/)

## 思路

每次操作改变 `x`，所以若所有元素模 `x` 的余数不同则无解。把所有元素除以 `x` 后，问题变成把数组变成同一个值的最小绝对距离和；最优目标值是中位数。

## 复杂度

- 时间：O(m × n log(m × n))
- 空间：O(m × n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
