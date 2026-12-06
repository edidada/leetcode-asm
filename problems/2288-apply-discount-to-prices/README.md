# 2288. Apply Discount to Prices

[LeetCode](https://leetcode.com/problems/apply-discount-to-prices/)

## 思路

按空格切分句子，逐个判断单词是否为价格：必须以 `$` 开头，且 `$` 后面全是数字。

对于价格，先解析出整数金额 `value`。折后金额为：

```text
value * (100 - discount) / 100
```

因为 `value` 和 `discount` 都是整数，可以把它换算成美分：

```text
cents = value * (100 - discount)
```

然后输出 `美元部分.美分两位`，例如 `$0.50`、`$75.00`。非价格单词原样复制。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
