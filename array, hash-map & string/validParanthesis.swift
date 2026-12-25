// Valid Parentheses (LeetCode 20) - leetcode.com/problems/valid-parentheses
// Approach: push opening brackets onto a stack; for each closing bracket, pop and check that it matches.
// Time: O(n), Space: O(n), since the stack can hold every character.

class Solution {
    func isValid(_ s: String) -> Bool {
        let pairs: [Character: Character] = [")": "(", "]": "[", "}": "{"]
        var stack: [Character] = []

        for char in s {
            if let open = pairs[char] {
                // closing bracket: it must match the last opening one
                if stack.popLast() != open { return false }
            } else {
                // opening bracket
                stack.append(char)
            }
        }

        // anything left over was never closed
        return stack.isEmpty
    }
}
