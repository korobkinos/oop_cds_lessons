PROGRAM LESSON_INDEX
VAR
END_VAR

// === IMPLEMENTATION ===

(*
    Индекс уроков по ООП в CODESYS 3.5.

    Каждый каталог ниже - отдельный небольшой пример, который можно импортировать
    в проект CODESYS и открыть как набор POU. Все файлы сделаны в стиле экспорта
    из tmp: объявление объекта, затем маркер // === IMPLEMENTATION ===,
    затем исполняемый ST-код.

    01_Encapsulation
        Инкапсуляция состояния мотора внутри FUNCTION_BLOCK.
        Наружу отданы только методы Start, Stop, SetSpeed, ResetFault и GetStatus.

    02_Inheritance
        Наследование через EXTENDS. FB_MotorDevice и FB_PumpDevice расширяют
        общий FB_DeviceBase и используют его готовую логику Enable/Fault/State.

    03_Polymorphism_Interface
        Интерфейс I_ProcessUnit и полиморфный вызов разных объектов через
        ARRAY OF I_ProcessUnit.

    04_Abstract_Template
        Абстрактный базовый FB с внутренними переменными VAR и ABSTRACT-методом Calculate.
        Потомки реализуют разный алгоритм, а общий цикл находится в базовом FB.

    05_Composition
        Композиция: FB_ConveyorLine собирает мотор, клапан и последовательность
        работы в один более крупный объект.
*)
