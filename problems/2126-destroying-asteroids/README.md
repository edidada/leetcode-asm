# 2126. Destroying Asteroids

[LeetCode](https://leetcode.com/problems/destroying-asteroids/)

## 思路

先把小行星按质量升序排序，然后从小到大依次吸收。若当前质量小于下一颗小行星则无法继续，返回 `false`；全部吸收则返回 `true`。累加后的质量可能超过 32 位，内部用 64 位保存。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
