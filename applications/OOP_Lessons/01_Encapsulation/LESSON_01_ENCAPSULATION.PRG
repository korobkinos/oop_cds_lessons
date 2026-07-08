PROGRAM LESSON_01_ENCAPSULATION
VAR
    motor : FB_Motor_Encapsulation;

    CmdStart : BOOL;
    CmdStop  : BOOL;
    CmdReset : BOOL;
    NewSpeed : REAL := 65.0;

    SimFeedbackRunning : BOOL;
    SimFeedbackFault   : BOOL;

    LastMethodResult : BOOL;
    CurrentStatus    : ST_MotorStatus;
END_VAR

// === IMPLEMENTATION ===

(*
    Практика:
    1. Установи CmdStart := TRUE на один цикл - мотор запустится.
    2. Поменяй NewSpeed и вызови SetSpeed - значение будет ограничено 0..100.
    3. Установи SimFeedbackFault := TRUE - авария защелкнется.
    4. Сними SimFeedbackFault и дай CmdReset := TRUE - авария сбросится.
*)

IF CmdStart THEN
    LastMethodResult := motor.SetSpeed(Percent := NewSpeed);
    LastMethodResult := motor.Start();
    CmdStart := FALSE;
END_IF

IF CmdStop THEN
    LastMethodResult := motor.Stop();
    CmdStop := FALSE;
END_IF

IF CmdReset THEN
    LastMethodResult := motor.ResetFault();
    CmdReset := FALSE;
END_IF

motor(
    Enable := TRUE,
    FeedbackRunning := SimFeedbackRunning,
    FeedbackFault := SimFeedbackFault
);

CurrentStatus := motor.GetStatus();
