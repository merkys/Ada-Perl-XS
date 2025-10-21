with Ada.Text_IO;
use Ada.Text_IO;

package body Hello is

    procedure hello is
    begin
        Put_Line("Hi from Ada!");
    end;

    procedure add_one
      (
        Number_In : in Positive;
        Number_Out : out Positive
      )
    is
    begin
        Number_Out := Number_In + 1;
    end add_one;

end Hello;
