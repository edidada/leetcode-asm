# 3411. Maximum Subarray With Equal Products

[LeetCode](https://leetcode.com/problems/maximum-subarray-with-equal-products/)

## 思路

题目保证 `nums[i] <= 10`，而 `1..10` 的最小公倍数不超过 2520，且
`lcm <= product` 恒成立。因此枚举左端点、向右扩展时：

- 维护 `product`（64 位）和 `lcm`；
- 一旦 `product > 1e9`，继续扩展只会让乘积更大，不可能再与 lcm 相等，
  直接结束本次扩展；
- 每当 `product == lcm` 就用当前长度更新答案。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
