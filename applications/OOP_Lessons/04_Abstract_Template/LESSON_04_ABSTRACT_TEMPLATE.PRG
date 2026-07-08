PROGRAM LESSON_04_ABSTRACT_TEMPLATE
VAR
    lowPass : FB_LowPassFilter;
    limiter : FB_LimiterFilter;

    AnalogInput : REAL;
    Filtered    : REAL;
    Limited     : REAL;
END_VAR

// === IMPLEMENTATION ===

(*
    Практика:
    - Меняй AnalogInput онлайн.
    - lowPass сглаживает значение.
    - limiter ограничивает значение диапазоном 10..90.
    - Оба блока наследуют общий цикл от FB_AnalogProcessorBase,
      но имеют разные реализации Calculate.
*)

lowPass(
    Enable := TRUE,
    InValue := AnalogInput,
    Alpha := 0.15
);

limiter(
    Enable := TRUE,
    InValue := AnalogInput,
    MinValue := 10.0,
    MaxValue := 90.0
);

Filtered := lowPass.OutValue;
Limited := limiter.OutValue;
