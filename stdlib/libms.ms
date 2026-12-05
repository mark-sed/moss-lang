d"""
Moss standard library
author: Marek Sedlacek
copyright: Copyright 2024 Marek Sedlacek. All rights reserved.
           See accompanied LICENSE file.
"""

__LIB_MS_VERSION = "0.2.0"

@internal_bind(Int)
class __Int {
    d"""
    Integer (whole number) value.
    """
    
    @internal
    fun Int(v=0) {
        d"""
        Converts value `v` into Int.
        If `v` is not Int, Float or Object which contains __Int function then
        TypeError is raised.
        When converting Float, then the decimal part is cut of, not rounded.
        """
    }

    @internal
    fun Int(v:String, base:[::Int]=10) {
        d"Converts String value `v` of number base `base` into na Int."
    }

    @internal
    fun bit_count() {
        d"""
        Return the number of ones in the binary representation of the absolute
        value of this integer. This is also known as the population count.
        """
    }

    @internal
    fun bit_length() {
        d"""
        Return the number of bits necessary to represent this Int in binary,
        excluding the sign and leading zeros (so `x.bit_length()` == 
        `-x.bit_length()`).
        """
    }

    @internal
    @static_method
    fun from_bytes(bytes:Bytes, byte_order:String="big", signed:Bool=false) {
        d"""
        Converts bytes into Int.
        """
    }

    // TODO: Add enum for byte_order?
    @internal
    fun to_bytes(length:[::Int]=1, byte_order:String="big", signed:Bool=false) {
        d"""
        Return Bytes object representing an integer.
        """
    }
}

@internal_bind(Float)
class __Float {
    d"""
    Floating point value.
    Internally this is double precision floating point with accordance with
    IEEE 754.
    """

    @internal
    fun Float(v=0.0) {
        d"""
        Converts value `v` into Float value.
        If `v` is not Float, Int, String or Object which contains __Float
        function then TypeError is raised.
        If `v` is a String value then it has to be in base 10 format or base 16,
        but prefixed "0x".
        """
    }

    @internal
    fun as_int_ratio() {
        d"""
        Returns a List of two Ints `[numerator, denominator]` such that:
            this = numerator / denominator
        """
    }

    @internal
    fun format(pattern:String) {
        d"""
        Returns this float as a string formatted based on `pattern`.
        This pattern uses C printf format (without %) and has to be only the
        format and nothing else.
        If the format is incorrect, then ValueError is raised.
        """
    }
}

@internal_bind(Bool)
class __Bool {
    d"""
    Boolean value with 2 possible singleton values - true or false. 
    """

    @internal
    fun Bool(v=false) {
        d"""
        Converts value `v` into Bool value (true or false).
        TypeError is raised if `v` is not one of these types or Object which
        contains __Bool function:
          - Bool.
          - Int -- 0 is false, other are true.
          - Float -- 0.0 is false, other are true.
          - NilType (nil) -- always false.
          - String -- empty string is false, otherwise it's true.
          - List -- empty list is false, otherwise it's true.
          - Dict -- empty dict is false, otherwise it's true.
        """
    }
}

@internal_bind(String)
class __String {
    d"""
    String value which can contain UNICODE values.
    """

    @internal
    fun String(v="") {
        d"""
        Converts value `v` into String.
        This functions behaves the same as concatinating with empty String and
        will always succeed for any type, as
        __String method is called or implicit to string converter is used.
        """
    }

    @internal
    fun capitalize() {
        d"""
        Makes the first letter uppercase and the rest of the String lowercase.
        This function works with UNICODE.
        """
    }

    fun center(width:Int, fill_char:String=" ") {
        d"""
        Extends this string to length `width` and places this string in the
        center padded by character `fill_char`.
        If `fill_char` is not 1 character long then TypeError is raised.
        If `width` is less or equal to length of this string then this string
        is returned.
        """
        if (length(fill_char) != 1)
            raise TypeError("The fill character has to be exactly 1 character long.\n")
        len = length(this)
        if (width <= len)
            return this
        total_padding = width - len
        left_padding = total_padding / 2
        right_padding = total_padding - left_padding  // extra goes to the right

        return (fill_char * left_padding) ++ this ++ (fill_char * right_padding)
    }

    @internal
    fun count(sub:String) {
        d"""
        Returns number of non-overlapping occurrences of `sub` in this string.
        """
    }

    fun empty() {
        d"Returns true if String is empty, false otherwise."
        return this.length() == 0
    }

    fun ends_with(suffix:String) {
        d"Returns true if this string has suffix `suffix`."
        len = length(suffix)
        return length(this) >= len && this[-len..0] == suffix
    }

    fun expand_tabs(tab_size:Int=8) {
        d"""
        Replaces tabs with spaces according to `tab_size`.
        This expansion keeps the tab alignments so when called on "a\tb" with
        `tab_size=8` there will be 7 spaces between the letters.
        """
        result = []
        col = 0

        for (ch : this) {
            if (ch == "\t") {
                spaces = tab_size - (col % tab_size)
                ~result.append(" " * spaces)
                col += spaces
            } else {
                ~result.append(ch)
                if (ch == "\n" or ch == "\r")
                    col = 0
                else
                    col += 1
            }
        }

        return "".join(result)
    }

    @internal
    fun index(value:String) {
        d"""
        Returns index of `value` in this String.
        """
    }

    fun index(value:String, start:Int, end:Int) {
        d"""
        Returns index of `value` in this String.
        If `start` is specified then finding starts from this index.
        If `end` is specified then finding ends at this index.
        """
        inx = this[start..end].index(value)
        if (inx <= -1)
            return inx
        return inx + start
    }

    @internal
    fun isalpha() {
        d"""
        Returns true if all the characters in the String are alphabetic.
        This function works with UNICODE in current locale.
        """
    }

    @internal
    fun isalnum() {
        d"""
        Returns true if all the characters in the String are alphabetic
        or numeric.
        This function works with UNICODE in current locale.
        """
    }

    @internal
    fun isascii() {
        d"""
        Returns true if all characters in the String are ASCII (their value is
        less than 128). True will be returned for an empty string.
        """
    }

    @internal
    fun isdigit() {
        d"Returns true if all the characters in the String are digits."
    }

    @internal
    fun islower() {
        d"""
        Returns true if all the characters in the String are lowercase.
        This function works with UNICODE in current locale.
        """
    }

    @internal
    fun isprintable() {
        d"Returns true if all the characters in the String are printable."
    }

    @internal
    fun isspace() {
        d"""
        Returns true if all the characters in this string are whitespace 
        (' ', '\f', '\n', '\r', '\t', '\v'). This function works with UNICODE
        in current locale.
        """
    }

    @internal
    fun isupper() {
        d"""
        Returns true if all the characters in the String are uppercase.
        This function works with UNICODE in current locale.
        """
    }

    fun join(iterable) {
        d"""
        Converts values in `iterable` into String and concatenates these values
        together using this String as the connector.
        Example:
        ```
        ", ".join([1,2,3,4])
        ```
        """
        // TODO: Internal candidate
        r = ""
        first = true
        for (i: iterable) {
            if (first) { 
                r ++= i
                first = false
            }
            else r ++= this ++ i
        }
        return r
    }

    @internal
    fun length() {
        d"Returns amount of characters in this string."
    }

    fun ljust(width:Int, fill_char:String=" ") {
        d"""
        Returns right-justified string of length `width` with padding
        `fill_char` on the right.
        If `fill_char` is not exactly 1 character long, then TypeError is
        raised.
        """
        if (length(fill_char) != 1)
            raise TypeError("The fill character has to be exactly 1 character long.\n")

        len = length(this)
        if (width <= len)
            return this

        padding = width - len
        return this ++ (fill_char * padding)
    }

    @internal
    fun lstrip(chars:[String,NilType]=nil) {
        d"""
        Remove leading characters from this string according to characters in
        String `chars`.
        If `chars` is `nil`, then this removes whitespace (' ', '\f', '\n',
        '\r', '\t', '\v') characters from start of this String.
        """
    }

    @internal
    fun lower() {
        d"""
        Converts all the string letters into lowercase.
        This function works with UNICODE.
        """
    }

    @internal
    fun multi_replace(mapping:List) {
        d"""
        Replaces all substrings in `mapping` element at index 0 with string at
        index 1.
        @param mapping List of mappings of value to replace with value to 
                replace it with. So it should be a list of pairs
                (lists of size 2). 
        Example:
        ```
        angles = "a: 45°, b: 75°"
        angles.multi_replace([["a", "alfa"], ["b", "beta"]])
        ```
        """
    }

    fun partition(sep:String) {
        d"""
        Splits this string into 3 parts divided by separator `sep`.
        Returns List of 3 values, `[<text before separator>, <separator>, <text
        after the separator>]`.
        If `sep` is not present then the results is [this, "", ""].
        If `sep` is empty string then ValueError is raised.
        """
        if (sep == "")
            raise ValueError("Empty separator.\n")
        
        idx = this.index(sep)
        if (idx == -1)
            return [this, "", ""]

        return [this[0..idx], sep, this[idx + length(sep)..length(this)]]
    }

    fun remove_prefix(prefix:String) {
        d"""
        Returns this string with removed prefix `prefix` if it starts with it,
        if not then this string is returned unchanged.
        Only one occurrence is removed.
        """
        len = length(prefix)
        if (this[0..len] == prefix)
            return this[len..length(this)]
        return this
    }

    fun remove_suffix(suffix:String) {
        d"""
        Returns this string with removed suffix `suffix` if it ends with it,
        if not then this string is returned unchanged.
        Only one occurrence is removed.
        """
        len = length(suffix)
        this_len = length(this)
        if (this_len >= len && this[-len..0] == suffix)
            return this[0..this_len-len]
        return this
    }

    @internal
    fun replace(target:String, value:String, count:Int=-1) {
        d"""
        Replaces all the substrings equal to `target` with `value`.
        When `count` is specified, then this replacing will happen that many
        times.
        This returns a new String.
        """
    }

    fun reverse() = this[-1..-this.length()-1]

    @internal
    fun rindex(value:String) {
        d"""
        Returns last index of `value` in this String.
        """
    }

    fun rindex(value:String, start:Int, end:Int) {
        d"""
        Returns last index of `value` in this String.
        If `start` is specified then finding starts from this index.
        If `end` is specified then finding ends at this index.
        """
        inx = this[start..end].rindex(value)
        if (inx <= -1)
            return inx
        return inx + start
    }

    fun rjust(width:Int, fill_char:String=" ") {
        d"""
        Returns right-justified string of length `width` with padding
        `fill_char` on the right.
        If `fill_char` is not exactly 1 character long, then TypeError is
        raised.
        """
        if (length(fill_char) != 1)
            raise TypeError("The fill character has to be exactly 1 character long.\n")

        len = length(this)
        if (width <= len)
            return this

        padding = width - len
        return (fill_char * padding) ++ this
    }

    fun rpartition(sep:String) {
        d"""
        Splits this string into 3 parts divided by separator `sep` when
        iterating from the back (in reverse).
        Returns List of 3 values, `[<text before separator>, <separator>, <text
        after the separator>]`.
        If `sep` is not present then the results is [this, "", ""].
        If `sep` is empty string then ValueError is raised.
        """
        if (sep == "")
            raise ValueError("Empty separator.\n")
        
        idx = this.rindex(sep)
        if (idx == -1)
            return ["", "", this]

        return [this[0..idx], sep, this[idx + length(sep)..length(this)]]
    }

    @internal
    fun rsplit(sep:[String,NilType]=nil, max_split:Int=-1) {
        d"""
        Returns a list of strings, using `sep` as the delimiter string when
        parsing from the back (in reverse).
        If `sep` is nil, then whitespace is used as the separator.
        If `sep` in empty, then string is split at every character.
        If `max_split` is non-negative number then split is done this many times.
        """
    }

    @internal
    fun rstrip(chars:[String,NilType]=nil) {
        d"""
        Remove trailing characters from this string according to characters in
        String `chars`.
        If `chars` is `nil`, then this removes whitespace (' ', '\f', '\n',
        '\r', '\t', '\v') characters from end of this String.
        """
    }

    @internal
    fun trim_indent() {
        d"""
        Removes a common minimal indent across all lines and removes the first
        and last lines if they are blank.
        """
    }

    @internal
    fun trim_margin(prefix:String) {
        d"""
        Trims leading whitespace characters followed by `prefix` from every line
        and removes first and last lines if they are blank.
        """
    }

    @internal
    fun split(sep:[String,NilType]=nil, max_split:Int=-1) {
        d"""
        Returns a list of strings, using `sep` as the delimiter string.
        If `sep` is nil, then whitespace is used as the separator.
        If `sep` in empty, then string is split at every character.
        If `max_split` is non-negative number then split is done this many times.
        """
    }

    @internal
    fun split_lines(keep_ends:Bool=false) {
        d"""
        Splits string on "\\n", "\\r" or "\\r\\n" and returns list of these
        values.
        If `keep_ends` is true then strings in list will contain the end of the
        line at the end.
        """
    }

    fun starts_with(prefix:String) {
        d"Returns true if this string has prefix `prefix`."
        return this[0..length(prefix)] == prefix
    }

    @internal
    fun strip(chars:[String,NilType]=nil) {
        d"""
        Remove leading and trailing characters from this string according to
        characters in String `chars`.
        If `chars` is `nil`, then this removes whitespace (' ', '\f', '\n',
        '\r', '\t', '\v') characters from start and end of this String.
        """
    }

    @internal
    fun swapcase() {
        d"""
        Returns version of this String where lowercase letters are changed to
        uppercase and vice versa.
        This function works with UNICODE.
        """
    }

    @internal
    fun upper() {
        d"""
        Converts all the string letters into uppercase.
        This function works with UNICODE.
        """
    }

    @internal
    fun __iter() {}
}

@internal_bind(StringIterator)
class __StringIterator {
    d"Iterator for String objects."

    @internal
    fun StringIterator(value:String) {}

    @internal
    fun __next() {}

    @internal
    fun __iter() {}
}

@internal_bind(Note)
class __Note : String {
    d"""
    Value for outputting moss notes.
    """

    @internal
    fun Note(value:String="", format:String="txt") {
        d"""
        Creates note with format `format` and contents in `value`.
        The format controls how `value` might be parsed and processed.
        """
    }
}

@internal_bind(NilType)
class __NilType {
    d"""
    Class for singleton value nil.
    """

    @internal
    fun NilType() {
        d"Returns nil."
    }
}

@internal_bind(List)
class __List {
    d"""
    A mutable, dynamically sized, ordered sequence type that can hold
    heterogeneous elements.
    """

    @internal
    fun List() {
        d"Returns empty list."
    }
    @internal
    fun List(iterable) {
        d"Returns list with values in iterable."
    }
    @internal
    fun List(sizes:List, elem) {
        d"""
        Returns list of lists where size of each list is based on it's index in
        sizes and each element in inner most list are elem.
        """
    }

    @internal
    fun append(... v) {
        d"Appends all values in `v` to this list."
    }

    @internal
    fun clear() {
        d"""
        Removes all values from this list.
        """
    }

    fun copy() = ::copy(this)

    @internal
    fun count(val) {
        d"""
        Returns how many times does `val` appear in this list (using `==`
        operator).
        """
    }

    @internal
    fun delete(index:[Int,Range]) {
        d"Removes value at index `index` or all values in range."
    }

    fun empty() {
        d"Returns true if list has no values, false otherwise."
        return this.length() == 0
    }

    fun extend(iterable) {
        d"""
        Appends items from `iterable` to the end of this List.
        """
        for (i: iterable)
            ~this.append(i)
    }

    fun index(value) {
        d"""
        Returns index of `value` in this List.
        """
        i = 0
        for (e: this) {
            if (e == value)
                return i
            i += 1
        }
        raise ValueError(f"Value '{value}' is not in list.\n")
    }

    fun index(value, start:Int, end:Int) {
        d"""
        Returns index of `value` in this List.
        If `start` is specified then finding starts from this index.
        If `end` is specified then finding ends at this index.
        """
        inx = this[start..end].index(value)
        if (inx <= -1)
            return inx
        return inx + start
    }

    @internal
    fun insert(index:Int, value) {
        d"""
        Inserts `value` into this List before index `index`.
        If `index` > length of this List then `value` is appended at
        the end.
        If `index` <= 0 then `value` is prepended to the List.
        """
    }

    @internal
    fun length() {
        d"Return number of values in this list."
    }

    @internal
    fun pop(index:Int=-1) {
        d"""
        Removes and returns value from this list at index `index`.
        Might raise IndexError if `index` is out of bounds of this list.
        """
    }

    fun remove(value) {
        i = this.index(value)
        if (i < 0)
            raise ValueError(f"'{value}' is not present in List.\n")
        ~this.delete(i)
    }

    fun reverse() = this[-1..-this.length()-1]

    @internal
    fun sort(key=nil, reverse:Bool=false) {
        d"""
        Sorts this List in place.
        If `key` is specified then it is called with an element and the result
        is used for sorting.
        If `reverse` is true then the order is descending.
        """
    }

    @internal
    fun __iter() {}
}

@internal_bind(ListIterator)
class __ListIterator {
    d"Iterator for List object"
    
    @internal
    fun ListIterator(value:List) {}

    @internal
    fun __next() {}

    @internal
    fun __iter() {}
}

@internal_bind(Dict)
class __Dict {
    d"""
    A mutable, dynamically sized, unordered mapping type that associates
    hashable keys with arbitrary values.
    """

    @internal
    fun Dict() {
        d"Returns an empty dict."
    }
    @internal
    fun Dict(iterable) {
        d"""
        Returns a dict with pairs from iterable as its keys and values.
        `iterable` has to be a list of lists of size 2, if not then TypeError
        will be raised.
        Example:
        ```
        Dict([["a", 1], ["b", 2], ["c", 3]])
        // This will create {"a": 1, "b": 2, "c": 3}
        ```
        """
    }

    @internal
    fun clear() {
        d"Removes all value from this dictionary."
    }

    fun copy() = ::copy(this)

    fun empty() {
        d"""
        Returns true if there are no items in this dictionary, false otherwise.
        """
        return this.length() == 0
    }

    @static_method
    fun from_keys(iterable, value=nil) {
        d"""
        Creates a dictionary from `iterable` used as the keys and `value` as
        the value.
        """
        // TODO: Once length is fixed uncomment.
        // return ::Dict(zip(iterable, [value : _ = 0..length(iterable)]))
        d = {:}
        for (k: iterable) {
            d[k] = value
        }
        return d
    }

    @internal
    fun get(key, def_val=nil) {
        d"""
        Tries to extract and return `key` value from this dictionary, if it is
        not found, then def_val is returned.
        """
    }

    fun items() {
        d"Returns list of lists (pairs) from this dict."

        vals = []
        for (k, v: this) {
            ~vals.append([k, v])
        }
        return vals
    }

    fun keys() {
        d"Returns list of keys in this dict."

        ks = []
        for (k, _: this) {
            ~ks.append(k)
        }
        return ks
    }

    @internal
    fun length() {
        d"Returns number of items (key and value) in this dictionary."
    }

    @internal
    fun pop(key) {
        d"""
        Removes and returns value at key `key`, if it is not found then KeyError
        is raised.
        """
    }

    @internal
    fun pop(key, def_val) {
        d"""
        Removes and returns value at key `key`, if it is not found then def_val
        is returned.
        """
    }

    fun pop_item() {
        d"Removed key and its value from this dict and returns it."
        
        if (this.empty())
            raise KeyError("Dictionary is empty in call to 'pop_item'.\n")
        items = this.items()
        last = items[-1]
        ~this.pop(last[0])
        return last
    }

    fun remove(key) {
        d"Removes item at key `key` from the dictionary."
        ~this.pop(key)
    }

    fun set_default(key, def_val=nil) {
        d"""
        If `key` is in `Dict` return it, if not then insert `def_val` and
        return it.
        """
        if (key in this)
            return this[key]
        this[key] = def_val
        return def_val
    }

    fun update(other:[Dict, List]) {
        d"""
        Updates this dict with values in `other`.
        If `other` is a List then it is expected to be a list of pairs.
        """
        for (k, v : other) {
            this[k] = v
        }
    } 

    fun values() {
        d"Returns list of values in this dict."

        vls = []
        for (_, v: this) {
            ~vls.append(v)
        }
        return vls
    }


    @internal
    fun __iter() {}
}

@internal_bind(DictIterator)
class __DictIterator {
    d"Iterator for Dict object."
    
    @internal
    fun DictIterator(value:Dict) {}

    @internal
    fun __next() {}

    @internal
    fun __iter() {}
}

@internal_bind(Bytes)
class __Bytes {
    d"""
    Represents linear sequence of bytes.
    """

    @internal
    fun Bytes(s:String) {
        d"""
        Converts `s` into byte representation.
        """
    }
    // TODO: Constructor for Int (size) and list

    @internal
    fun __iter() {}
}

@internal_bind(BytesIterator)
class __BytesIterator {
    d"Iterator for Bytes object."
    
    @internal
    fun BytesIterator(value:Bytes) {}

    @internal
    fun __next() {}

    @internal
    fun __iter() {}
}

@internal_bind(FunctionListIterator)
class __FunctionListIterator {
    d"Iterator for FunctionList."
    
    @internal
    fun FunctionListIterator(value:FunctionList) {}

    @internal
    fun __next() {}

    @internal
    fun __iter() {}
}

@internal_bind(Range)
class __Range {
    d"""
    Represents arithmetic progression of integers.
    Range can be ascending or descending with variable size step.
    """

    fun Range(start:Int, end:Int, step:[Int,NilType]=nil) {
        d"""
        Creates range from `start` with step `step` (1 or -1 if nil) and end
        `end` (it is not included).
        If `end` is less than `start` and `step` is nil, then `step` is -1
        (range goes down).
        """
        this.start = start
        this.end = end
        if (step != nil)
            this.step = step
        else if (start <= end)
            this.step = 1
        else
            this.step = -1
        this.i = start
    }

    fun Range(end:Int) {
        d"""
        Creates range from 0 to `end` with step 1 or -1.
        """
        this.start = 0
        this.end = end
        if (this.start < end)
            this.step = 1
        else
            this.step = -1
        this.i = this.start
    }

    fun __iter() {
        return this.start, this.start+this.step..this.end
    }

    fun __next() {
        if (this.step >= 0 and this.i >= this.end) raise StopIteration()
        if (this.step < 0 and this.i <= this.end) raise StopIteration()
        r = this.i
        this.i = this.i + this.step
        return r
    }
}

class Enumerate {
    d"""
    Encloses an iterable in a new iterable with corresponding indices to values.
    The new values are pairs [index, value].
    """

    fun Enumerate(iterable, start:Int=0) {
        d"Creates an enumeration from iterable with starting index `start`."
        this.iterable = iterable
        this.start = start
        this.i = start
        this.iter = iterable.__iter()
    }

    fun __iter() {
        return Enumerate(this.iterable, this.start)
    }

    fun __next() {
        r = [this.i, this.iter.__next()]
        this.i += 1
        return r
    }
}

class Complex {
    fun Complex(real:[Int,Float]=0, imag:[Int,Float]=0) {
        d"""
        Complex number with real and imaginary part.
        These parts might be Int or Float.
        """
        this.real = real
        this.imag = imag
    }

    // TODO:
    // @internal
    //fun Complex(value:String) {}

    fun (==)(other:Complex) {
        return this.real == other.real and this.imag == other.imag
    }
    fun (==)(other:[Float,Int]) {
        return this.real == other and this.imag == 0
    }

    fun (!=)(other:Complex) {
        return this.real != other.real or this.imag != other.imag
    }
    fun (!=)(other:[Float,Int]) {
        return this.real != other or this.imag != 0
    }

    fun (+)(other:Complex) {
        return ::Complex(this.real + other.real, this.imag + other.imag)
    }
    fun (+)(other:[Float,Int]) {
        return ::Complex(this.real + other, this.imag)
    }

    fun (-)(other:Complex) {
        return ::Complex(this.real - other.real, this.imag - other.imag)
    }
    fun (-)(other:[Float,Int]) {
        return ::Complex(this.real - other, this.imag)
    }
    fun (-)() {
        return ::Complex(-this.real, -this.imag)
    }

    fun (*)(other:Complex) {
        r = this.real * other.real - this.imag * other.imag
        i = this.real * other.imag + this.imag * other.real
        return ::Complex(r, i)
    }
    fun (*)(other:[Float,Int]) {
        return ::Complex(this.real * other, this.imag * other)
    }

    fun (/)(other:Complex) {
        denom = other.real ^ 2.0 + other.imag ^ 2.0
        if (denom == 0)
            raise DivisionByZeroError("Complex division by zero")
        r = (this.real * other.real + this.imag * other.imag) / denom
        i = (this.imag * other.real - this.real * other.imag) / denom
        return ::Complex(r, i)
    }
    fun (/)(other:[Float,Int]) {
        denom = other ^ 2.0
        if (denom == 0)
            raise DivisionByZeroError("Complex division by zero")
        r = (this.real * other) / denom
        i = (this.imag * other) / denom
        return ::Complex(r, i)
    }

    @internal
    fun (^)(other:[Int,Float,Complex]) {
    }

    fun __String() {
        return this.real ++ (this.imag >= 0 ? "+" : "") ++ this.imag ++ "i"
    }
}

@internal_bind(Type)
class __Type {
    d"""
    Class for representing class type.
    The type of Type is itself (Type).
    """
    //@internal
    //fun Type() { }
}

@internal
fun vardump(value) {
    d"""
    Returns formatted internal info of `value` for outputting/inspecting.
    """
}

@internal
fun print(... msgs, end="\n", separator=" ", file:[File,NilType]=nil, flush:Bool=false) {
    d"""
    Outputs `msgs` values separated by `separator` and ended with `end`.
    Print is not outputting, it is not affected by formatters, generators nor
    converters.
    """
}

@internal
fun input(prompt="") {
    d"""
    Prints `prompt` to stdout and awaits user input from stdin.
    """
}

fun exit(code=0) {
    d"""
    Terminates this program with exit code `code`.
    This is internally done by raising SystemExit exception.
    """
    raise SystemExit(code)
}

@internal
fun round(n:[Int,Float], ndigits:[Int,NilType]=nil) {
    d"""
    Rounds `n` to number of digits `ndigits`.
    If `ndigits` is nil, then `n` is rounded to Int.
    When rounding using `Int`, then the decimal part is cut of, this function
    rounds.
    """
}

@internal
fun copy(obj) {
    d"""
    Does shallow copy of `obj`.
    """
}

@internal
fun hash(obj) {
    d"""
    Returns a hash of `obj`.
    If `obj` is an object then `__hash` method is called.
    """
}

@internal
fun type(obj) {
    d"""
    Returns type (class) of `obj`.
    """
}

@internal
fun id(obj) {
    d"""
    Returns unique id of `obj`.
    Immutable constants may be shared/interned, meaning that id() on primitive
    constants (e.g: `id(4242)`) is not stable or guaranteed unique.
    Note id of nil, true and false is always the same for each instance of these
    values in one run.
    """
}

@internal
fun isinstance(obj, types) {
    d"""
    Returns true if `obj` is instance of class `type` or one of the classes in
    list of classes `types`.
    Parameter `types` has to be a class or List of classes, otherwise TypeError
    will be raised.
    """
}

@internal
fun issubclass(cls:Type, types) {
    d"""
    Returns true if class `cls` is a subclass (inherits from) of class `type` or
    one of the classes in list of classes `types`.
    Parameter `types` has to be a class or List of classes, otherwise TypeError
    will be raised.
    """
}

@internal
fun attrs() {
    d"""
    Returns a list of names of symbols in the current scope.
    """
}
@internal
fun attrs(obj) {
    d"Returns a list of names of attributes in obj."
}

@internal
fun hasattr(obj, name:String) {
    d"Returns true if value `obj` contains attribute `name`."
}

@internal
fun getattr(obj, name:String) {
    d"Returns value of attribute `name` in value `obj`."
}

@internal
fun setattr(obj, name:String, value) {
    d"Sets attribute `name` in `obj` to value `value`."
}

@internal
fun delattr(obj, name:String) {
    d"""
    Deletes attribute `name` from `obj`.
    If `obj` is not modifiable or attribute does not exits, then AttributeError
    will be raised.
    """
}

@internal
fun locals() {
    d"""
    Returns dict of current scope symbols and their values.
    """
}

@internal
fun globals() {
    d"""
    Returns dict of global scope symbols and their values.
    """
}

@internal
fun callable(obj) {
    d"Returns true if `obj` can be called."
}

@internal
fun lshift(a:Int, count:Int) {
    d"""
    Returns `a` shifted left by the amount in `count`.
    """
}

@internal
fun rshift(a:Int, count:Int) {
    d"""
    Returns `a` shifted right by the amount in `count`.
    """
}

fun all(iterable, test:Function) {
    d"""
    Returns true if all values in `iterable` when passed into `test` return
    true.
    True will be returned also for empty iterable.
    """
    for (i : iterable) {
        if (not test(i))
            return false
    }
    return true
}

fun all(iterable) {
    d"""
    Returns true if all values in `iterable` are true.
    True will be returned also for empty iterable.
    """
    for (i: iterable) {
        if (not i)
            return false
    }
    return true
}

fun any(iterable, test:Function) {
    d"""
    Returns true if at least one value in `iterable` when passed into `test`
    returns true.
    True will be returned also for empty iterable.
    """
    for (i : iterable) {
        if (test(i))
            return true
    }
    return false
}

fun any(iterable) {
    d"""
    Returns true if at least one value in `iterable` is true.
    True will be returned also for empty iterable.
    """
    for (i: iterable) {
        if (i)
            return true
    }
    return false
}

fun length(iterable) {
    d"Returns amount of values in iterable."
    l = 0
    for (_: iterable)
        l += 1
    return l
}

// TODO: Change to not require [] operator
fun zip(... iterables) {
    d"""
    Takes one or more iterables and returns a iterable of lists, where the i-th
    list contains the i-th element from each input list. Stops when the
    shortest iterable is exhausted.
    """
    min_len = min([length(i) : i = iterables])
    return [[lst[i] : lst = iterables] : i = 0..min_len]
}

fun map(func, ... iterables) {
    d"""
    Make an iterator that computes the function using arguments from
    each of the iterables.  Stops when the shortest iterable is exhausted.
    """
    result = []
    for (args : zip(<<iterables)) {
        ~result.append(func(<<args))
    }
    return result
}

fun filter(func, iterable) {
    d"""
    Returns a list of those items in `iterable`, which returned true when
    passed into `func`.
    """
    result = []
    for (item : iterable) {
        if(func(item))
            ~result.append(item)
    }
    return result
}

fun iter(iterable) {
    d"""
    Returns iterator for `iterable`.
    """
    return iterable.__iter()
}

fun next(iterator) {
    d"""
    Calls __next on `iterator`.
    """
    return iterator.__next()
}

space {
    enum ValType {
        MISSING,
        NONE
    }
}

// TODO: Can be optimized
fun max(iterable, key=nil, def_val=ValType.MISSING) {
    d"""
    Returns maximum value from iterable.
    If key is not nil, then it is used to compare values from iterable.
    When iterable is empty then def_val is returned if passed in, ValueError is
    raised otherwise.
    """
    curr_max = ValType.NONE
    for (i: iterable) {
        if (curr_max == ValType.NONE || (key != nil && key(i) > key(curr_max)) || i > curr_max) {
            curr_max = i
        }
    }
    if (curr_max == ValType.NONE && def_val != ValType.MISSING)
        return def_val
    else if (curr_max == ValType.NONE)
        raise ValueError("max() iterable is empty\n")
    return curr_max
}

fun min(iterable, key=nil, def_val=ValType.MISSING) {
    d"""
    Returns minimum value from iterable.
    If key is not nil, then it is used to compare values from iterable.
    When iterable is empty then def_val is returned if passed in, ValueError is
    raised otherwise.
    """
    curr_max = ValType.NONE
    for (i: iterable) {
        if (curr_max == ValType.NONE || (key != nil && key(i) < key(curr_max)) || i < curr_max) {
            curr_max = i
        }
    }
    if (curr_max == ValType.NONE && def_val != ValType.MISSING)
        return def_val
    else if (curr_max == ValType.NONE)
        raise ValueError("max() iterable is empty\n")
    return curr_max
}

@internal
fun chr(i:Int) {
    d"""
    Returns UNICODE string corresponding to integer value `i`.
    ValueError is raised if i < 0 or i > 0x10ffff.
    """
}

@internal
fun ord(c:String) {
    d"""
    Returns ordinal value of UNICODE symbol `c`.
    If c is more than 1 symbol, then ValueError is raised.
    """
}

@internal
fun hex(number:[Int,Float]) {
    d"""
    Returns value of `number` as a hexadecimal string (hexstring).
    If `number` is negative then the hexstring will start with `-`.
    The hexstring returned is prefixed with `0x` and has no leading zeroes.
    """
}

@internal
fun oct(number:Int) {
    d"""
    Returns value of `number` as a octal string.
    If `number` is negative then the octal string will start with `-`.
    The octal string returned is prefixed with `0q` and has no leading zeroes.
    """
}

@internal
fun bin(number:Int) {
    d"""
    Returns value of `number` as a binary string.
    If `number` is negative then the binary string will start with `-`.
    The binary string returned is prefixed with `0b` and has no leading zeroes.
    """
}

fun info(v, indent:String="") {
    d"""
    Returns formatted doc string or list of pairs of [function, doc strings] for
    overloaded function.
    For multi-line doc string indentation is removed based on indentation of the
    first line.
    """
    fun get_doc(a) {
        docs = ""
        try {
            // This is needed if __doc is changed by hand and also for libms docs as those don't have correct signature.
            docs = String(a.__doc)
        } catch(e:AttributeError) {
            return ""
        }
        // Extract indentation
        splitted_all = docs.split("\n")
        if (splitted_all.length() == 1)
            splitted = splitted_all
        else {
            // Remove new lines from start and end of the doc string
            start = 0
            end = splitted_all.length()-1
            for (start : 0..splitted_all.length()) {
                if (not splitted_all[start].empty())
                    break
            }
            // Also remove ws from the end lines, no need for that
            for (i : splitted_all.length()-1..start) {
                if (not splitted_all[i].empty() && not splitted_all[i].isspace()) {
                    end = i
                    break
                }
            }
            splitted = splitted_all[start..end+1]
        }
        indent_found = ""
        for (c: splitted[0]) {
            if (not c.isspace())
                break
            indent_found ++= c
        }
        formatted = [indent ++ l.replace(indent_found, "", 1) : l = splitted]
        dstring = "\n".join(formatted)
        if (not dstring.empty() && dstring[-1] != "\n")
            return dstring++"\n"
        return dstring
    }

    if (type(v) == FunctionList) {
        docs = []
        for (f: v) {
            ~docs.append([f, get_doc(f)])
        }
        return docs;
    } else {
        return get_doc(v)
    }
}

fun help(a) {
    d"""
    Returns formatted doc string and additional type information of `a`.
    """
    import inspect
    // TODO: list attributes and their info
    txt = ""
    if (type(a) == Function) {
        txt = inspect.signature(a) ++ "\n"
        txt ++= info(a, "    ")
    } else if (type(a) == FunctionList) {
        for (f: a) {
            txt ++= inspect.signature(f) ++ "\n"
            txt ++= info(f, "    ")
            txt ++= "\n"
        }
    } else if (type(a) == Type) {
        // TODO: Add parents
        txt ++= "class " ++ inspect.name(a) ++ "\n"
        txt ++= info(a, "    ")
    } else if (type(a) == Enum) {
        en_name = inspect.name(a)
        txt ++= "enum " ++ en_name ++ " {"
        for (e: inspect.enum_values(a)) {
            txt ++= "\n        " ++ e
        }
        if (not inspect.enum_values(a).empty())
            txt ++= "\n    "
        txt ++= "}\n"
        txt ++= info(a, "    ")
    } else if (type(a) == Space) {
        txt ++= "space " ++ inspect.name(a) ++ "\n"
        txt ++= info(a, "    ")
    } else if (type(a) == Module) {
        txt ++= "Module " ++ inspect.name(a) ++ "\n"
        txt ++= info(a, "    ")
    } else {
        txt ++= info(a, "    ")
    }
    return txt
}

fun help() {
    d"""
    Interactive help utility.
    This function queries for input and runs `help` on it.
    """
    ~print("""Moss help utility
-----------------
This is an interactive moss REPL shell.
Any statement will be immediately interpreted and its output printed.
If you don't want to see the results of an expression, you can prefix it
with silent operator `~` (e.g.: `~print("hi")` and `nil` won't be printed).

Type:
  - `exit()` to quit.
  - `help(<symbol>)` to get information about symbols.
  - `info(<symbol>)` to get documentation string of a symbol.
""")
/*    
    ~print("""Moss interactive help utility.
------------------------------
You can enter a name of a module to get more information on it.
Currently this tool cannot work with expressions (e.g. "Int.Int").
Enter "q" or "quit" to exit this tool.
""")*/
}

@internal_bind(File)
class __File {
    d"""
    This class works with and represents system files.
    """

    fun File(path:String, mode:String="r") {
        d"""
        Initializes path and mode of operation with a file.
        Opening mode `mode` can be one of the following:
          - "r": reading.
          - "w": writing (overwrites a file if it exists).
          - "a": appending.
          - "rb": reading binary.
          - "wb": writing binary.
          - "ab": appending binary.
          - "r+": open/update (reading and writing).
          - "w+": writing/update.
          - "a+": append/update.
          - "r+b": reading/update binary.
          - "w+b": writing/update binary.
          - "a+b": append/update binary.
        When writing or appending to a file, which does not exist then it is
        created.
        When reading file, which does not exist, then FileNotFoundError is
        raised.
        """
        this.path = path
        this.mode = mode
    }

    @internal
    fun write(content) {
        d"""
        Writes content (converted to String if it is not already) to open file.
        """
    }

    @internal
    fun read(size:Int=-1) {
        d"""
        Reads `size` amount of bytes from this file.
        """
    }

    @internal
    fun readln(size:Int=-1) {
        d"""
        Reads one line of file.
        If `size` is specified then at most `size` bytes will be read.
        """
    }
    
    @internal
    fun seek(pos:Int) {
        d"""
        Sets this file's reading/writing position to byte `pos`.
        """
    }

    @internal
    fun seek_offset(offset:Int) {
        d"""
        Sets this file's reading/writing position to current byte position +
        `offset`.
        """
    }

    @internal
    fun readlines() {
        d"""
        Reads contents of the file and splits it by lines into a list, which it
        returns
        """
    }

    @internal
    fun open() {
        d"""
        Opens file.
        Open file has to be closed by calling close().
        """
    }

    @internal
    fun flush() {
        d"""
        Synchronizes stream buffer with its controlled output sequence.
        """
    }

    @internal
    fun close() {
        d"""
        Closes file for all operations.
        """
    }

    fun __exit() {
        ~this.close()
    }
}

fun open(path:String, mode:String="r") {
    d"""
    Opens file on path `path` in mode `mode` and returns its File object.
    This file has to be explicitly closed.
    """
    f = File(path, mode)
    ~f.open()
    return f
}

fun with_open(path:String, func, mode:String="r") {
    d"""
    Opens file on path `path` in mode `mode` and passes it into `func`, closes 
    the file and returns value from `func`.
    """
    file = open(path, mode)
    try {
        return func(file)
    } catch(v) {
        raise v
    } finally {
        ~file.close()
    }
}

@sealed
@internal_bind(cpp.cdouble)
class __cdouble {
    d"""
    Moss representation of C/C++ double type.
    """

    @internal
    fun cdouble(v:Float) {}

    @internal
    fun to_moss() {
        d"""
        Converts cdouble into Float.
        This conversion is lossless as long as C double is 64b or less on this
        machine.
        """
    }
}

@sealed
@internal_bind(cpp.cfloat)
class __cfloat {
    d"""
    Moss representation of C/C++ float type.
    """

    @internal
    fun cfloat(v:Float) {
        d"""
        Converts moss Float into C float.
        This conversion is lossy since `v` is equivalent to C double.
        """
    }

    @internal
    fun to_moss() {
        d"""
        Converts cfloat into Float.
        This conversion is lossless.
        """
    }
}

@sealed
@internal_bind(cpp.clong)
class __clong {
    d"""
    Moss representation of C/C++ long type.
    """

    @internal
    fun clong(v:Int) {}

    @internal
    fun to_moss() {
        d"""
        Converts clong into Int.
        This conversion is lossless as long as C long is 64b or less on this
        machine.
        """
    }
}

@sealed
@internal_bind(cpp.culong)
class __culong {
    d"""
    Moss representation of C/C++ unsigned long type.
    """

    @internal
    fun culong(v:Int) {}

    @internal
    fun to_moss() {
        d"""
        Converts culong into Int.
        This conversion is lossy if long is 64 bit.
        """
    }
}

@sealed
@internal_bind(cpp.cint)
class __cint {
    d"""
    Moss representation of C/C++ int type.
    """

    @internal
    fun cint(v:Int) {
        d"""
        Converts moss Int into C int.
        This conversion is lossy since `v` is equivalent to C long long.
        """
    }

    @internal
    fun to_moss() {
        d"""
        Converts cint into Int.
        This conversion is lossless.
        """
    }
}

@sealed
@internal_bind(cpp.cuint)
class __cuint {
    d"""
    Moss representation of C/C++ unsigned int type.
    """

    @internal
    fun cuint(v:Int) {
        d"""
        Converts moss Int into C unsigned int.
        This conversion is lossy since `v` is equivalent to C long long.
        """
    }

    @internal
    fun to_moss() {
        d"""
        Converts cuint into Int.
        This conversion is lossless.
        """
    }
}

@sealed
@internal_bind(cpp.cshort)
class __cshort {
    d"""
    Moss representation of C/C++ short int type.
    """

    @internal
    fun cshort(v:Int) {
        d"""
        Converts moss Int into C short int.
        This conversion is lossy since `v` is equivalent to C long long.
        """
    }

    @internal
    fun to_moss() {
        d"""
        Converts cshort into Int.
        This conversion is lossless.
        """
    }
}

@sealed
@internal_bind(cpp.cushort)
class __cushort {
    d"""
    Moss representation of C/C++ unsigned short int type.
    """

    @internal
    fun cushort(v:Int) {
        d"""
        Converts moss Int into C unsigned short int.
        This conversion is lossy since `v` is equivalent to C long long.
        """
    }

    @internal
    fun to_moss() {
        d"""
        Converts cushort into Int.
        This conversion is lossless.
        """
    }
}


@sealed
@internal_bind(cpp.cint8_t)
class __cint8_t {
    d"""
    Moss representation of C/C++ int8_t (8 bit integer) type.
    """

    @internal
    fun cint8_t(v:Int) {
        d"""
        Converts moss Int into C int8_t.
        This conversion is lossy since `v` is equivalent to C long long.
        """
    }

    @internal
    fun to_moss() {
        d"""
        Converts cint8_t into Int.
        This conversion is lossless and value is sign extended.
        """
    }
}

@sealed
@internal_bind(cpp.cuint8_t)
class __cuint8_t {
    d"""
    Moss representation of C/C++ uint8_t (8 bit unsigned integer) type.
    """

    @internal
    fun cuint8_t(v:Int) {
        d"""
        Converts moss Int into C uint8_t.
        This conversion is lossy since `v` is equivalent to C long long.
        """
    }

    @internal
    fun to_moss() {
        d"""
        Converts cuint8_t into Int.
        This conversion is lossless.
        """
    }
}

@sealed
@internal_bind(cpp.cint16_t)
class __cint16_t {
    d"""
    Moss representation of C/C++ int16_t (16 bit integer) type.
    """

    @internal
    fun cint16_t(v:Int) {
        d"""
        Converts moss Int into C int16_t.
        This conversion is lossy since `v` is equivalent to C long long.
        """
    }

    @internal
    fun to_moss() {
        d"""
        Converts cint16_t into Int.
        This conversion is lossless and value is sign extended.
        """
    }
}

@sealed
@internal_bind(cpp.cuint16_t)
class __cuint16_t {
    d"""
    Moss representation of C/C++ uint16_t (16 bit unsigned integer) type.
    """

    @internal
    fun cuint16_t(v:Int) {
        d"""
        Converts moss Int into C uint16_t.
        This conversion is lossy since `v` is equivalent to C long long.
        """
    }

    @internal
    fun to_moss() {
        d"""
        Converts cuint16_t into Int.
        This conversion is lossless.
        """
    }
}

@sealed
@internal_bind(cpp.cint32_t)
class __cint32_t {
    d"""
    Moss representation of C/C++ int32_t (32 bit integer) type.
    """

    @internal
    fun cint32_t(v:Int) {
        d"""
        Converts moss Int into C int32_t.
        This conversion is lossy since `v` is equivalent to C long long.
        """
    }

    @internal
    fun to_moss() {
        d"""
        Converts cint32_t into Int.
        This conversion is lossless and value is sign extended.
        """
    }
}

@sealed
@internal_bind(cpp.cuint32_t)
class __cuint32_t {
    d"""
    Moss representation of C/C++ uint32_t (32 bit unsigned integer) type.
    """

    @internal
    fun cuint32_t(v:Int) {
        d"""
        Converts moss Int into C uint32_t.
        This conversion is lossy since `v` is equivalent to C long long.
        """
    }

    @internal
    fun to_moss() {
        d"""
        Converts cuint32_t into Int.
        This conversion is lossless.
        """
    }
}

@sealed
@internal_bind(cpp.cint64_t)
class __cint64_t {
    d"""
    Moss representation of C/C++ int64_t (64 bit integer) type.
    """

    @internal
    fun cint64_t(v:Int) {
        d"""
        Converts moss Int into C int64_t.
        This conversion is lossy since `v` is equivalent to C long long.
        """
    }

    @internal
    fun to_moss() {
        d"""
        Converts cint64_t into Int.
        This conversion is lossless and value is sign extended.
        """
    }
}

@sealed
@internal_bind(cpp.cuint64_t)
class __cuint64_t {
    d"""
    Moss representation of C/C++ uint64_t (64 bit unsigned integer) type.
    """

    @internal
    fun cuint64_t(v:Int) {
        d"""
        Converts moss Int into C uint64_t.
        """
    }

    @internal
    fun to_moss() {
        d"""
        Converts cuint64_t into Int.
        This conversion is lossy since Int is int64_t.
        """
    }
}

@sealed
@internal_bind(cpp.cbool)
class __cbool {
    d"""
    Moss representation of C++ bool type.
    """

    @internal
    fun cbool(v:Bool) {}

    @internal
    fun to_moss() {
        d"""
        Converts cbool into Bool.
        This conversion is lossless.
        """
    }
}

@sealed
@internal_bind(cpp.cchar)
class __cchar {
    d"""
    Moss representation of C/C++ char type.
    """

    @internal
    fun cchar(v:[String,Int]) {}

    @internal
    fun to_moss() {
        d"""
        Converts C char into String.
        This conversion is lossless.
        """
    }

    @internal
    fun to_moss_int() {}
}

@sealed
@internal_bind(cpp.cuchar)
class __cuchar {
    d"""
    Moss representation of C/C++ unsigned char type.
    """

    @internal
    fun cuchar(v:[String,Int]) {}

    @internal
    fun to_moss() {
        d"""
        Converts C unsigned char into String.
        This conversion is lossless.
        """
    }

    @internal
    fun to_moss_int() {}
}

@sealed
@internal_bind(cpp.cchar_star)
class __cchar_star {
    d"""
    Moss representation of C/C++ char* type.
    """

    @internal
    fun cchar_star(v:String) {}

    @internal
    fun to_moss() {
        d"""
        Converts C char* into String.
        This conversion is lossless.
        """
    }
}

@internal
fun rand_int(min:Int, max:Int) {
    d"""
    Returns a pseudo-random integer with uniform distribution from `min` to
    `max` (both including).
    If min > max, then ValueError is raised.
    """
}

@internal
fun rand_float(min:[Float,Int]=0.0, max:[Float,Int]=1.0) {
    d"""
    Returns a pseudo-random float with uniform distribution from `min` to
    `max` (both including).
    If min > max, then ValueError is raised.
    """
}

@internal
fun sleep(seconds:[Float,Int]) {
    d"""
    Puts this thread into sleep for `seconds` time.
    `seconds` can be floating point representing a part of a second.
    """
}

space Math {
    d"""
    Space for Mathematical resources and functions.
    """

    /// π (Ludolph's number).
    pi = 3.141592653589793115997963468544185161590576171875

    /// e (Euler's number).
    e = 2.718281828459045090795598298427648842334747314453125

    /// τ (2*pi).
    tau = 6.28318530717958623199592693708837032318115234375

    /// φ (Golden ratio = (1 + 5^0.5)/2).
    phi = 1.6180339887498949025257388711906969547271728515625

    /// Euler–Mascheroni constant.
    euler_gamma = 0.57721566490153286554942724251304753124713897705078125

    @internal
    fun sin(x:[Int,Float]) {
        d"""
        Returns sine of `x`.
        """
    }

    @internal
    fun tan(x:[Int,Float]) {
        d"""
        Returns tangent of `x`.
        """
    }

    @internal
    fun cos(x:[Int,Float]) {
        d"""
        Returns cosine of `x`.
        """
    }

    fun sqrt(x) {
        d"""
        Returns square root of `x`.
        This is equal to `x^0.5`.
        """
        return x^0.5;
    }

    @internal
    fun abs(n:[Int,Float]) {
        d"""
        Returns absolute value of `n`.
        """
    }

    fun sum(nums, start:[Int,Float]=0) {
        d"""
        Returns sum of values on `nums`, if `start` is set then it will be used
        as the starting value for the sum.
        """
        for (i : nums) {
            start += i
        }
        return start
    }

    fun cumsum(nums) {
        d"Returns cumulative sum of value in `nums`."
        total = 0
        accum = []
        for (v : nums) {
            total += v
            ~accum.append(total)
        }
        return accum
    }

    @internal
    fun log(x:[Int,Float], base:[Int,Float]) {
        d"Returns logarithm of base `base` of `x`."
    }

    @internal
    fun divmod(x:[Int,Float], y:[Int,Float]) {
        d"""
        Divides `x` by `y` and returns the result and reminder as a pair of
        values (list of size 2).
        """
    }
}

space Converters {
d"""
Space for converters for moss known formats.
These converters should provide basic file generation.

These can be easily overridden by custom converters in user scope.
"""

@converter("txt", "md")
@converter("txt", "markdown")
fun txt2md(n) {
    d"Converter from text format to markdown format."

    if (type(n) != String)
        return n
    markdown_escapes = [
        ["\\", "\\\\"],
        ["`", "\\`"],
        ["*", "\\*"],
        ["_", "\\_"],
        ["{", "\\{"],
        ["}", "\\}"],
        ["[", "\\["],
        ["]", "\\]"],
        ["(", "\\("],
        [")", "\\)"],
        ["#", "\\#"],
        ["+", "\\+"],
        ["-", "\\-"],
        //[".", "\\."],
        ["!", "\\!"],
        [">", "\\>"],
        ["|", "\\|"],
        ["~", "\\~"]
    ]
    return Note(n.multi_replace(markdown_escapes), "md")
}

@converter("csv", "md")
@converter("csv", "markdown")
fun csv2md(n) {
    d"Converter from csv format to markdown format (table)."

    import csv_parser
    parser = csv_parser.CSVParser(n)
    return parser.to_md()
}

@converter("txt", "html")
@converter("txt", "html5")
@converter("txt", "html4")
fun txt2html(txt) {
    d"Converter from text format to html format."

    if (type(txt) != String)
        return txt
    // Not using &apos; to be compatible with HTML4
    replace_mappings = [
        ["&", "&amp;"],
        ["<", "&lt;"],
        [">", "&gt;"],
        ["\"", "&quot;"],
        ["'", "&#39"],
        ["\n", "<br>"]
    ]
    return Note("<p>" ++ txt.multi_replace(replace_mappings) ++ "</p>\n", "html")
}

@converter("md", "html")
@converter("md", "html5")
@converter("md", "html4")
fun md2html(txt) {
    d"Converter from markdown to html format."

    import md_parser
    parsed = md_parser.parse_md(txt)
    converted = [l.to_html() : l = parsed]
    return Note("\n".join([String(x) : x = converted]), "html")
}

@converter("csv", "html")
fun csv2html(txt) {
    d"Converter from csv to html format (table)."

    import csv_parser
    parser = csv_parser.CSVParser(txt)
    return parser.to_html()
}

@converter("csv", "json")
fun csv2json(txt) {
    d"Converter from csv to json (list of objects)."

    import csv_parser
    parsed = csv_parser.dict_reader(txt)
    // List of dicsts from csv_parser is correct json
    return parsed
}

}

space Generators {
d"""
Space for generators for moss known formats.
These generators should provide basic file generation.

These can be easily overridden by custom generators in user scope.
"""

space HTML {
    d"""
    This space holds constants used for HTML generation and conversion.
    """
    STYLE_PATH="" //< This value will be set based on the platform 
    TITLE=""
    FOOTER=nil
}

@generator("html")
fun html_gen(txts) {
    d"""
    HTML generator. This generator uses css style (specified by HTML.STYLE_PATH)
    to style the generated document.
    """

    import sys.version_info
    import time.strftime
    
    Note(f"""\
<!DOCTYPE html>
<html>
<head>{ HTML.TITLE.length() != 0 ? "<title>"++HTML.TITLE++"</title>" : "" }
    <link rel="stylesheet" href="{HTML.STYLE_PATH}">
</head>
<body>
""", "html")
    for (t: txts) {
        t
    }
    if (HTML.FOOTER == nil)
        footer = f"""Page generated on {strftime("%b %d %Y")} by <a href="https://github.com/mark-sed/moss-lang">Moss</a> {version_info.major++"."++version_info.minor++"."++version_info.patch}."""
    else
        footer = HTML.FOOTER
    Note(f"""\
</body>
{ footer.length() != 0 ? "<footer>"++footer++"</footer>" : "" }
</html>
""", "html")
}
}

@formatter
fun md(txt) {
    d"Markdown formatter - returns `txt` as Note of format md."
    return Note(txt, format="md")
}

@formatter
fun html(txt) {
    d"HTML formatter - returns `txt` as Note of format html."
    return Note(txt, format="html")
}

@formatter
fun csv(txt) {
    d"CSV formatter - returns `txt` as Note of format csv."
    return Note(txt, format="csv")
}

fun TODO(what:String="") {
    d"""
    Always throws NotImplementedError with "An operation is not implemented".
    """
    raise NotImplementedError(f"""An operation is not implemented{what.empty() ? "" : ": " ++ what}.\n""")
}

/// Exceptions
@internal_bind(Exception)
class __Exception {
    d"""
    Base class from Moss exceptions.
    Each exception holds string `msg`, which should describe the exception
    further in detail.
    """

    fun Exception(msg="") {
        this.msg = msg
    }

    fun __String() {
        return "Exception: "++this.msg
    }
}

@internal_bind(NameError)
class __NameError : Exception {
    fun __String() {
        return "NameError: " ++ this.msg
    }
}

@internal_bind(AttributeError)
class __AttributeError : NameError {
    // TODO: Perhaps set `obj` and `name` attrs
    // for easy extraction
    fun __String() {
        return "AttributeError: " ++ this.msg
    }
}

@internal_bind(ModuleNotFoundError)
class __ModuleNotFoundError : NameError {
    fun __String() {
        return "ModuleNotFoundError: " ++ this.msg
    }
}

@internal_bind(TypeError)
class __TypeError : Exception {
    fun __String() {
        return "TypeError: " ++ this.msg
    }
}

@internal_bind(AssertionError)
class __AssertionError : Exception {
    fun AssertionError(msg, line:Int) {
        ~super(msg)
        this.line = line
    }

    fun AssertionError(msg) {
        ~super(msg)
        this.line = 0
    }

    fun __String() {
        if (this.line <= 0)
            return "AssertionError: " ++ this.msg ++ "\n"
        return f"AssertionError: at line {this.line}: " ++ this.msg ++ "\n"
    }
}

@internal_bind(NotImplementedError)
class __NotImplementedError : Exception {
    fun __String() {
        return "NotImplementedError: " ++ this.msg
    }
}

@internal_bind(ParserError)
class __ParserError : Exception {
    fun __String() {
        return "ParserError: " ++ this.msg
    }
}

@internal_bind(SyntaxError)
class __SyntaxError : ParserError {
    fun __String() {
        return "SyntaxError: " ++ this.msg
    }
}

@internal_bind(LookupError)
class __LookupError : Exception {
    fun __String() {
        return "LookupError: " ++ this.msg
    }
}

@internal_bind(IndexError)
class __IndexError : LookupError {
    fun __String() {
        return "IndexError: " ++ this.msg
    }
}

@internal_bind(KeyError)
class __KeyError : LookupError {
    fun __String() {
        return "KeyError: " ++ this.msg
    }
}

@internal_bind(ValueError)
class __ValueError : Exception {
    fun __String() {
        return "ValueError: " ++ this.msg
    }
}

@internal_bind(StopIteration)
class __StopIteration {
}

@internal_bind(MathError)
class __MathError : Exception {
    fun __String() {
        return "MathError: " ++ this.msg
    }
}

@internal_bind(DivisionByZeroError)
class __DivisionByZeroError : MathError {
    fun __String() {
        return "DivisionByZeroError: " ++ this.msg
    }
}

@internal_bind(OSError)
class __OSError : Exception {
    fun __String() {
        return "OSError: " ++ this.msg
    }
}

@internal_bind(FileNotFoundError)
class __FileNotFoundError : OSError {
    fun __String() {
        return "FileNotFoundError: " ++ this.msg
    }
}

@internal_bind(EOFError)
class __EOFError : Exception {
    fun __String() {
        return "EOFError: " ++ this.msg
    }
}

@internal_bind(OutputError)
class __OutputError : Exception {
    fun __String() {
        return "OutputError: " ++ this.msg
    }
}

@internal_bind(SystemExit)
class __SystemExit : Exception {
    d"""
    Exception representing termination of a program.
    If not caught Moss will terminate with exit code passed in.
    This exception is used by `exit` function.
    """

    fun SystemExit(code=0) {
        ~super(code)
        this.code = code
    }

    fun __String() {
        return String(this.code)
    }
}
