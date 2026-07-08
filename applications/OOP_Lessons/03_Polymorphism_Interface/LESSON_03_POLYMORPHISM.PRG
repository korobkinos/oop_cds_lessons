PROGRAM LESSON_03_POLYMORPHISM
VAR
    motor : FB_PolyMotor;
    valve : FB_PolyValve;

    units : ARRAY[1..2] OF I_ProcessUnit;
    i : INT;

    CommandStartAll : BOOL;
    CommandStopAll  : BOOL;

    UnitName  : ARRAY[1..2] OF STRING(30);
    UnitState : ARRAY[1..2] OF DWORD;
    LastResult : BOOL;
END_VAR

// === IMPLEMENTATION ===

(*
    Урок 03. Полиморфизм через интерфейс.

    units - массив интерфейсов. В нем лежат разные FB:
    - motor реализует I_ProcessUnit как двигатель;
    - valve реализует I_ProcessUnit как клапан.

    FOR-цикл не знает конкретный тип объекта. Он вызывает SetCommand, Cyclic,
    GetName и GetState через интерфейс. Это и есть полиморфизм.
*)

motor(Name := 'M-101');
valve(Name := 'XV-201');

units[1] := motor;
units[2] := valve;

IF CommandStartAll THEN
    FOR i := 1 TO 2 DO
        LastResult := units[i].SetCommand(Command := 1);
    END_FOR
    CommandStartAll := FALSE;
END_IF

IF CommandStopAll THEN
    FOR i := 1 TO 2 DO
        LastResult := units[i].SetCommand(Command := 2);
    END_FOR
    CommandStopAll := FALSE;
END_IF

FOR i := 1 TO 2 DO
    LastResult := units[i].Cyclic();
    UnitName[i] := units[i].GetName();
    UnitState[i] := units[i].GetState();
END_FOR
