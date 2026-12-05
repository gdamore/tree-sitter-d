================================================================================
D 2.111: ref and auto ref local variables
================================================================================

void main()
{
    S s;
    ref int r = s.a;
    auto ref x = 0;
    auto ref y = x;
}

--------------------------------------------------------------------------------

(source_file
  (function_declaration
    (type
      (void))
    (identifier)
    (parameters)
    (function_body
      (block_statement
        (variable_declaration
          (type
            (identifier))
          (declarator
            (identifier)))
        (variable_declaration
          (storage_class
            (ref))
          (type
            (int))
          (declarator
            (identifier)
            (property_expression
              (identifier)
              (identifier))))
        (auto_declaration
          (storage_class
            (auto))
          (storage_class
            (ref))
          (identifier)
          (int_literal))
        (auto_declaration
          (storage_class
            (auto))
          (storage_class
            (ref))
          (identifier)
          (identifier))))))

================================================================================
D 2.111: align(default)
================================================================================

struct S
{
    align(4)
    {
        byte x;
        align(default) long y;
        long z;
    }
}

--------------------------------------------------------------------------------

(source_file
  (struct_declaration
    (struct)
    (identifier)
    (aggregate_body
      (align_attribute
        (align)
        (expression
          (int_literal)))
      (variable_declaration
        (type
          (byte))
        (declarator
          (identifier)))
      (variable_declaration
        (storage_class
          (align_attribute
            (align)
            (default)))
        (type
          (long))
        (declarator
          (identifier)))
      (variable_declaration
        (type
          (long))
        (declarator
          (identifier))))))

================================================================================
D 2.111: delete is no longer a keyword
================================================================================

enum Action
{
    add, delete
}

void delete(T)(T obj)
{
}

--------------------------------------------------------------------------------

(source_file
  (enum_declaration
    (enum)
    (identifier)
    (enum_member
      (identifier))
    (enum_member
      (identifier)))
  (function_declaration
    (type
      (void))
    (identifier)
    (template_parameters
      (template_parameter
        (identifier)))
    (parameters
      (parameter
        (type
          (identifier))
        (identifier)))
    (function_body
      (block_statement))))

================================================================================
D 2.111: mixin template assignment syntax
================================================================================

mixin myName = MyMixinTemplate!(Args);
mixin MyMixinTemplate!(Args) otherName;
mixin foo.bar!(int) baz;

--------------------------------------------------------------------------------

(source_file
  (template_mixin
    (mixin)
    (identifier)
    (template_instance
      (identifier)
      (template_arguments
        (template_argument
          (identifier)))))
  (template_mixin
    (mixin)
    (template_instance
      (identifier)
      (template_arguments
        (template_argument
          (identifier))))
    (identifier))
  (template_mixin
    (mixin)
    (identifier)
    (template_instance
      (identifier)
      (template_arguments
        (template_argument
          (type
            (int)))))
    (identifier)))

================================================================================
D 2.111: placement new
================================================================================

void main() @system @nogc
{
    S s;
    S* p = new (s) S(3.14, 42, 'X');
    auto q = new (s) int[3];
}

--------------------------------------------------------------------------------

(source_file
  (function_declaration
    (type
      (void))
    (identifier)
    (parameters)
    (member_function_attribute
      (at_attribute
        (identifier)))
    (member_function_attribute
      (at_attribute
        (identifier)))
    (function_body
      (block_statement
        (variable_declaration
          (type
            (identifier))
          (declarator
            (identifier)))
        (expression_statement
          (expression_list
            (assignment_expression
              (binary_expression
                (mul_expression
                  (identifier)
                  (identifier)))
              (call_expression
                (new_expression
                  (new)
                  (expression
                    (identifier))
                  (type
                    (identifier)))
                (named_arguments
                  (named_argument
                    (expression
                      (float_literal)))
                  (named_argument
                    (expression
                      (int_literal)))
                  (named_argument
                    (expression
                      (char_literal))))))))
        (auto_declaration
          (storage_class
            (auto))
          (identifier)
          (new_expression
            (new)
            (expression
              (identifier))
            (type
              (int)
              (expression
                (int_literal)))))))))

================================================================================
D 2.111: __rvalue expression and attribute
================================================================================

void f()
{
    foo(__rvalue(s));
}

ref T move(T)(return ref T source) __rvalue
{
    return source;
}

int add(int a) __rvalue => a + 2;

--------------------------------------------------------------------------------

(source_file
  (function_declaration
    (type
      (void))
    (identifier)
    (parameters)
    (function_body
      (block_statement
        (expression_statement
          (expression_list
            (call_expression
              (identifier)
              (named_arguments
                (named_argument
                  (expression
                    (rvalue_expression
                      (rvalue)
                      (identifier)))))))))))
  (function_declaration
    (ref)
    (type
      (identifier))
    (identifier)
    (template_parameters
      (template_parameter
        (identifier)))
    (parameters
      (parameter
        (parameter_attribute
          (return))
        (parameter_attribute
          (ref))
        (type
          (identifier))
        (identifier)))
    (member_function_attribute
      (rvalue))
    (function_body
      (block_statement
        (return_statement
          (return)
          (expression
            (identifier))))))
  (function_declaration
    (type
      (int))
    (identifier)
    (parameters
      (parameter
        (type
          (int))
        (identifier)))
    (member_function_attribute
      (rvalue))
    (function_body
      (binary_expression
        (add_expression
          (identifier)
          (int_literal))))))

================================================================================
D 2.111: shortened method syntax in constructors
================================================================================

struct Number
{
    int x;
    void vf(int);
    this(int x) => vf(x);
    this(float x) => this(cast(int) x);
}

--------------------------------------------------------------------------------

(source_file
  (struct_declaration
    (struct)
    (identifier)
    (aggregate_body
      (variable_declaration
        (type
          (int))
        (declarator
          (identifier)))
      (function_declaration
        (type
          (void))
        (identifier)
        (parameters
          (parameter
            (type
              (int))))
        (function_body))
      (constructor
        (this)
        (parameters
          (parameter
            (type
              (int))
            (identifier)))
        (function_body
          (call_expression
            (identifier)
            (named_arguments
              (named_argument
                (expression
                  (identifier)))))))
      (constructor
        (this)
        (parameters
          (parameter
            (type
              (float))
            (identifier)))
        (function_body
          (call_expression
            (this)
            (named_arguments
              (named_argument
                (expression
                  (cast_expression
                    (cast)
                    (type
                      (int))
                    (identifier)))))))))))

================================================================================
D 2.113: default values for C-style bitfields
================================================================================

struct S
{
    int a : 4 = 2;
    uint c : 1 = 1;
    bool d : 1 = 1;
    int : 3;
}

--------------------------------------------------------------------------------

(source_file
  (struct_declaration
    (struct)
    (identifier)
    (aggregate_body
      (variable_declaration
        (type
          (int))
        (bitfield_declarator
          (identifier)
          (int_literal)
          (int_literal)))
      (variable_declaration
        (type
          (uint))
        (bitfield_declarator
          (identifier)
          (int_literal)
          (int_literal)))
      (variable_declaration
        (type
          (bool))
        (bitfield_declarator
          (identifier)
          (int_literal)
          (int_literal)))
      (variable_declaration
        (type
          (int))
        (bitfield_declarator
          (int_literal))))))

================================================================================
D 2.113: static array length inference with $
================================================================================

int[$] arr = [1, 2, 3];

--------------------------------------------------------------------------------

(source_file
  (variable_declaration
    (type
      (int)
      (expression
        (dollar)))
    (declarator
      (identifier)
      (array_literal
        (int_literal)
        (int_literal)
        (int_literal)))))

================================================================================
D 2.113: with statement with declaration condition
================================================================================

void w()
{
    with (auto x = expression()) {}
    with (immutable y = 2) {}
    with (obj) {}
}

--------------------------------------------------------------------------------

(source_file
  (function_declaration
    (type
      (void))
    (identifier)
    (parameters)
    (function_body
      (block_statement
        (with_statement
          (with)
          (auto)
          (identifier)
          (expression
            (call_expression
              (identifier)
              (named_arguments)))
          (scope_statement
            (block_statement)))
        (with_statement
          (with)
          (type_ctor
            (immutable))
          (identifier)
          (expression
            (int_literal))
          (scope_statement
            (block_statement)))
        (with_statement
          (with)
          (expression
            (identifier))
          (scope_statement
            (block_statement)))))))

================================================================================
D 2.113: linkage attribute before pragma
================================================================================

extern(C) pragma(printf)
void printf(const char* format, ...) @trusted;

--------------------------------------------------------------------------------

(source_file
  (pragma_declaration
    (linkage_attribute
      (extern))
    (pragma_expression
      (pragma)
      (identifier))
    (function_declaration
      (type
        (void))
      (identifier)
      (parameters
        (parameter
          (type
            (type_ctor
              (const))
            (char))
          (identifier))
        (ellipses))
      (member_function_attribute
        (at_attribute
          (identifier)))
      (function_body))))

================================================================================
D 2.114: @__ctfe attribute
================================================================================

@__ctfe int square(int x) => x * x;

int add(int a) @__ctfe => a + 2;

--------------------------------------------------------------------------------

(source_file
  (function_declaration
    (at_attribute
      (identifier))
    (type
      (int))
    (identifier)
    (parameters
      (parameter
        (type
          (int))
        (identifier)))
    (function_body
      (binary_expression
        (mul_expression
          (identifier)
          (identifier)))))
  (function_declaration
    (type
      (int))
    (identifier)
    (parameters
      (parameter
        (type
          (int))
        (identifier)))
    (member_function_attribute
      (at_attribute
        (identifier)))
    (function_body
      (binary_expression
        (add_expression
          (identifier)
          (int_literal))))))

================================================================================
D 2.114: tuple unpacking in auto declarations (DIP1053)
================================================================================

void main()
{
    auto (x, y, z) = tuple(1, 2.5, "three");
    auto (a, (b, c)) = nested;
    auto (int i, string s) = pair;
}

--------------------------------------------------------------------------------

(source_file
  (function_declaration
    (type
      (void))
    (identifier)
    (parameters)
    (function_body
      (block_statement
        (auto_declaration
          (storage_class
            (auto))
          (tuple_pattern
            (tuple_pattern_component
              (identifier))
            (tuple_pattern_component
              (identifier))
            (tuple_pattern_component
              (identifier)))
          (call_expression
            (identifier)
            (named_arguments
              (named_argument
                (expression
                  (int_literal)))
              (named_argument
                (expression
                  (float_literal)))
              (named_argument
                (expression
                  (string_literal
                    (quoted_string)))))))
        (auto_declaration
          (storage_class
            (auto))
          (tuple_pattern
            (tuple_pattern_component
              (identifier))
            (tuple_pattern_component
              (tuple_pattern
                (tuple_pattern_component
                  (identifier))
                (tuple_pattern_component
                  (identifier)))))
          (identifier))
        (auto_declaration
          (storage_class
            (auto))
          (tuple_pattern
            (tuple_pattern_component
              (type
                (int))
              (identifier))
            (tuple_pattern_component
              (type
                (string))
              (identifier)))
          (identifier))))))

================================================================================
D 2.114: tuple unpacking in variable declarations (DIP1053)
================================================================================

void main()
{
    (int a, string b) = tuple(4, "five");
    (x, y) = pair;
}

--------------------------------------------------------------------------------

(source_file
  (function_declaration
    (type
      (void))
    (identifier)
    (parameters)
    (function_body
      (block_statement
        (variable_declaration
          (tuple_pattern
            (tuple_pattern_component
              (type
                (int))
              (identifier))
            (tuple_pattern_component
              (type
                (string))
              (identifier)))
          (call_expression
            (identifier)
            (named_arguments
              (named_argument
                (expression
                  (int_literal)))
              (named_argument
                (expression
                  (string_literal
                    (quoted_string)))))))
        (variable_declaration
          (tuple_pattern
            (tuple_pattern_component
              (identifier))
            (tuple_pattern_component
              (identifier)))
          (identifier))))))

================================================================================
D 2.114: tuple unpacking in foreach (DIP1053)
================================================================================

void main()
{
    foreach ((i, s); [tuple(1, "one"), tuple(2, "two")]) {}
    foreach ((int i, string s); []) {}
    foreach ((a, (b, c)); t) {}
    foreach ((i, s); 0 .. 10) {}
    foreach (ref (i, s); arr) {}
}

--------------------------------------------------------------------------------

(source_file
  (function_declaration
    (type
      (void))
    (identifier)
    (parameters)
    (function_body
      (block_statement
        (foreach_statement
          (foreach)
          (foreach_type
            (foreach_tuple_pattern
              (foreach_tuple_component
                (identifier))
              (foreach_tuple_component
                (identifier))))
          (expression
            (array_literal
              (call_expression
                (identifier)
                (named_arguments
                  (named_argument
                    (expression
                      (int_literal)))
                  (named_argument
                    (expression
                      (string_literal
                        (quoted_string))))))
              (call_expression
                (identifier)
                (named_arguments
                  (named_argument
                    (expression
                      (int_literal)))
                  (named_argument
                    (expression
                      (string_literal
                        (quoted_string))))))))
          (scope_statement
            (block_statement)))
        (foreach_statement
          (foreach)
          (foreach_type
            (foreach_tuple_pattern
              (foreach_tuple_component
                (type
                  (int))
                (identifier))
              (foreach_tuple_component
                (type
                  (string))
                (identifier))))
          (expression
            (array_literal))
          (scope_statement
            (block_statement)))
        (foreach_statement
          (foreach)
          (foreach_type
            (foreach_tuple_pattern
              (foreach_tuple_component
                (identifier))
              (foreach_tuple_component
                (foreach_tuple_pattern
                  (foreach_tuple_component
                    (identifier))
                  (foreach_tuple_component
                    (identifier))))))
          (expression
            (identifier))
          (scope_statement
            (block_statement)))
        (foreach_statement
          (foreach)
          (foreach_type
            (foreach_tuple_pattern
              (foreach_tuple_component
                (identifier))
              (foreach_tuple_component
                (identifier))))
          (expression
            (int_literal))
          (expression
            (int_literal))
          (scope_statement
            (block_statement)))
        (foreach_statement
          (foreach)
          (foreach_type
            (ref)
            (foreach_tuple_pattern
              (foreach_tuple_component
                (identifier))
              (foreach_tuple_component
                (identifier))))
          (expression
            (identifier))
          (scope_statement
            (block_statement)))))))

================================================================================
D 2.114: tuple patterns in function parameters (DIP1053)
================================================================================

void f((int a, int b)) {}
void g(ref (int a, int b)) {}
void h((int a, int b) = tuple(1, 2)) {}

--------------------------------------------------------------------------------

(source_file
  (function_declaration
    (type
      (void))
    (identifier)
    (parameters
      (parameter
        (parameter_tuple_pattern
          (parameter_tuple_component
            (type
              (int))
            (identifier))
          (parameter_tuple_component
            (type
              (int))
            (identifier)))))
    (function_body
      (block_statement)))
  (function_declaration
    (type
      (void))
    (identifier)
    (parameters
      (parameter
        (parameter_attribute
          (ref))
        (parameter_tuple_pattern
          (parameter_tuple_component
            (type
              (int))
            (identifier))
          (parameter_tuple_component
            (type
              (int))
            (identifier)))))
    (function_body
      (block_statement)))
  (function_declaration
    (type
      (void))
    (identifier)
    (parameters
      (parameter
        (parameter_tuple_pattern
          (parameter_tuple_component
            (type
              (int))
            (identifier))
          (parameter_tuple_component
            (type
              (int))
            (identifier)))
        (call_expression
          (identifier)
          (named_arguments
            (named_argument
              (expression
                (int_literal)))
            (named_argument
              (expression
                (int_literal)))))))
    (function_body
      (block_statement))))
