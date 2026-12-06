# 2064. Minimized Maximum of Products Distributed to Any Store

[LeetCode](https://leetcode.com/problems/minimized-maximum-of-products-distributed-to-any-store/)

## 思路

二分「单店最多分到的商品数」x。对每种商品数量 q，至少需要 `ceil(q / x)` 家店；如果所有商品所需店数之和不超过 n，则 x 可行。答案具有单调性，二分最小可行值即可。

## 复杂度

- 时间：O(m log(max q))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
