================================================================================
Nested conditional declaration
================================================================================
unittest
{
    static if (x == 0)
        enum y = 1;
    else static if (x == 1)
        static if (z == 0)
            char z = 'a';
        else
            char z = 0;
    else static if (x == 2)
        int y = 5;
    else static if (x == 3)
        enum y = 6;
    else
        enum y = 7;
}
--------------------------------------------------------------------------------

(source_file
  (unittest_declaration
    (unittest)
    (block_statement
      (conditional_declaration
        (condition
          (static_if_condition
            (static)
            (if)
            (expression
              (binary_expression
                (equal_expression
                  (identifier)
                  (int_literal))))))
        (manifest_constant
          (enum)
          (manifest_declarator
            (identifier)
            (int_literal)))
        (else)
        (conditional_declaration
          (condition
            (static_if_condition
              (static)
              (if)
              (expression
                (binary_expression
                  (equal_expression
                    (identifier)
                    (int_literal))))))
          (conditional_declaration
            (condition
              (static_if_condition
                (static)
                (if)
                (expression
                  (binary_expression
                    (equal_expression
                      (identifier)
                      (int_literal))))))
            (variable_declaration
              (type
                (char))
              (declarator
                (identifier)
                (char_literal)))
            (else)
            (variable_declaration
              (type
                (char))
              (declarator
                (identifier)
                (int_literal))))
          (else)
          (conditional_declaration
            (condition
              (static_if_condition
                (static)
                (if)
                (expression
                  (binary_expression
                    (equal_expression
                      (identifier)
                      (int_literal))))))
            (variable_declaration
              (type
                (int))
              (declarator
                (identifier)
                (int_literal)))
            (else)
            (conditional_declaration
              (condition
                (static_if_condition
                  (static)
                  (if)
                  (expression
                    (binary_expression
                      (equal_expression
                        (identifier)
                        (int_literal))))))
              (manifest_constant
                (enum)
                (manifest_declarator
                  (identifier)
                  (int_literal)))
              (else)
              (manifest_constant
                (enum)
                (manifest_declarator
                  (identifier)
                  (int_literal))))))))))

================================================================================
Version and debug specifications use identifiers only (D 2.111 removed integers)
================================================================================

version = Foo;
debug = Bar;
version(unittest) {}
version(assert) {}
debug(Foo) {}
debug {}
--------------------------------------------------------------------------------

(source_file
  (version_specification
    (version)
    (identifier))
  (debug_specification
    (debug)
    (identifier))
  (conditional_declaration
    (condition
      (version_condition
        (version)
        (unittest))))
  (conditional_declaration
    (condition
      (version_condition
        (version)
        (assert))))
  (conditional_declaration
    (condition
      (debug_condition
        (debug)
        (identifier))))
  (conditional_declaration
    (condition
      (debug_condition
        (debug)))))

================================================================================
Integer version/debug are rejected (D 2.111, upstream issue #71)
================================================================================

version = 1;
debug = 2;
version(3) {}
debug(4) {}
--------------------------------------------------------------------------------

(source_file
  (ERROR
    (version)
    (int_literal))
  (conditional_declaration
    (condition
      (debug_condition
        (debug)))
    (ERROR
      (int_literal)))
  (ERROR
    (version)
    (int_literal))
  (conditional_declaration
    (condition
      (debug_condition
        (debug)))
    (ERROR
      (int_literal))))

