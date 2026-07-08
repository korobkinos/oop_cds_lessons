PROGRAM LESSON_02_INHERITANCE
VAR
    motor : FB_MotorDevice;
    pump  : FB_PumpDevice;

    StartMotor : BOOL;
    StopMotor  : BOOL;
    RunPump    : BOOL;
    DryRun     : BOOL;
    ResetAll   : BOOL;

    MotorState : DWORD;
    PumpState  : DWORD;
    LastResult : BOOL;
END_VAR

// === IMPLEMENTATION ===

(*
    Практика:
    - motor и pump имеют разные реализации, но оба наследуют Enable, Ready,
      Fault, StateWord, SetFault, ClearFault и GetState из FB_DeviceBase.
    - Установи DryRun := TRUE, насос сам вызовет унаследованный SetFault.
    - Установи ResetAll := TRUE, программа вызовет унаследованный ClearFault.
*)

IF ResetAll THEN
    LastResult := motor.ClearFault();
    LastResult := pump.ClearFault();
    ResetAll := FALSE;
END_IF

motor(
    Enable := TRUE,
    CommandStart := StartMotor,
    CommandStop := StopMotor,
    SpeedSetpoint := 70.0
);

pump(
    Enable := TRUE,
    CommandRun := RunPump,
    DryRun := DryRun
);

MotorState := motor.GetState();
PumpState := pump.GetState();
