cmake_minimum_required(VERSION 3.20)

project(leetcode-asm LANGUAGES C ASM_NASM)

if(WIN32)
    message(FATAL_ERROR
        "This project targets the System V x86-64 ABI used by Linux. "
        "Please build inside WSL, a Linux container, or Linux CI.")
endif()

set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_ASM_NASM_OBJECT_FORMAT elf64)
set(CMAKE_ASM_NASM_FLAGS "${CMAKE_ASM_NASM_FLAGS} -Ox -Wall")

if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    set(CMAKE_BUILD_TYPE Release CACHE STRING "Build type" FORCE)
endif()

enable_testing()

add_library(leetcode_test_util INTERFACE)
target_include_directories(leetcode_test_util INTERFACE
    "${CMAKE_CURRENT_SOURCE_DIR}/include"
    "${CMAKE_CURRENT_SOURCE_DIR}/tests")

function(add_leetcode_test dir)
    string(REPLACE "-" "_" target "${dir}")
    add_executable("${target}"
        "problems/${dir}/test.c"
        "problems/${dir}/solution.asm")
    target_link_libraries("${target}" PRIVATE leetcode_test_util)
    # 只给 C 编译器加警告选项，避免把 -Wextra 传给 NASM。
    target_compile_options("${target}" PRIVATE
        "$<$<COMPILE_LANGUAGE:C>:-Wall>"
        "$<$<COMPILE_LANGUAGE:C>:-Wextra>")
    add_test(NAME "${target}" COMMAND "${target}")
endfunction()

set(LEETCODE_PROBLEMS
    0001-two-sum
    0007-reverse-integer
    0009-palindrome-number
    0013-roman-to-integer
    0014-longest-common-prefix
    0020-valid-parentheses
    0021-merge-two-sorted-lists
    0026-remove-duplicates-from-sorted-array
    0053-maximum-subarray
    0066-plus-one
    0070-climbing-stairs
    0088-merge-sorted-array
    0104-maximum-depth-of-binary-tree
    0125-valid-palindrome
    0136-single-number
    0190-reverse-bits
    0191-number-of-1-bits
    0198-house-robber
    0206-reverse-linked-list
    0283-move-zeroes
    0344-reverse-string
    0704-binary-search
    0912-sort-an-array
    0011-container-with-most-water
    0027-remove-element
    0035-search-insert-position
    0058-length-of-last-word
    0069-sqrtx
    0121-best-time-to-buy-and-sell-stock
    0242-valid-anagram
    0268-missing-number
    0383-ransom-note
    0392-is-subsequence
    0485-max-consecutive-ones
    0557-reverse-words-in-a-string-iii
    0709-to-lower-case
    0876-middle-of-the-linked-list
    0977-squares-of-a-sorted-array
    1342-number-of-steps-to-reduce-a-number-to-zero
    1480-running-sum-of-1d-array
    1528-shuffle-string
    1662-check-if-two-string-arrays-are-equivalent
    1672-richest-customer-wealth
    1684-count-the-number-of-consistent-strings
    1816-truncate-sentence
    1832-check-if-the-sentence-is-pangram
    1920-build-array-from-permutation
    1929-concatenation-of-array
    2235-add-two-integers
    2236-root-equals-sum-of-children
    0169-majority-element
    0338-counting-bits
    0367-valid-perfect-square
    0389-find-the-difference
    0448-find-all-numbers-disappeared-in-an-array
    0461-hamming-distance
    0476-number-complement
    0520-detect-capital
    0605-can-place-flowers
    0657-robot-return-to-origin
    0693-binary-number-with-alternating-bits
    0700-search-in-a-binary-search-tree
    0724-find-pivot-index
    0747-largest-number-at-least-twice-of-others
    0771-jewels-and-stones
    0349-intersection-of-two-arrays
    0350-intersection-of-two-arrays-ii
    0414-third-maximum-number
    0441-arranging-coins
    0492-construct-the-rectangle
    0496-next-greater-element-i
    0575-distribute-candies
    0645-set-mismatch
    0674-longest-continuous-increasing-subsequence
    0682-baseball-game
    0717-1-bit-and-2-bit-characters
    0744-find-smallest-letter-greater-than-target
    0746-min-cost-climbing-stairs
    0766-toeplitz-matrix
    0896-monotonic-array
    0226-invert-binary-tree
    0231-power-of-two
    0258-add-digits
    0263-ugly-number
    0292-nim-game
    0326-power-of-three
    0342-power-of-four
    0345-reverse-vowels-of-a-string
    0387-first-unique-character-in-a-string
    0409-longest-palindrome
    0415-add-strings
    0434-number-of-segments-in-a-string
    0463-island-perimeter
    0504-base-7
    0507-perfect-number
    0509-fibonacci-number
    0521-longest-uncommon-subsequence-i
    0551-student-attendance-record-i
    0598-range-addition-ii
    0617-merge-two-binary-trees
    0234-palindrome-linked-list
    0237-delete-node-in-a-linked-list
    0404-sum-of-left-leaves
    0405-convert-a-number-to-hexadecimal
    0559-maximum-depth-of-n-ary-tree
    0628-maximum-product-of-three-numbers
    0633-sum-of-square-numbers
    0680-valid-palindrome-ii
    0762-prime-number-of-set-bits-in-binary-representation
    0844-backspace-string-compare
    0561-array-partition
    0665-non-decreasing-array
    0671-second-minimum-node-in-a-binary-tree
    0696-count-binary-substrings
    0697-degree-of-an-array
    0728-self-dividing-numbers
    0806-number-of-lines-to-write-string
    0821-shortest-distance-to-a-character
    0836-rectangle-overlap
    0860-lemonade-change
    0905-sort-array-by-parity
    0908-smallest-range-i
    0917-reverse-only-letters
    0922-sort-array-by-parity-ii
    0941-valid-mountain-array
    0961-n-repeated-element-in-size-2n-array
    0965-univalued-binary-tree
    0997-find-the-town-judge
    1009-complement-of-base-10-integer
    1108-defanging-an-ip-address
)

foreach(problem IN LISTS LEETCODE_PROBLEMS)
    if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/problems/${problem}/solution.asm")
        add_leetcode_test("${problem}")
    endif()
endforeach()
