package test

import "core:fmt"
print :: fmt.println

main :: proc() {
    print(add_strings("123", "456"))

    free_all(context.temp_allocator)

    // OUTPUT:
    // 579
}


// simple, 'first way I thought of' solution
// Average Time in Debug Build:      425 ns
// Average Time in Optimized Build:   63 ns
add_strings :: proc(s1, s2: string) -> string {
    s1_int := int_cast(s1)
    s2_int := int_cast(s2)

    total := s1_int + s2_int

    return str(total)
}

// another solution
// Average Time in Debug Build:      1051 ns
// Average Time in Optimized Build:   162 ns
add_strings_01 :: proc(s1, s2: string) -> string {
    i := len(s1) - 1
    j := len(s2) - 1
    carry := 0
    result := ""

    for (i >= 0 || j >= 0 || carry > 0) {
        digit1 := int(s1[i] - '0') if i >= 0 else 0
        digit2 := int(s2[j] - '0') if j >= 0 else 0

        sum := digit1 + digit2 + carry
        carry = sum / 10
        result = concatenate_strings(str(sum % 10), result)

        i -= 1
        j -= 1
    }

    return result
}
