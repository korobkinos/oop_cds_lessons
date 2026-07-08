PROGRAM LESSON_05_COMPOSITION
VAR
    line : FB_ConveyorLine;

    CmdStart : BOOL;
    CmdStop  : BOOL;
    CmdReset : BOOL;
    SimFault : BOOL;

    Mode         : E_LineMode;
    MotorRunning : BOOL;
    ValveOpen    : BOOL;
END_VAR

// === IMPLEMENTATION ===

(*
    Практика:
    - CmdStart запускает линию: сначала открывается клапан, потом стартует мотор.
    - CmdStop останавливает линию: мотор стоп, клапан закрыть.
    - SimFault переводит линию в Fault.
    - CmdReset сбрасывает Fault, если SimFault уже снят.

    Внутри line находятся два объекта: FB_LineMotor и FB_LineValve.
    Наружу они не выставлены напрямую, линия дает только общий интерфейс.
*)

line(
    Enable := TRUE,
    StartCmd := CmdStart,
    StopCmd := CmdStop,
    ResetCmd := CmdReset,
    FaultIn := SimFault
);

Mode := line.Mode;
MotorRunning := line.MotorRunning;
ValveOpen := line.ValveOpen;

CmdStart := FALSE;
CmdStop := FALSE;
CmdReset := FALSE;
