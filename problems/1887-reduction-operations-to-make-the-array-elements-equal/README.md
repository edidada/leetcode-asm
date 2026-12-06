# 1887. Reduction Operations to Make the Array Elements Equal

[LeetCode](https://leetcode.com/problems/reduction-operations-to-make-the-array-elements-equal/)

## 思路

排序后，每个元素最终都要降到数组最小值。一个元素需要经过它下面所有不同的
取值层级，每经过一层就是一次操作。

扫描排序后的数组：相邻元素不同时层级加一，当前元素贡献的操作数就是它的层级。
把所有元素的层级累加即为答案。相等元素层级相同，不需要额外处理。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
