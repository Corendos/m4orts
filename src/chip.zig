const microzig = @import("microzig");
const mmio = microzig.mmio;

pub const Interrupt = struct {
    name: [:0]const u8,
    index: i16,
    description: ?[:0]const u8,
};

pub const devices = struct {
    pub const ATSAMD51P20A = struct {
        pub const properties = struct {
            pub const NUM_IRQ = "137";
            pub const __ARCH_ARM = "1";
            pub const __ARCH_ARM_CORTEX_M = "1";
            pub const __CM4_REV = "0x0001";
            pub const __DEBUG_LVL = "3";
            pub const __DEVICE_IS_SAM = "1";
            pub const __FPU_PRESENT = "1";
            pub const __MPU_PRESENT = "1";
            pub const __NVIC_PRIO_BITS = "3";
            pub const __TRACE_LVL = "2";
            pub const __VTOR_PRESENT = "1";
            pub const __Vendor_SysTickConfig = "0";
            pub const family = "SAMD";
            pub const series = "SAMD51";
        };

        pub const interrupts: []const Interrupt = &.{
            .{ .name = "Reset", .index = -15, .description = "Reset Vector, invoked on Power up and warm reset" },
            .{ .name = "NonMaskableInt", .index = -14, .description = "Non maskable Interrupt, cannot be stopped or preempted" },
            .{ .name = "HardFault", .index = -13, .description = "Hard Fault, all classes of Fault" },
            .{ .name = "MemoryManagement", .index = -12, .description = "Memory Management, MPU mismatch, including Access Violation and No Match" },
            .{ .name = "BusFault", .index = -11, .description = "Bus Fault, Pre-Fetch-, Memory Access Fault, other address/memory related Fault" },
            .{ .name = "UsageFault", .index = -10, .description = "Usage Fault, i.e. Undef Instruction, Illegal State Transition" },
            .{ .name = "SVCall", .index = -5, .description = "System Service Call via SVC instruction" },
            .{ .name = "DebugMonitor", .index = -4, .description = "Debug Monitor" },
            .{ .name = "PendSV", .index = -2, .description = "Pendable request for system service" },
            .{ .name = "SysTick", .index = -1, .description = "System Tick Timer" },
            .{ .name = "PM_PM", .index = 0, .description = "Power Manager" },
            .{ .name = "MCLK_MCLK", .index = 1, .description = "Main Clock" },
            .{ .name = "OSCCTRL_OSCCTRL_XOSC0", .index = 2, .description = "External Oscillator 0" },
            .{ .name = "OSCCTRL_OSCCTRL_XOSC1", .index = 3, .description = "External Oscillator 1" },
            .{ .name = "OSCCTRL_OSCCTRL_DFLL", .index = 4, .description = "Digital Frequency Locked Loop" },
            .{ .name = "OSCCTRL_OSCCTRL_DPLL0", .index = 5, .description = "Digital Phase Locked Loop 0" },
            .{ .name = "OSCCTRL_OSCCTRL_DPLL1", .index = 6, .description = "Digital Phase Locked Loop 1" },
            .{ .name = "OSC32KCTRL_OSC32KCTRL", .index = 7, .description = "32Khz Oscillator Controller" },
            .{ .name = "SUPC_SUPC_OTHER", .index = 8, .description = "Suppyly controller" },
            .{ .name = "SUPC_SUPC_BODDET", .index = 9, .description = "Brown Out Detection" },
            .{ .name = "WDT_WDT", .index = 10, .description = "Watch Dog Timer" },
            .{ .name = "RTC_RTC", .index = 11, .description = "Real Time Counter" },
            .{ .name = "EIC_EIC_EXTINT_0", .index = 12, .description = "EIC Channel 0" },
            .{ .name = "EIC_EIC_EXTINT_1", .index = 13, .description = "EIC Channel 1" },
            .{ .name = "EIC_EIC_EXTINT_2", .index = 14, .description = "EIC Channel 2" },
            .{ .name = "EIC_EIC_EXTINT_3", .index = 15, .description = "EIC Channel 3" },
            .{ .name = "EIC_EIC_EXTINT_4", .index = 16, .description = "EIC Channel 4" },
            .{ .name = "EIC_EIC_EXTINT_5", .index = 17, .description = "EIC Channel 5" },
            .{ .name = "EIC_EIC_EXTINT_6", .index = 18, .description = "EIC Channel 6" },
            .{ .name = "EIC_EIC_EXTINT_7", .index = 19, .description = "EIC Channel 7" },
            .{ .name = "EIC_EIC_EXTINT_8", .index = 20, .description = "EIC Channel 8" },
            .{ .name = "EIC_EIC_EXTINT_9", .index = 21, .description = "EIC Channel 9" },
            .{ .name = "EIC_EIC_EXTINT_10", .index = 22, .description = "EIC Channel 10" },
            .{ .name = "EIC_EIC_EXTINT_11", .index = 23, .description = "EIC Channel 11" },
            .{ .name = "EIC_EIC_EXTINT_12", .index = 24, .description = "EIC Channel 12" },
            .{ .name = "EIC_EIC_EXTINT_13", .index = 25, .description = "EIC Channel 13" },
            .{ .name = "EIC_EIC_EXTINT_14", .index = 26, .description = "EIC Channel 14" },
            .{ .name = "EIC_EIC_EXTINT_15", .index = 27, .description = "EIC Channel 15" },
            .{ .name = "FREQM_FREQM", .index = 28, .description = "Frequency Meter" },
            .{ .name = "NVMCTRL_NVMCTRL_0", .index = 29, .description = "Non-Volatile Memory Controller" },
            .{ .name = "NVMCTRL_NVMCTRL_1", .index = 30, .description = "NVMCTRL SmartEEPROM Interrupts" },
            .{ .name = "DMAC_DMAC_0", .index = 31, .description = "DMA Channel 0" },
            .{ .name = "DMAC_DMAC_1", .index = 32, .description = "DMA Channel 1" },
            .{ .name = "DMAC_DMAC_2", .index = 33, .description = "DMA Channel 2" },
            .{ .name = "DMAC_DMAC_3", .index = 34, .description = "DMA Channel 3" },
            .{ .name = "DMAC_DMAC_OTHER", .index = 35, .description = "DMA Channel 4..X" },
            .{ .name = "EVSYS_EVSYS_0", .index = 36, .description = "Event System Channel 0" },
            .{ .name = "EVSYS_EVSYS_1", .index = 37, .description = "Event System Channel 1" },
            .{ .name = "EVSYS_EVSYS_2", .index = 38, .description = "Event System Channel 2" },
            .{ .name = "EVSYS_EVSYS_3", .index = 39, .description = "Event System Channel 3" },
            .{ .name = "EVSYS_EVSYS_OTHER", .index = 40, .description = "Event System Channel 4..X" },
            .{ .name = "PAC_PAC", .index = 41, .description = "Peripheral Access Controller" },
            .{ .name = "RAMECC_RAMECC", .index = 45, .description = "RAM Error Correction Code" },
            .{ .name = "SERCOM0_SERCOM0_0", .index = 46, .description = "Serial Communication Interface 0" },
            .{ .name = "SERCOM0_SERCOM0_1", .index = 47, .description = "Serial Communication Interface 0" },
            .{ .name = "SERCOM0_SERCOM0_2", .index = 48, .description = "Serial Communication Interface 0" },
            .{ .name = "SERCOM0_SERCOM0_OTHER", .index = 49, .description = "Serial Communication Interface 0" },
            .{ .name = "SERCOM1_SERCOM1_0", .index = 50, .description = "Serial Communication Interface 1" },
            .{ .name = "SERCOM1_SERCOM1_1", .index = 51, .description = "Serial Communication Interface 1" },
            .{ .name = "SERCOM1_SERCOM1_2", .index = 52, .description = "Serial Communication Interface 1" },
            .{ .name = "SERCOM1_SERCOM1_OTHER", .index = 53, .description = "Serial Communication Interface 1" },
            .{ .name = "SERCOM2_SERCOM2_0", .index = 54, .description = "Serial Communication Interface 2" },
            .{ .name = "SERCOM2_SERCOM2_1", .index = 55, .description = "Serial Communication Interface 2" },
            .{ .name = "SERCOM2_SERCOM2_2", .index = 56, .description = "Serial Communication Interface 2" },
            .{ .name = "SERCOM2_SERCOM2_OTHER", .index = 57, .description = "Serial Communication Interface 2" },
            .{ .name = "SERCOM3_SERCOM3_0", .index = 58, .description = "Serial Communication Interface 3" },
            .{ .name = "SERCOM3_SERCOM3_1", .index = 59, .description = "Serial Communication Interface 3" },
            .{ .name = "SERCOM3_SERCOM3_2", .index = 60, .description = "Serial Communication Interface 3" },
            .{ .name = "SERCOM3_SERCOM3_OTHER", .index = 61, .description = "Serial Communication Interface 3" },
            .{ .name = "SERCOM4_SERCOM4_0", .index = 62, .description = "Serial Communication Interface 4" },
            .{ .name = "SERCOM4_SERCOM4_1", .index = 63, .description = "Serial Communication Interface 4" },
            .{ .name = "SERCOM4_SERCOM4_2", .index = 64, .description = "Serial Communication Interface 4" },
            .{ .name = "SERCOM4_SERCOM4_OTHER", .index = 65, .description = "Serial Communication Interface 4" },
            .{ .name = "SERCOM5_SERCOM5_0", .index = 66, .description = "Serial Communication Interface 5" },
            .{ .name = "SERCOM5_SERCOM5_1", .index = 67, .description = "Serial Communication Interface 5" },
            .{ .name = "SERCOM5_SERCOM5_2", .index = 68, .description = "Serial Communication Interface 5" },
            .{ .name = "SERCOM5_SERCOM5_OTHER", .index = 69, .description = "Serial Communication Interface 5" },
            .{ .name = "SERCOM6_SERCOM6_0", .index = 70, .description = "Serial Communication Interface 6" },
            .{ .name = "SERCOM6_SERCOM6_1", .index = 71, .description = "Serial Communication Interface 6" },
            .{ .name = "SERCOM6_SERCOM6_2", .index = 72, .description = "Serial Communication Interface 6" },
            .{ .name = "SERCOM6_SERCOM6_OTHER", .index = 73, .description = "Serial Communication Interface 6" },
            .{ .name = "SERCOM7_SERCOM7_0", .index = 74, .description = "Serial Communication Interface 7" },
            .{ .name = "SERCOM7_SERCOM7_1", .index = 75, .description = "Serial Communication Interface 7" },
            .{ .name = "SERCOM7_SERCOM7_2", .index = 76, .description = "Serial Communication Interface 7" },
            .{ .name = "SERCOM7_SERCOM7_OTHER", .index = 77, .description = "Serial Communication Interface 7" },
            .{ .name = "USB_USB_OTHER", .index = 80, .description = "Universal Serial Bus" },
            .{ .name = "USB_USB_SOF_HSOF", .index = 81, .description = "USB Start of Frame" },
            .{ .name = "USB_USB_TRCPT0", .index = 82, .description = "USB Transfer Complete 0" },
            .{ .name = "USB_USB_TRCPT1", .index = 83, .description = "USB Transfer Complete 1" },
            .{ .name = "TCC0_TCC0_OTHER", .index = 85, .description = "Timer Counter Control 0" },
            .{ .name = "TCC0_TCC0_MC0", .index = 86, .description = "TCC Match/Compare 0" },
            .{ .name = "TCC0_TCC0_MC1", .index = 87, .description = "TCC Match/Compare 1" },
            .{ .name = "TCC0_TCC0_MC2", .index = 88, .description = "TCC Match/Compare 2" },
            .{ .name = "TCC0_TCC0_MC3", .index = 89, .description = "TCC Match/Compare 3" },
            .{ .name = "TCC0_TCC0_MC4", .index = 90, .description = "TCC Match/Compare 4" },
            .{ .name = "TCC0_TCC0_MC5", .index = 91, .description = "TCC Match/Compare 5" },
            .{ .name = "TCC1_TCC1_OTHER", .index = 92, .description = "Timer Counter Control 1" },
            .{ .name = "TCC1_TCC1_MC0", .index = 93, .description = "TCC Match/Compare 0" },
            .{ .name = "TCC1_TCC1_MC1", .index = 94, .description = "TCC Match/Compare 1" },
            .{ .name = "TCC1_TCC1_MC2", .index = 95, .description = "TCC Match/Compare 2" },
            .{ .name = "TCC1_TCC1_MC3", .index = 96, .description = "TCC Match/Compare 3" },
            .{ .name = "TCC2_TCC2_OTHER", .index = 97, .description = "Timer Counter Control 2" },
            .{ .name = "TCC2_TCC2_MC0", .index = 98, .description = "TCC Match/Compare 0" },
            .{ .name = "TCC2_TCC2_MC1", .index = 99, .description = "TCC Match/Compare 1" },
            .{ .name = "TCC2_TCC2_MC2", .index = 100, .description = "TCC Match/Compare 2" },
            .{ .name = "TCC3_TCC3_OTHER", .index = 101, .description = "Timer Counter Control 3" },
            .{ .name = "TCC3_TCC3_MC0", .index = 102, .description = "TCC Match/Compare 0" },
            .{ .name = "TCC3_TCC3_MC1", .index = 103, .description = "TCC Match/Compare 1" },
            .{ .name = "TCC4_TCC4_OTHER", .index = 104, .description = "Timer Counter Control 4" },
            .{ .name = "TCC4_TCC4_MC0", .index = 105, .description = "TCC Match/Compare 0" },
            .{ .name = "TCC4_TCC4_MC1", .index = 106, .description = "TCC Match/Compare 1" },
            .{ .name = "TC0_TC0", .index = 107, .description = "Timer Counter 0" },
            .{ .name = "TC1_TC1", .index = 108, .description = "Timer Counter 1" },
            .{ .name = "TC2_TC2", .index = 109, .description = "Timer Counter 2" },
            .{ .name = "TC3_TC3", .index = 110, .description = "Timer Counter 3" },
            .{ .name = "TC4_TC4", .index = 111, .description = "Timer Counter 4" },
            .{ .name = "TC5_TC5", .index = 112, .description = "Timer Counter 5" },
            .{ .name = "TC6_TC6", .index = 113, .description = "Timer Counter 6" },
            .{ .name = "TC7_TC7", .index = 114, .description = "Timer Counter 7" },
            .{ .name = "PDEC_PDEC_OTHER", .index = 115, .description = "Position Decoder" },
            .{ .name = "PDEC_PDEC_MC0", .index = 116, .description = "PDEC Match/Compare 0" },
            .{ .name = "PDEC_PDEC_MC1", .index = 117, .description = "PDEC Match Compare 1" },
            .{ .name = "ADC0_ADC0_OTHER", .index = 118, .description = "Analog To Digital Converter 0" },
            .{ .name = "ADC0_ADC0_RESRDY", .index = 119, .description = "ADC0 Result Ready" },
            .{ .name = "ADC1_ADC1_OTHER", .index = 120, .description = "Analog To Digital Converter 1" },
            .{ .name = "ADC1_ADC1_RESRDY", .index = 121, .description = "ADC1 Result Ready" },
            .{ .name = "AC_AC", .index = 122, .description = "Analog Comparator" },
            .{ .name = "DAC_DAC_OTHER", .index = 123, .description = "Digital to Analog Converter" },
            .{ .name = "DAC_DAC_EMPTY_0", .index = 124, .description = "DAC Buffer 0 Empty" },
            .{ .name = "DAC_DAC_EMPTY_1", .index = 125, .description = "DAC Buffer 1 Empty" },
            .{ .name = "DAC_DAC_RESRDY_0", .index = 126, .description = "DAC Filter 0 Result Ready" },
            .{ .name = "DAC_DAC_RESRDY_1", .index = 127, .description = "DAC Filter 1 Result Ready" },
            .{ .name = "I2S_I2S", .index = 128, .description = "Inter-IC Sound Interface" },
            .{ .name = "PCC_PCC", .index = 129, .description = "Parallel Capture Controller" },
            .{ .name = "AES_AES", .index = 130, .description = "Advanced Encryption Standard" },
            .{ .name = "TRNG_TRNG", .index = 131, .description = "True Random Generator" },
            .{ .name = "ICM_ICM", .index = 132, .description = "Integrity Check Monitor" },
            .{ .name = "PUKCC_PUKCC", .index = 133, .description = "Public-Key Cryptography Controller" },
            .{ .name = "QSPI_QSPI", .index = 134, .description = "Quad SPI interface" },
            .{ .name = "SDHC0_SDHC0", .index = 135, .description = "SD/MMC Host Controller 0" },
            .{ .name = "SDHC1_SDHC1", .index = 136, .description = "SD/MMC Host Controller 1" },
        };

        pub const VectorTable = extern struct {
            const Handler = microzig.interrupt.Handler;
            const unhandled = microzig.interrupt.unhandled;

            initial_stack_pointer: u32,
            Reset: Handler,
            /// Non maskable Interrupt, cannot be stopped or preempted
            NonMaskableInt: Handler = unhandled,
            /// Hard Fault, all classes of Fault
            HardFault: Handler = unhandled,
            /// Memory Management, MPU mismatch, including Access Violation and No Match
            MemoryManagement: Handler = unhandled,
            /// Bus Fault, Pre-Fetch-, Memory Access Fault, other address/memory related Fault
            BusFault: Handler = unhandled,
            /// Usage Fault, i.e. Undef Instruction, Illegal State Transition
            UsageFault: Handler = unhandled,
            reserved5: [4]u32 = undefined,
            /// System Service Call via SVC instruction
            SVCall: Handler = unhandled,
            /// Debug Monitor
            DebugMonitor: Handler = unhandled,
            reserved11: [1]u32 = undefined,
            /// Pendable request for system service
            PendSV: Handler = unhandled,
            /// System Tick Timer
            SysTick: Handler = unhandled,
            /// Power Manager
            PM_PM: Handler = unhandled,
            /// Main Clock
            MCLK_MCLK: Handler = unhandled,
            /// External Oscillator 0
            OSCCTRL_OSCCTRL_XOSC0: Handler = unhandled,
            /// External Oscillator 1
            OSCCTRL_OSCCTRL_XOSC1: Handler = unhandled,
            /// Digital Frequency Locked Loop
            OSCCTRL_OSCCTRL_DFLL: Handler = unhandled,
            /// Digital Phase Locked Loop 0
            OSCCTRL_OSCCTRL_DPLL0: Handler = unhandled,
            /// Digital Phase Locked Loop 1
            OSCCTRL_OSCCTRL_DPLL1: Handler = unhandled,
            /// 32Khz Oscillator Controller
            OSC32KCTRL_OSC32KCTRL: Handler = unhandled,
            /// Suppyly controller
            SUPC_SUPC_OTHER: Handler = unhandled,
            /// Brown Out Detection
            SUPC_SUPC_BODDET: Handler = unhandled,
            /// Watch Dog Timer
            WDT_WDT: Handler = unhandled,
            /// Real Time Counter
            RTC_RTC: Handler = unhandled,
            /// EIC Channel 0
            EIC_EIC_EXTINT_0: Handler = unhandled,
            /// EIC Channel 1
            EIC_EIC_EXTINT_1: Handler = unhandled,
            /// EIC Channel 2
            EIC_EIC_EXTINT_2: Handler = unhandled,
            /// EIC Channel 3
            EIC_EIC_EXTINT_3: Handler = unhandled,
            /// EIC Channel 4
            EIC_EIC_EXTINT_4: Handler = unhandled,
            /// EIC Channel 5
            EIC_EIC_EXTINT_5: Handler = unhandled,
            /// EIC Channel 6
            EIC_EIC_EXTINT_6: Handler = unhandled,
            /// EIC Channel 7
            EIC_EIC_EXTINT_7: Handler = unhandled,
            /// EIC Channel 8
            EIC_EIC_EXTINT_8: Handler = unhandled,
            /// EIC Channel 9
            EIC_EIC_EXTINT_9: Handler = unhandled,
            /// EIC Channel 10
            EIC_EIC_EXTINT_10: Handler = unhandled,
            /// EIC Channel 11
            EIC_EIC_EXTINT_11: Handler = unhandled,
            /// EIC Channel 12
            EIC_EIC_EXTINT_12: Handler = unhandled,
            /// EIC Channel 13
            EIC_EIC_EXTINT_13: Handler = unhandled,
            /// EIC Channel 14
            EIC_EIC_EXTINT_14: Handler = unhandled,
            /// EIC Channel 15
            EIC_EIC_EXTINT_15: Handler = unhandled,
            /// Frequency Meter
            FREQM_FREQM: Handler = unhandled,
            /// Non-Volatile Memory Controller
            NVMCTRL_NVMCTRL_0: Handler = unhandled,
            /// NVMCTRL SmartEEPROM Interrupts
            NVMCTRL_NVMCTRL_1: Handler = unhandled,
            /// DMA Channel 0
            DMAC_DMAC_0: Handler = unhandled,
            /// DMA Channel 1
            DMAC_DMAC_1: Handler = unhandled,
            /// DMA Channel 2
            DMAC_DMAC_2: Handler = unhandled,
            /// DMA Channel 3
            DMAC_DMAC_3: Handler = unhandled,
            /// DMA Channel 4..X
            DMAC_DMAC_OTHER: Handler = unhandled,
            /// Event System Channel 0
            EVSYS_EVSYS_0: Handler = unhandled,
            /// Event System Channel 1
            EVSYS_EVSYS_1: Handler = unhandled,
            /// Event System Channel 2
            EVSYS_EVSYS_2: Handler = unhandled,
            /// Event System Channel 3
            EVSYS_EVSYS_3: Handler = unhandled,
            /// Event System Channel 4..X
            EVSYS_EVSYS_OTHER: Handler = unhandled,
            /// Peripheral Access Controller
            PAC_PAC: Handler = unhandled,
            reserved56: [3]u32 = undefined,
            /// RAM Error Correction Code
            RAMECC_RAMECC: Handler = unhandled,
            /// Serial Communication Interface 0
            SERCOM0_SERCOM0_0: Handler = unhandled,
            /// Serial Communication Interface 0
            SERCOM0_SERCOM0_1: Handler = unhandled,
            /// Serial Communication Interface 0
            SERCOM0_SERCOM0_2: Handler = unhandled,
            /// Serial Communication Interface 0
            SERCOM0_SERCOM0_OTHER: Handler = unhandled,
            /// Serial Communication Interface 1
            SERCOM1_SERCOM1_0: Handler = unhandled,
            /// Serial Communication Interface 1
            SERCOM1_SERCOM1_1: Handler = unhandled,
            /// Serial Communication Interface 1
            SERCOM1_SERCOM1_2: Handler = unhandled,
            /// Serial Communication Interface 1
            SERCOM1_SERCOM1_OTHER: Handler = unhandled,
            /// Serial Communication Interface 2
            SERCOM2_SERCOM2_0: Handler = unhandled,
            /// Serial Communication Interface 2
            SERCOM2_SERCOM2_1: Handler = unhandled,
            /// Serial Communication Interface 2
            SERCOM2_SERCOM2_2: Handler = unhandled,
            /// Serial Communication Interface 2
            SERCOM2_SERCOM2_OTHER: Handler = unhandled,
            /// Serial Communication Interface 3
            SERCOM3_SERCOM3_0: Handler = unhandled,
            /// Serial Communication Interface 3
            SERCOM3_SERCOM3_1: Handler = unhandled,
            /// Serial Communication Interface 3
            SERCOM3_SERCOM3_2: Handler = unhandled,
            /// Serial Communication Interface 3
            SERCOM3_SERCOM3_OTHER: Handler = unhandled,
            /// Serial Communication Interface 4
            SERCOM4_SERCOM4_0: Handler = unhandled,
            /// Serial Communication Interface 4
            SERCOM4_SERCOM4_1: Handler = unhandled,
            /// Serial Communication Interface 4
            SERCOM4_SERCOM4_2: Handler = unhandled,
            /// Serial Communication Interface 4
            SERCOM4_SERCOM4_OTHER: Handler = unhandled,
            /// Serial Communication Interface 5
            SERCOM5_SERCOM5_0: Handler = unhandled,
            /// Serial Communication Interface 5
            SERCOM5_SERCOM5_1: Handler = unhandled,
            /// Serial Communication Interface 5
            SERCOM5_SERCOM5_2: Handler = unhandled,
            /// Serial Communication Interface 5
            SERCOM5_SERCOM5_OTHER: Handler = unhandled,
            /// Serial Communication Interface 6
            SERCOM6_SERCOM6_0: Handler = unhandled,
            /// Serial Communication Interface 6
            SERCOM6_SERCOM6_1: Handler = unhandled,
            /// Serial Communication Interface 6
            SERCOM6_SERCOM6_2: Handler = unhandled,
            /// Serial Communication Interface 6
            SERCOM6_SERCOM6_OTHER: Handler = unhandled,
            /// Serial Communication Interface 7
            SERCOM7_SERCOM7_0: Handler = unhandled,
            /// Serial Communication Interface 7
            SERCOM7_SERCOM7_1: Handler = unhandled,
            /// Serial Communication Interface 7
            SERCOM7_SERCOM7_2: Handler = unhandled,
            /// Serial Communication Interface 7
            SERCOM7_SERCOM7_OTHER: Handler = unhandled,
            reserved92: [2]u32 = undefined,
            /// Universal Serial Bus
            USB_USB_OTHER: Handler = unhandled,
            /// USB Start of Frame
            USB_USB_SOF_HSOF: Handler = unhandled,
            /// USB Transfer Complete 0
            USB_USB_TRCPT0: Handler = unhandled,
            /// USB Transfer Complete 1
            USB_USB_TRCPT1: Handler = unhandled,
            reserved98: [1]u32 = undefined,
            /// Timer Counter Control 0
            TCC0_TCC0_OTHER: Handler = unhandled,
            /// TCC Match/Compare 0
            TCC0_TCC0_MC0: Handler = unhandled,
            /// TCC Match/Compare 1
            TCC0_TCC0_MC1: Handler = unhandled,
            /// TCC Match/Compare 2
            TCC0_TCC0_MC2: Handler = unhandled,
            /// TCC Match/Compare 3
            TCC0_TCC0_MC3: Handler = unhandled,
            /// TCC Match/Compare 4
            TCC0_TCC0_MC4: Handler = unhandled,
            /// TCC Match/Compare 5
            TCC0_TCC0_MC5: Handler = unhandled,
            /// Timer Counter Control 1
            TCC1_TCC1_OTHER: Handler = unhandled,
            /// TCC Match/Compare 0
            TCC1_TCC1_MC0: Handler = unhandled,
            /// TCC Match/Compare 1
            TCC1_TCC1_MC1: Handler = unhandled,
            /// TCC Match/Compare 2
            TCC1_TCC1_MC2: Handler = unhandled,
            /// TCC Match/Compare 3
            TCC1_TCC1_MC3: Handler = unhandled,
            /// Timer Counter Control 2
            TCC2_TCC2_OTHER: Handler = unhandled,
            /// TCC Match/Compare 0
            TCC2_TCC2_MC0: Handler = unhandled,
            /// TCC Match/Compare 1
            TCC2_TCC2_MC1: Handler = unhandled,
            /// TCC Match/Compare 2
            TCC2_TCC2_MC2: Handler = unhandled,
            /// Timer Counter Control 3
            TCC3_TCC3_OTHER: Handler = unhandled,
            /// TCC Match/Compare 0
            TCC3_TCC3_MC0: Handler = unhandled,
            /// TCC Match/Compare 1
            TCC3_TCC3_MC1: Handler = unhandled,
            /// Timer Counter Control 4
            TCC4_TCC4_OTHER: Handler = unhandled,
            /// TCC Match/Compare 0
            TCC4_TCC4_MC0: Handler = unhandled,
            /// TCC Match/Compare 1
            TCC4_TCC4_MC1: Handler = unhandled,
            /// Timer Counter 0
            TC0_TC0: Handler = unhandled,
            /// Timer Counter 1
            TC1_TC1: Handler = unhandled,
            /// Timer Counter 2
            TC2_TC2: Handler = unhandled,
            /// Timer Counter 3
            TC3_TC3: Handler = unhandled,
            /// Timer Counter 4
            TC4_TC4: Handler = unhandled,
            /// Timer Counter 5
            TC5_TC5: Handler = unhandled,
            /// Timer Counter 6
            TC6_TC6: Handler = unhandled,
            /// Timer Counter 7
            TC7_TC7: Handler = unhandled,
            /// Position Decoder
            PDEC_PDEC_OTHER: Handler = unhandled,
            /// PDEC Match/Compare 0
            PDEC_PDEC_MC0: Handler = unhandled,
            /// PDEC Match Compare 1
            PDEC_PDEC_MC1: Handler = unhandled,
            /// Analog To Digital Converter 0
            ADC0_ADC0_OTHER: Handler = unhandled,
            /// ADC0 Result Ready
            ADC0_ADC0_RESRDY: Handler = unhandled,
            /// Analog To Digital Converter 1
            ADC1_ADC1_OTHER: Handler = unhandled,
            /// ADC1 Result Ready
            ADC1_ADC1_RESRDY: Handler = unhandled,
            /// Analog Comparator
            AC_AC: Handler = unhandled,
            /// Digital to Analog Converter
            DAC_DAC_OTHER: Handler = unhandled,
            /// DAC Buffer 0 Empty
            DAC_DAC_EMPTY_0: Handler = unhandled,
            /// DAC Buffer 1 Empty
            DAC_DAC_EMPTY_1: Handler = unhandled,
            /// DAC Filter 0 Result Ready
            DAC_DAC_RESRDY_0: Handler = unhandled,
            /// DAC Filter 1 Result Ready
            DAC_DAC_RESRDY_1: Handler = unhandled,
            /// Inter-IC Sound Interface
            I2S_I2S: Handler = unhandled,
            /// Parallel Capture Controller
            PCC_PCC: Handler = unhandled,
            /// Advanced Encryption Standard
            AES_AES: Handler = unhandled,
            /// True Random Generator
            TRNG_TRNG: Handler = unhandled,
            /// Integrity Check Monitor
            ICM_ICM: Handler = unhandled,
            /// Public-Key Cryptography Controller
            PUKCC_PUKCC: Handler = unhandled,
            /// Quad SPI interface
            QSPI_QSPI: Handler = unhandled,
            /// SD/MMC Host Controller 0
            SDHC0_SDHC0: Handler = unhandled,
            /// SD/MMC Host Controller 1
            SDHC1_SDHC1: Handler = unhandled,
        };

        pub const peripherals = struct {
            pub const PAC: *volatile types.peripherals.PAC = @ptrFromInt(0x40000000);
            pub const PM: *volatile types.peripherals.PM = @ptrFromInt(0x40000400);
            pub const MCLK: *volatile types.peripherals.MCLK = @ptrFromInt(0x40000800);
            pub const RSTC: *volatile types.peripherals.RSTC = @ptrFromInt(0x40000c00);
            /// Oscillators Control
            pub const OSCCTRL: *volatile types.peripherals.OSCCTRL.OSCCTRL = @ptrFromInt(0x40001000);
            pub const OSC32KCTRL: *volatile types.peripherals.OSC32KCTRL = @ptrFromInt(0x40001400);
            pub const SUPC: *volatile types.peripherals.SUPC = @ptrFromInt(0x40001800);
            pub const GCLK: *volatile types.peripherals.GCLK = @ptrFromInt(0x40001c00);
            pub const WDT: *volatile types.peripherals.WDT = @ptrFromInt(0x40002000);
            pub const RTC: *volatile types.peripherals.RTC = @ptrFromInt(0x40002400);
            pub const EIC: *volatile types.peripherals.EIC = @ptrFromInt(0x40002800);
            pub const FREQM: *volatile types.peripherals.FREQM = @ptrFromInt(0x40002c00);
            pub const SERCOM0: *volatile types.peripherals.SERCOM = @ptrFromInt(0x40003000);
            pub const SERCOM1: *volatile types.peripherals.SERCOM = @ptrFromInt(0x40003400);
            pub const TC0: *volatile types.peripherals.TC = @ptrFromInt(0x40003800);
            pub const TC1: *volatile types.peripherals.TC = @ptrFromInt(0x40003c00);
            /// Universal Serial Bus
            pub const USB: *volatile types.peripherals.USB.USB = @ptrFromInt(0x41000000);
            pub const DSU: *volatile types.peripherals.DSU = @ptrFromInt(0x41002000);
            pub const NVMCTRL: *volatile types.peripherals.NVMCTRL = @ptrFromInt(0x41004000);
            pub const CMCC: *volatile types.peripherals.CMCC = @ptrFromInt(0x41006000);
            /// Port Module
            pub const PORT: *volatile types.peripherals.PORT.PORT = @ptrFromInt(0x41008000);
            /// Direct Memory Access Controller
            pub const DMAC: *volatile types.peripherals.DMAC.DMAC = @ptrFromInt(0x4100a000);
            /// HSB Matrix
            pub const HMATRIX: *volatile types.peripherals.HMATRIXB.HMATRIXB = @ptrFromInt(0x4100c000);
            /// Event System Interface
            pub const EVSYS: *volatile types.peripherals.EVSYS.EVSYS = @ptrFromInt(0x4100e000);
            pub const SERCOM2: *volatile types.peripherals.SERCOM = @ptrFromInt(0x41012000);
            pub const SERCOM3: *volatile types.peripherals.SERCOM = @ptrFromInt(0x41014000);
            pub const TCC0: *volatile types.peripherals.TCC = @ptrFromInt(0x41016000);
            pub const TCC1: *volatile types.peripherals.TCC = @ptrFromInt(0x41018000);
            pub const TC2: *volatile types.peripherals.TC = @ptrFromInt(0x4101a000);
            pub const TC3: *volatile types.peripherals.TC = @ptrFromInt(0x4101c000);
            pub const RAMECC: *volatile types.peripherals.RAMECC = @ptrFromInt(0x41020000);
            pub const TCC2: *volatile types.peripherals.TCC = @ptrFromInt(0x42000c00);
            pub const TCC3: *volatile types.peripherals.TCC = @ptrFromInt(0x42001000);
            pub const TC4: *volatile types.peripherals.TC = @ptrFromInt(0x42001400);
            pub const TC5: *volatile types.peripherals.TC = @ptrFromInt(0x42001800);
            pub const PDEC: *volatile types.peripherals.PDEC = @ptrFromInt(0x42001c00);
            pub const AC: *volatile types.peripherals.AC = @ptrFromInt(0x42002000);
            pub const AES: *volatile types.peripherals.AES = @ptrFromInt(0x42002400);
            pub const TRNG: *volatile types.peripherals.TRNG = @ptrFromInt(0x42002800);
            /// Integrity Check Monitor
            pub const ICM: *volatile types.peripherals.ICM.ICM = @ptrFromInt(0x42002c00);
            pub const QSPI: *volatile types.peripherals.QSPI = @ptrFromInt(0x42003400);
            pub const CCL: *volatile types.peripherals.CCL = @ptrFromInt(0x42003800);
            pub const SERCOM4: *volatile types.peripherals.SERCOM = @ptrFromInt(0x43000000);
            pub const SERCOM5: *volatile types.peripherals.SERCOM = @ptrFromInt(0x43000400);
            pub const SERCOM6: *volatile types.peripherals.SERCOM = @ptrFromInt(0x43000800);
            pub const SERCOM7: *volatile types.peripherals.SERCOM = @ptrFromInt(0x43000c00);
            pub const TCC4: *volatile types.peripherals.TCC = @ptrFromInt(0x43001000);
            pub const TC6: *volatile types.peripherals.TC = @ptrFromInt(0x43001400);
            pub const TC7: *volatile types.peripherals.TC = @ptrFromInt(0x43001800);
            pub const ADC0: *volatile types.peripherals.ADC = @ptrFromInt(0x43001c00);
            pub const ADC1: *volatile types.peripherals.ADC = @ptrFromInt(0x43002000);
            pub const DAC: *volatile types.peripherals.DAC = @ptrFromInt(0x43002400);
            pub const I2S: *volatile types.peripherals.I2S = @ptrFromInt(0x43002800);
            pub const PCC: *volatile types.peripherals.PCC = @ptrFromInt(0x43002c00);
            pub const SDHC0: *volatile types.peripherals.SDHC = @ptrFromInt(0x45000000);
            pub const SDHC1: *volatile types.peripherals.SDHC = @ptrFromInt(0x46000000);
            pub const ITM: *volatile types.peripherals.ITM = @ptrFromInt(0xe0000000);
            pub const DWT: *volatile types.peripherals.DWT = @ptrFromInt(0xe0001000);
            pub const SystemControl: *volatile types.peripherals.SystemControl = @ptrFromInt(0xe000e000);
            pub const SysTick: *volatile types.peripherals.SysTick = @ptrFromInt(0xe000e010);
            pub const NVIC: *volatile types.peripherals.NVIC = @ptrFromInt(0xe000e100);
            pub const MPU: *volatile types.peripherals.MPU = @ptrFromInt(0xe000ed90);
            pub const CoreDebug: *volatile types.peripherals.CoreDebug = @ptrFromInt(0xe000edf0);
            pub const FPU: *volatile types.peripherals.FPU = @ptrFromInt(0xe000ef30);
            pub const TPIU: *volatile types.peripherals.TPIU = @ptrFromInt(0xe0040000);
            pub const ETM: *volatile types.peripherals.ETM = @ptrFromInt(0xe0041000);
        };
    };
};

pub const types = struct {
    pub const peripherals = struct {
        pub const AC = extern struct {
            pub const AC_COMPCTRL__FLEN = enum(u2) {
                /// No filtering
                OFF = 0x0,
                /// 3-bit majority function (2 of 3)
                MAJ3 = 0x1,
                /// 5-bit majority function (3 of 5)
                MAJ5 = 0x2,
                _,
            };

            pub const AC_COMPCTRL__HYST = enum(u2) {
                /// 25mV
                HYST25 = 0x0,
                /// 50mV
                HYST50 = 0x1,
                /// 75mV
                HYST75 = 0x2,
                /// 100mV
                HYST100 = 0x3,
            };

            pub const AC_COMPCTRL__INTSEL = enum(u2) {
                /// Interrupt on comparator output toggle
                TOGGLE = 0x0,
                /// Interrupt on comparator output rising
                RISING = 0x1,
                /// Interrupt on comparator output falling
                FALLING = 0x2,
                /// Interrupt on end of comparison (single-shot mode only)
                EOC = 0x3,
            };

            pub const AC_COMPCTRL__MUXNEG = enum(u3) {
                /// I/O pin 0
                PIN0 = 0x0,
                /// I/O pin 1
                PIN1 = 0x1,
                /// I/O pin 2
                PIN2 = 0x2,
                /// I/O pin 3
                PIN3 = 0x3,
                /// Ground
                GND = 0x4,
                /// VDD scaler
                VSCALE = 0x5,
                /// Internal bandgap voltage
                BANDGAP = 0x6,
                /// DAC output
                DAC = 0x7,
            };

            pub const AC_COMPCTRL__MUXPOS = enum(u3) {
                /// I/O pin 0
                PIN0 = 0x0,
                /// I/O pin 1
                PIN1 = 0x1,
                /// I/O pin 2
                PIN2 = 0x2,
                /// I/O pin 3
                PIN3 = 0x3,
                /// VDD Scaler
                VSCALE = 0x4,
                _,
            };

            pub const AC_COMPCTRL__OUT = enum(u2) {
                /// The output of COMPn is not routed to the COMPn I/O port
                OFF = 0x0,
                /// The asynchronous output of COMPn is routed to the COMPn I/O port
                ASYNC = 0x1,
                /// The synchronous output (including filtering) of COMPn is routed to the COMPn I/O port
                SYNC = 0x2,
                _,
            };

            pub const AC_COMPCTRL__SPEED = enum(u2) {
                /// High speed
                HIGH = 0x3,
                _,
            };

            pub const AC_STATUSA__WSTATE0 = enum(u2) {
                /// Signal is above window
                ABOVE = 0x0,
                /// Signal is inside window
                INSIDE = 0x1,
                /// Signal is below window
                BELOW = 0x2,
                _,
            };

            pub const AC_WINCTRL__WINTSEL0 = enum(u2) {
                /// Interrupt on signal above window
                ABOVE = 0x0,
                /// Interrupt on signal inside window
                INSIDE = 0x1,
                /// Interrupt on signal below window
                BELOW = 0x2,
                /// Interrupt on signal outside window
                OUTSIDE = 0x3,
            };

            /// Control A
            /// offset: 0x00
            CTRLA: mmio.Mmio(packed struct(u8) {
                /// Software Reset
                SWRST: u1,
                /// Enable
                ENABLE: u1,
                padding: u6 = 0,
            }),
            /// Control B
            /// offset: 0x01
            CTRLB: mmio.Mmio(packed struct(u8) {
                /// Comparator 0 Start Comparison
                START0: u1,
                /// Comparator 1 Start Comparison
                START1: u1,
                padding: u6 = 0,
            }),
            /// Event Control
            /// offset: 0x02
            EVCTRL: mmio.Mmio(packed struct(u16) {
                /// Comparator 0 Event Output Enable
                COMPEO0: u1,
                /// Comparator 1 Event Output Enable
                COMPEO1: u1,
                reserved4: u2 = 0,
                /// Window 0 Event Output Enable
                WINEO0: u1,
                reserved8: u3 = 0,
                /// Comparator 0 Event Input Enable
                COMPEI0: u1,
                /// Comparator 1 Event Input Enable
                COMPEI1: u1,
                reserved12: u2 = 0,
                /// Comparator 0 Input Event Invert Enable
                INVEI0: u1,
                /// Comparator 1 Input Event Invert Enable
                INVEI1: u1,
                padding: u2 = 0,
            }),
            /// Interrupt Enable Clear
            /// offset: 0x04
            INTENCLR: mmio.Mmio(packed struct(u8) {
                /// Comparator 0 Interrupt Enable
                COMP0: u1,
                /// Comparator 1 Interrupt Enable
                COMP1: u1,
                reserved4: u2 = 0,
                /// Window 0 Interrupt Enable
                WIN0: u1,
                padding: u3 = 0,
            }),
            /// Interrupt Enable Set
            /// offset: 0x05
            INTENSET: mmio.Mmio(packed struct(u8) {
                /// Comparator 0 Interrupt Enable
                COMP0: u1,
                /// Comparator 1 Interrupt Enable
                COMP1: u1,
                reserved4: u2 = 0,
                /// Window 0 Interrupt Enable
                WIN0: u1,
                padding: u3 = 0,
            }),
            /// Interrupt Flag Status and Clear
            /// offset: 0x06
            INTFLAG: mmio.Mmio(packed struct(u8) {
                /// Comparator 0
                COMP0: u1,
                /// Comparator 1
                COMP1: u1,
                reserved4: u2 = 0,
                /// Window 0
                WIN0: u1,
                padding: u3 = 0,
            }),
            /// Status A
            /// offset: 0x07
            STATUSA: mmio.Mmio(packed struct(u8) {
                /// Comparator 0 Current State
                STATE0: u1,
                /// Comparator 1 Current State
                STATE1: u1,
                reserved4: u2 = 0,
                /// Window 0 Current State
                WSTATE0: AC_STATUSA__WSTATE0,
                padding: u2 = 0,
            }),
            /// Status B
            /// offset: 0x08
            STATUSB: mmio.Mmio(packed struct(u8) {
                /// Comparator 0 Ready
                READY0: u1,
                /// Comparator 1 Ready
                READY1: u1,
                padding: u6 = 0,
            }),
            /// Debug Control
            /// offset: 0x09
            DBGCTRL: mmio.Mmio(packed struct(u8) {
                /// Debug Run
                DBGRUN: u1,
                padding: u7 = 0,
            }),
            /// Window Control
            /// offset: 0x0a
            WINCTRL: mmio.Mmio(packed struct(u8) {
                /// Window 0 Mode Enable
                WEN0: u1,
                /// Window 0 Interrupt Selection
                WINTSEL0: AC_WINCTRL__WINTSEL0,
                padding: u5 = 0,
            }),
            /// offset: 0x0b
            reserved12: [1]u8,
            /// Scaler n
            /// offset: 0x0c
            SCALER: [2]mmio.Mmio(packed struct(u8) {
                /// Scaler Value
                VALUE: u6,
                padding: u2 = 0,
            }),
            /// offset: 0x0e
            reserved16: [2]u8,
            /// Comparator Control n
            /// offset: 0x10
            COMPCTRL: [2]mmio.Mmio(packed struct(u32) {
                reserved1: u1 = 0,
                /// Enable
                ENABLE: u1,
                /// Single-Shot Mode
                SINGLE: u1,
                /// Interrupt Selection
                INTSEL: AC_COMPCTRL__INTSEL,
                reserved6: u1 = 0,
                /// Run in Standby
                RUNSTDBY: u1,
                reserved8: u1 = 0,
                /// Negative Input Mux Selection
                MUXNEG: AC_COMPCTRL__MUXNEG,
                reserved12: u1 = 0,
                /// Positive Input Mux Selection
                MUXPOS: AC_COMPCTRL__MUXPOS,
                /// Swap Inputs and Invert
                SWAP: u1,
                /// Speed Selection
                SPEED: AC_COMPCTRL__SPEED,
                reserved19: u1 = 0,
                /// Hysteresis Enable
                HYSTEN: u1,
                /// Hysteresis Level
                HYST: AC_COMPCTRL__HYST,
                reserved24: u2 = 0,
                /// Filter Length
                FLEN: AC_COMPCTRL__FLEN,
                reserved28: u1 = 0,
                /// Output
                OUT: AC_COMPCTRL__OUT,
                padding: u2 = 0,
            }),
            /// offset: 0x18
            reserved32: [8]u8,
            /// Synchronization Busy
            /// offset: 0x20
            SYNCBUSY: mmio.Mmio(packed struct(u32) {
                /// Software Reset Synchronization Busy
                SWRST: u1,
                /// Enable Synchronization Busy
                ENABLE: u1,
                /// WINCTRL Synchronization Busy
                WINCTRL: u1,
                /// COMPCTRL 0 Synchronization Busy
                COMPCTRL0: u1,
                /// COMPCTRL 1 Synchronization Busy
                COMPCTRL1: u1,
                padding: u27 = 0,
            }),
            /// Calibration
            /// offset: 0x24
            CALIB: mmio.Mmio(packed struct(u16) {
                /// COMP0/1 Bias Scaling
                BIAS0: u2,
                padding: u14 = 0,
            }),
        };

        pub const ADC = extern struct {
            pub const ADC_AVGCTRL__SAMPLENUM = enum(u4) {
                /// 1 sample
                @"1" = 0x0,
                /// 2 samples
                @"2" = 0x1,
                /// 4 samples
                @"4" = 0x2,
                /// 8 samples
                @"8" = 0x3,
                /// 16 samples
                @"16" = 0x4,
                /// 32 samples
                @"32" = 0x5,
                /// 64 samples
                @"64" = 0x6,
                /// 128 samples
                @"128" = 0x7,
                /// 256 samples
                @"256" = 0x8,
                /// 512 samples
                @"512" = 0x9,
                /// 1024 samples
                @"1024" = 0xa,
                _,
            };

            pub const ADC_CTRLA__DUALSEL = enum(u1) {
                /// Start event or software trigger will start a conversion on both ADCs
                BOTH = 0x0,
                /// START event or software trigger will alternatingly start a conversion on ADC0 and ADC1
                INTERLEAVE = 0x1,
            };

            pub const ADC_CTRLA__PRESCALER = enum(u3) {
                /// Peripheral clock divided by 2
                DIV2 = 0x0,
                /// Peripheral clock divided by 4
                DIV4 = 0x1,
                /// Peripheral clock divided by 8
                DIV8 = 0x2,
                /// Peripheral clock divided by 16
                DIV16 = 0x3,
                /// Peripheral clock divided by 32
                DIV32 = 0x4,
                /// Peripheral clock divided by 64
                DIV64 = 0x5,
                /// Peripheral clock divided by 128
                DIV128 = 0x6,
                /// Peripheral clock divided by 256
                DIV256 = 0x7,
            };

            pub const ADC_CTRLB__RESSEL = enum(u2) {
                /// 12-bit result
                @"12BIT" = 0x0,
                /// For averaging mode output
                @"16BIT" = 0x1,
                /// 10-bit result
                @"10BIT" = 0x2,
                /// 8-bit result
                @"8BIT" = 0x3,
            };

            pub const ADC_CTRLB__WINMODE = enum(u3) {
                /// No window mode (default)
                DISABLE = 0x0,
                /// RESULT > WINLT
                MODE1 = 0x1,
                /// RESULT < WINUT
                MODE2 = 0x2,
                /// WINLT < RESULT < WINUT
                MODE3 = 0x3,
                /// !(WINLT < RESULT < WINUT)
                MODE4 = 0x4,
                _,
            };

            pub const ADC_INPUTCTRL__MUXNEG = enum(u5) {
                /// ADC AIN0 Pin
                AIN0 = 0x0,
                /// ADC AIN1 Pin
                AIN1 = 0x1,
                /// ADC AIN2 Pin
                AIN2 = 0x2,
                /// ADC AIN3 Pin
                AIN3 = 0x3,
                /// ADC AIN4 Pin
                AIN4 = 0x4,
                /// ADC AIN5 Pin
                AIN5 = 0x5,
                /// ADC AIN6 Pin
                AIN6 = 0x6,
                /// ADC AIN7 Pin
                AIN7 = 0x7,
                /// Internal Ground
                GND = 0x18,
                _,
            };

            pub const ADC_INPUTCTRL__MUXPOS = enum(u5) {
                /// ADC AIN0 Pin
                AIN0 = 0x0,
                /// ADC AIN1 Pin
                AIN1 = 0x1,
                /// ADC AIN2 Pin
                AIN2 = 0x2,
                /// ADC AIN3 Pin
                AIN3 = 0x3,
                /// ADC AIN4 Pin
                AIN4 = 0x4,
                /// ADC AIN5 Pin
                AIN5 = 0x5,
                /// ADC AIN6 Pin
                AIN6 = 0x6,
                /// ADC AIN7 Pin
                AIN7 = 0x7,
                /// ADC AIN8 Pin
                AIN8 = 0x8,
                /// ADC AIN9 Pin
                AIN9 = 0x9,
                /// ADC AIN10 Pin
                AIN10 = 0xa,
                /// ADC AIN11 Pin
                AIN11 = 0xb,
                /// ADC AIN12 Pin
                AIN12 = 0xc,
                /// ADC AIN13 Pin
                AIN13 = 0xd,
                /// ADC AIN14 Pin
                AIN14 = 0xe,
                /// ADC AIN15 Pin
                AIN15 = 0xf,
                /// 1/4 Scaled Core Supply
                SCALEDCOREVCC = 0x18,
                /// 1/4 Scaled VBAT Supply
                SCALEDVBAT = 0x19,
                /// 1/4 Scaled I/O Supply
                SCALEDIOVCC = 0x1a,
                /// Bandgap Voltage
                BANDGAP = 0x1b,
                /// Temperature Sensor TSENSP
                PTAT = 0x1c,
                /// Temperature Sensor TSENSC
                CTAT = 0x1d,
                /// DAC Output
                DAC = 0x1e,
                /// PTC output (only on ADC0)
                PTC = 0x1f,
                _,
            };

            pub const ADC_REFCTRL__REFSEL = enum(u3) {
                /// Internal Bandgap Reference
                INTREF = 0x0,
                /// 1/2 VDDANA
                INTVCC0 = 0x2,
                /// VDDANA
                INTVCC1 = 0x3,
                /// External Reference A
                AREFA = 0x4,
                /// External Reference B
                AREFB = 0x5,
                /// External Reference C (only on ADC1)
                AREFC = 0x6,
                _,
            };

            /// Control A
            /// offset: 0x00
            CTRLA: mmio.Mmio(packed struct(u16) {
                /// Software Reset
                SWRST: u1,
                /// Enable
                ENABLE: u1,
                reserved3: u1 = 0,
                /// Dual Mode Trigger Selection
                DUALSEL: ADC_CTRLA__DUALSEL,
                /// Slave Enable
                SLAVEEN: u1,
                /// Run in Standby
                RUNSTDBY: u1,
                /// On Demand Control
                ONDEMAND: u1,
                /// Prescaler Configuration
                PRESCALER: ADC_CTRLA__PRESCALER,
                reserved15: u4 = 0,
                /// Rail to Rail Operation Enable
                R2R: u1,
            }),
            /// Event Control
            /// offset: 0x02
            EVCTRL: mmio.Mmio(packed struct(u8) {
                /// Flush Event Input Enable
                FLUSHEI: u1,
                /// Start Conversion Event Input Enable
                STARTEI: u1,
                /// Flush Event Invert Enable
                FLUSHINV: u1,
                /// Start Conversion Event Invert Enable
                STARTINV: u1,
                /// Result Ready Event Out
                RESRDYEO: u1,
                /// Window Monitor Event Out
                WINMONEO: u1,
                padding: u2 = 0,
            }),
            /// Debug Control
            /// offset: 0x03
            DBGCTRL: mmio.Mmio(packed struct(u8) {
                /// Debug Run
                DBGRUN: u1,
                padding: u7 = 0,
            }),
            /// Input Control
            /// offset: 0x04
            INPUTCTRL: mmio.Mmio(packed struct(u16) {
                /// Positive Mux Input Selection
                MUXPOS: ADC_INPUTCTRL__MUXPOS,
                reserved7: u2 = 0,
                /// Differential Mode
                DIFFMODE: u1,
                /// Negative Mux Input Selection
                MUXNEG: ADC_INPUTCTRL__MUXNEG,
                reserved15: u2 = 0,
                /// Stop DMA Sequencing
                DSEQSTOP: u1,
            }),
            /// Control B
            /// offset: 0x06
            CTRLB: mmio.Mmio(packed struct(u16) {
                /// Left-Adjusted Result
                LEFTADJ: u1,
                /// Free Running Mode
                FREERUN: u1,
                /// Digital Correction Logic Enable
                CORREN: u1,
                /// Conversion Result Resolution
                RESSEL: ADC_CTRLB__RESSEL,
                reserved8: u3 = 0,
                /// Window Monitor Mode
                WINMODE: ADC_CTRLB__WINMODE,
                /// Window Single Sample
                WINSS: u1,
                padding: u4 = 0,
            }),
            /// Reference Control
            /// offset: 0x08
            REFCTRL: mmio.Mmio(packed struct(u8) {
                /// Reference Selection
                REFSEL: ADC_REFCTRL__REFSEL,
                reserved7: u3 = 0,
                /// Reference Buffer Offset Compensation Enable
                REFCOMP: u1,
            }),
            /// offset: 0x09
            reserved10: [1]u8,
            /// Average Control
            /// offset: 0x0a
            AVGCTRL: mmio.Mmio(packed struct(u8) {
                /// Number of Samples to be Collected
                SAMPLENUM: ADC_AVGCTRL__SAMPLENUM,
                /// Adjusting Result / Division Coefficient
                ADJRES: u3,
                padding: u1 = 0,
            }),
            /// Sample Time Control
            /// offset: 0x0b
            SAMPCTRL: mmio.Mmio(packed struct(u8) {
                /// Sampling Time Length
                SAMPLEN: u6,
                reserved7: u1 = 0,
                /// Comparator Offset Compensation Enable
                OFFCOMP: u1,
            }),
            /// Window Monitor Lower Threshold
            /// offset: 0x0c
            WINLT: mmio.Mmio(packed struct(u16) {
                /// Window Lower Threshold
                WINLT: u16,
            }),
            /// Window Monitor Upper Threshold
            /// offset: 0x0e
            WINUT: mmio.Mmio(packed struct(u16) {
                /// Window Upper Threshold
                WINUT: u16,
            }),
            /// Gain Correction
            /// offset: 0x10
            GAINCORR: mmio.Mmio(packed struct(u16) {
                /// Gain Correction Value
                GAINCORR: u12,
                padding: u4 = 0,
            }),
            /// Offset Correction
            /// offset: 0x12
            OFFSETCORR: mmio.Mmio(packed struct(u16) {
                /// Offset Correction Value
                OFFSETCORR: u12,
                padding: u4 = 0,
            }),
            /// Software Trigger
            /// offset: 0x14
            SWTRIG: mmio.Mmio(packed struct(u8) {
                /// ADC Conversion Flush
                FLUSH: u1,
                /// Start ADC Conversion
                START: u1,
                padding: u6 = 0,
            }),
            /// offset: 0x15
            reserved44: [23]u8,
            /// Interrupt Enable Clear
            /// offset: 0x2c
            INTENCLR: mmio.Mmio(packed struct(u8) {
                /// Result Ready Interrupt Disable
                RESRDY: u1,
                /// Overrun Interrupt Disable
                OVERRUN: u1,
                /// Window Monitor Interrupt Disable
                WINMON: u1,
                padding: u5 = 0,
            }),
            /// Interrupt Enable Set
            /// offset: 0x2d
            INTENSET: mmio.Mmio(packed struct(u8) {
                /// Result Ready Interrupt Enable
                RESRDY: u1,
                /// Overrun Interrupt Enable
                OVERRUN: u1,
                /// Window Monitor Interrupt Enable
                WINMON: u1,
                padding: u5 = 0,
            }),
            /// Interrupt Flag Status and Clear
            /// offset: 0x2e
            INTFLAG: mmio.Mmio(packed struct(u8) {
                /// Result Ready Interrupt Flag
                RESRDY: u1,
                /// Overrun Interrupt Flag
                OVERRUN: u1,
                /// Window Monitor Interrupt Flag
                WINMON: u1,
                padding: u5 = 0,
            }),
            /// Status
            /// offset: 0x2f
            STATUS: mmio.Mmio(packed struct(u8) {
                /// ADC Busy Status
                ADCBUSY: u1,
                reserved2: u1 = 0,
                /// Window Comparator Counter
                WCC: u6,
            }),
            /// Synchronization Busy
            /// offset: 0x30
            SYNCBUSY: mmio.Mmio(packed struct(u32) {
                /// SWRST Synchronization Busy
                SWRST: u1,
                /// ENABLE Synchronization Busy
                ENABLE: u1,
                /// Input Control Synchronization Busy
                INPUTCTRL: u1,
                /// Control B Synchronization Busy
                CTRLB: u1,
                /// Reference Control Synchronization Busy
                REFCTRL: u1,
                /// Average Control Synchronization Busy
                AVGCTRL: u1,
                /// Sampling Time Control Synchronization Busy
                SAMPCTRL: u1,
                /// Window Monitor Lower Threshold Synchronization Busy
                WINLT: u1,
                /// Window Monitor Upper Threshold Synchronization Busy
                WINUT: u1,
                /// Gain Correction Synchronization Busy
                GAINCORR: u1,
                /// Offset Correction Synchronization Busy
                OFFSETCORR: u1,
                /// Software Trigger Synchronization Busy
                SWTRIG: u1,
                padding: u20 = 0,
            }),
            /// DMA Sequencial Data
            /// offset: 0x34
            DSEQDATA: mmio.Mmio(packed struct(u32) {
                /// DMA Sequential Data
                DATA: u32,
            }),
            /// DMA Sequential Control
            /// offset: 0x38
            DSEQCTRL: mmio.Mmio(packed struct(u32) {
                /// Input Control
                INPUTCTRL: u1,
                /// Control B
                CTRLB: u1,
                /// Reference Control
                REFCTRL: u1,
                /// Average Control
                AVGCTRL: u1,
                /// Sampling Time Control
                SAMPCTRL: u1,
                /// Window Monitor Lower Threshold
                WINLT: u1,
                /// Window Monitor Upper Threshold
                WINUT: u1,
                /// Gain Correction
                GAINCORR: u1,
                /// Offset Correction
                OFFSETCORR: u1,
                reserved31: u22 = 0,
                /// ADC Auto-Start Conversion
                AUTOSTART: u1,
            }),
            /// DMA Sequencial Status
            /// offset: 0x3c
            DSEQSTAT: mmio.Mmio(packed struct(u32) {
                /// Input Control
                INPUTCTRL: u1,
                /// Control B
                CTRLB: u1,
                /// Reference Control
                REFCTRL: u1,
                /// Average Control
                AVGCTRL: u1,
                /// Sampling Time Control
                SAMPCTRL: u1,
                /// Window Monitor Lower Threshold
                WINLT: u1,
                /// Window Monitor Upper Threshold
                WINUT: u1,
                /// Gain Correction
                GAINCORR: u1,
                /// Offset Correction
                OFFSETCORR: u1,
                reserved31: u22 = 0,
                /// DMA Sequencing Busy
                BUSY: u1,
            }),
            /// Result Conversion Value
            /// offset: 0x40
            RESULT: mmio.Mmio(packed struct(u16) {
                /// Result Conversion Value
                RESULT: u16,
            }),
            /// offset: 0x42
            reserved68: [2]u8,
            /// Last Sample Result
            /// offset: 0x44
            RESS: mmio.Mmio(packed struct(u16) {
                /// Last ADC conversion result
                RESS: u16,
            }),
            /// offset: 0x46
            reserved72: [2]u8,
            /// Calibration
            /// offset: 0x48
            CALIB: mmio.Mmio(packed struct(u16) {
                /// Bias Comparator Scaling
                BIASCOMP: u3,
                reserved4: u1 = 0,
                /// Bias R2R Ampli scaling
                BIASR2R: u3,
                reserved8: u1 = 0,
                /// Bias Reference Buffer Scaling
                BIASREFBUF: u3,
                padding: u5 = 0,
            }),
        };

        pub const AES = extern struct {
            pub const AES_CTRLA__AESMODE = enum(u3) {
                /// Electronic code book mode
                ECB = 0x0,
                /// Cipher block chaining mode
                CBC = 0x1,
                /// Output feedback mode
                OFB = 0x2,
                /// Cipher feedback mode
                CFB = 0x3,
                /// Counter mode
                COUNTER = 0x4,
                /// CCM mode
                CCM = 0x5,
                /// Galois counter mode
                GCM = 0x6,
                _,
            };

            pub const AES_CTRLA__CFBS = enum(u3) {
                /// 128-bit Input data block for Encryption/Decryption in Cipher Feedback mode
                @"128BIT" = 0x0,
                /// 64-bit Input data block for Encryption/Decryption in Cipher Feedback mode
                @"64BIT" = 0x1,
                /// 32-bit Input data block for Encryption/Decryption in Cipher Feedback mode
                @"32BIT" = 0x2,
                /// 16-bit Input data block for Encryption/Decryption in Cipher Feedback mode
                @"16BIT" = 0x3,
                /// 8-bit Input data block for Encryption/Decryption in Cipher Feedback mode
                @"8BIT" = 0x4,
                _,
            };

            pub const AES_CTRLA__CIPHER = enum(u1) {
                /// Decryption
                DEC = 0x0,
                /// Encryption
                ENC = 0x1,
            };

            pub const AES_CTRLA__KEYGEN = enum(u1) {
                /// No effect
                NONE = 0x0,
                /// Start Computation of the last NK words of the expanded key
                LAST = 0x1,
            };

            pub const AES_CTRLA__KEYSIZE = enum(u2) {
                /// 128-bit Key for Encryption / Decryption
                @"128BIT" = 0x0,
                /// 192-bit Key for Encryption / Decryption
                @"192BIT" = 0x1,
                /// 256-bit Key for Encryption / Decryption
                @"256BIT" = 0x2,
                _,
            };

            pub const AES_CTRLA__LOD = enum(u1) {
                /// No effect
                NONE = 0x0,
                /// Start encryption in Last Output Data mode
                LAST = 0x1,
            };

            pub const AES_CTRLA__STARTMODE = enum(u1) {
                /// Start Encryption / Decryption in Manual mode
                MANUAL = 0x0,
                /// Start Encryption / Decryption in Auto mode
                AUTO = 0x1,
            };

            pub const AES_CTRLA__XORKEY = enum(u1) {
                /// No effect
                NONE = 0x0,
                /// The user keyword gets XORed with the previous keyword register content.
                XOR = 0x1,
            };

            /// Control A
            /// offset: 0x00
            CTRLA: mmio.Mmio(packed struct(u32) {
                /// Software Reset
                SWRST: u1,
                /// Enable
                ENABLE: u1,
                /// AES Modes of operation
                AESMODE: AES_CTRLA__AESMODE,
                /// Cipher Feedback Block Size
                CFBS: AES_CTRLA__CFBS,
                /// Encryption Key Size
                KEYSIZE: AES_CTRLA__KEYSIZE,
                /// Cipher Mode
                CIPHER: AES_CTRLA__CIPHER,
                /// Start Mode Select
                STARTMODE: AES_CTRLA__STARTMODE,
                /// Last Output Data Mode
                LOD: AES_CTRLA__LOD,
                /// Last Key Generation
                KEYGEN: AES_CTRLA__KEYGEN,
                /// XOR Key Operation
                XORKEY: AES_CTRLA__XORKEY,
                reserved16: u1 = 0,
                /// Counter Measure Type
                CTYPE: u4,
                padding: u12 = 0,
            }),
            /// Control B
            /// offset: 0x04
            CTRLB: mmio.Mmio(packed struct(u8) {
                /// Start Encryption/Decryption
                START: u1,
                /// New message
                NEWMSG: u1,
                /// End of message
                EOM: u1,
                /// GF Multiplication
                GFMUL: u1,
                padding: u4 = 0,
            }),
            /// Interrupt Enable Clear
            /// offset: 0x05
            INTENCLR: mmio.Mmio(packed struct(u8) {
                /// Encryption Complete Interrupt Enable
                ENCCMP: u1,
                /// GF Multiplication Complete Interrupt Enable
                GFMCMP: u1,
                padding: u6 = 0,
            }),
            /// Interrupt Enable Set
            /// offset: 0x06
            INTENSET: mmio.Mmio(packed struct(u8) {
                /// Encryption Complete Interrupt Enable
                ENCCMP: u1,
                /// GF Multiplication Complete Interrupt Enable
                GFMCMP: u1,
                padding: u6 = 0,
            }),
            /// Interrupt Flag Status
            /// offset: 0x07
            INTFLAG: mmio.Mmio(packed struct(u8) {
                /// Encryption Complete
                ENCCMP: u1,
                /// GF Multiplication Complete
                GFMCMP: u1,
                padding: u6 = 0,
            }),
            /// Data buffer pointer
            /// offset: 0x08
            DATABUFPTR: mmio.Mmio(packed struct(u8) {
                /// Input Data Pointer
                INDATAPTR: u2,
                padding: u6 = 0,
            }),
            /// Debug control
            /// offset: 0x09
            DBGCTRL: mmio.Mmio(packed struct(u8) {
                /// Debug Run
                DBGRUN: u1,
                padding: u7 = 0,
            }),
            /// offset: 0x0a
            reserved12: [2]u8,
            /// Keyword n
            /// offset: 0x0c
            KEYWORD: [8]mmio.Mmio(packed struct(u32) {
                /// Key Word Value
                KEYWORD: u32,
            }),
            /// offset: 0x2c
            reserved56: [12]u8,
            /// Indata
            /// offset: 0x38
            INDATA: mmio.Mmio(packed struct(u32) {
                /// Data Value
                INDATA: u32,
            }),
            /// Initialisation Vector n
            /// offset: 0x3c
            INTVECTV: [4]mmio.Mmio(packed struct(u32) {
                /// Initialization Vector Value
                INTVECTV: u32,
            }),
            /// offset: 0x4c
            reserved92: [16]u8,
            /// Hash key n
            /// offset: 0x5c
            HASHKEY: [4]mmio.Mmio(packed struct(u32) {
                /// Hash Key Value
                HASHKEY: u32,
            }),
            /// Galois Hash n
            /// offset: 0x6c
            GHASH: [4]mmio.Mmio(packed struct(u32) {
                /// Galois Hash Value
                GHASH: u32,
            }),
            /// offset: 0x7c
            reserved128: [4]u8,
            /// Cipher Length
            /// offset: 0x80
            CIPLEN: mmio.Mmio(packed struct(u32) {
                /// Cipher Length
                CIPLEN: u32,
            }),
            /// Random Seed
            /// offset: 0x84
            RANDSEED: mmio.Mmio(packed struct(u32) {
                /// Random Seed
                RANDSEED: u32,
            }),
        };

        pub const CCL = extern struct {
            pub const CCL_CTRL__ENABLE = enum(u1) {
                /// The peripheral is disabled
                DISABLE = 0x0,
                /// The peripheral is enabled
                ENABLE = 0x1,
            };

            pub const CCL_CTRL__RUNSTDBY = enum(u1) {
                /// Generic clock is not required in standby sleep mode
                DISABLE = 0x0,
                /// Generic clock is required in standby sleep mode
                ENABLE = 0x1,
            };

            pub const CCL_CTRL__SWRST = enum(u1) {
                /// The peripheral is not reset
                DISABLE = 0x0,
                /// The peripheral is reset
                ENABLE = 0x1,
            };

            pub const CCL_LUTCTRL__EDGESEL = enum(u1) {
                /// Edge detector is disabled
                DISABLE = 0x0,
                /// Edge detector is enabled
                ENABLE = 0x1,
            };

            pub const CCL_LUTCTRL__ENABLE = enum(u1) {
                /// LUT block is disabled
                DISABLE = 0x0,
                /// LUT block is enabled
                ENABLE = 0x1,
            };

            pub const CCL_LUTCTRL__FILTSEL = enum(u2) {
                /// Filter disabled
                DISABLE = 0x0,
                /// Synchronizer enabled
                SYNCH = 0x1,
                /// Filter enabled
                FILTER = 0x2,
                _,
            };

            pub const CCL_LUTCTRL__INSEL = enum(u4) {
                /// Masked input
                MASK = 0x0,
                /// Feedback input source
                FEEDBACK = 0x1,
                /// Linked LUT input source
                LINK = 0x2,
                /// Event input source
                EVENT = 0x3,
                /// I/O pin input source
                IO = 0x4,
                /// AC input source
                AC = 0x5,
                /// TC input source
                TC = 0x6,
                /// Alternate TC input source
                ALTTC = 0x7,
                /// TCC input source
                TCC = 0x8,
                /// SERCOM input source
                SERCOM = 0x9,
                _,
            };

            pub const CCL_LUTCTRL__INVEI = enum(u1) {
                /// Incoming event is not inverted
                DISABLE = 0x0,
                /// Incoming event is inverted
                ENABLE = 0x1,
            };

            pub const CCL_LUTCTRL__LUTEI = enum(u1) {
                /// LUT incoming event is disabled
                DISABLE = 0x0,
                /// LUT incoming event is enabled
                ENABLE = 0x1,
            };

            pub const CCL_LUTCTRL__LUTEO = enum(u1) {
                /// LUT event output is disabled
                DISABLE = 0x0,
                /// LUT event output is enabled
                ENABLE = 0x1,
            };

            pub const CCL_SEQCTRL__SEQSEL = enum(u3) {
                /// Sequential logic is disabled
                DISABLE = 0x0,
                /// D flip flop
                DFF = 0x1,
                /// JK flip flop
                JK = 0x2,
                /// D latch
                LATCH = 0x3,
                /// RS latch
                RS = 0x4,
                _,
            };

            /// Control
            /// offset: 0x00
            CTRL: mmio.Mmio(packed struct(u8) {
                /// Software Reset
                SWRST: CCL_CTRL__SWRST,
                /// Enable
                ENABLE: CCL_CTRL__ENABLE,
                reserved6: u4 = 0,
                /// Run in Standby
                RUNSTDBY: CCL_CTRL__RUNSTDBY,
                padding: u1 = 0,
            }),
            /// offset: 0x01
            reserved4: [3]u8,
            /// SEQ Control x
            /// offset: 0x04
            SEQCTRL: [2]mmio.Mmio(packed struct(u8) {
                /// Sequential Selection
                SEQSEL: CCL_SEQCTRL__SEQSEL,
                padding: u4 = 0,
            }),
            /// offset: 0x06
            reserved8: [2]u8,
            /// LUT Control x
            /// offset: 0x08
            LUTCTRL: [4]mmio.Mmio(packed struct(u32) {
                reserved1: u1 = 0,
                /// LUT Enable
                ENABLE: CCL_LUTCTRL__ENABLE,
                reserved4: u2 = 0,
                /// Filter Selection
                FILTSEL: CCL_LUTCTRL__FILTSEL,
                reserved7: u1 = 0,
                /// Edge Selection
                EDGESEL: CCL_LUTCTRL__EDGESEL,
                /// Input Selection 0
                INSEL0: CCL_LUTCTRL__INSEL,
                /// Input Selection 1
                INSEL1: CCL_LUTCTRL__INSEL,
                /// Input Selection 2
                INSEL2: CCL_LUTCTRL__INSEL,
                /// Inverted Event Input Enable
                INVEI: CCL_LUTCTRL__INVEI,
                /// LUT Event Input Enable
                LUTEI: CCL_LUTCTRL__LUTEI,
                /// LUT Event Output Enable
                LUTEO: CCL_LUTCTRL__LUTEO,
                reserved24: u1 = 0,
                /// Truth Value
                TRUTH: u8,
            }),
        };

        pub const CMCC = extern struct {
            pub const CMCC_CFG__CSIZESW = enum(u2) {
                /// The Cache Size is configured to 1KB
                CONF_CSIZE_1KB = 0x0,
                /// The Cache Size is configured to 2KB
                CONF_CSIZE_2KB = 0x1,
                /// The Cache Size is configured to 4KB
                CONF_CSIZE_4KB = 0x2,
                _,
            };

            pub const CMCC_MAINT1__WAY = enum(u2) {
                /// Way 0 is selection for index invalidation
                WAY0 = 0x0,
                /// Way 1 is selection for index invalidation
                WAY1 = 0x1,
                /// Way 2 is selection for index invalidation
                WAY2 = 0x2,
                /// Way 3 is selection for index invalidation
                WAY3 = 0x3,
            };

            pub const CMCC_MCFG__MODE = enum(u2) {
                /// Cycle counter
                CYCLE_COUNT = 0x0,
                /// Instruction hit counter
                IHIT_COUNT = 0x1,
                /// Data hit counter
                DHIT_COUNT = 0x2,
                _,
            };

            pub const CMCC_TYPE__CLSIZE = enum(u2) {
                /// Cache Line Size is 16 bytes
                CLSIZE_16B = 0x2,
                _,
            };

            pub const CMCC_TYPE__CSIZE = enum(u2) {
                /// Cache Size is 1 KB
                CSIZE_1KB = 0x0,
                /// Cache Size is 2 KB
                CSIZE_2KB = 0x1,
                /// Cache Size is 4 KB
                CSIZE_4KB = 0x2,
                _,
            };

            pub const CMCC_TYPE__WAYNUM = enum(u2) {
                /// 4-WAY set associative
                ARCH4WAY = 0x2,
                _,
            };

            /// Cache Type Register
            /// offset: 0x00
            TYPE: mmio.Mmio(packed struct(u32) {
                reserved1: u1 = 0,
                /// dynamic Clock Gating supported
                GCLK: u1,
                reserved4: u2 = 0,
                /// Round Robin Policy supported
                RRP: u1,
                /// Number of Way
                WAYNUM: CMCC_TYPE__WAYNUM,
                /// Lock Down supported
                LCKDOWN: u1,
                /// Cache Size
                CSIZE: CMCC_TYPE__CSIZE,
                /// Cache Line Size
                CLSIZE: CMCC_TYPE__CLSIZE,
                padding: u18 = 0,
            }),
            /// Cache Configuration Register
            /// offset: 0x04
            CFG: mmio.Mmio(packed struct(u32) {
                reserved1: u1 = 0,
                /// Instruction Cache Disable
                ICDIS: u1,
                /// Data Cache Disable
                DCDIS: u1,
                reserved4: u1 = 0,
                /// Cache size configured by software
                CSIZESW: CMCC_CFG__CSIZESW,
                padding: u25 = 0,
            }),
            /// Cache Control Register
            /// offset: 0x08
            CTRL: mmio.Mmio(packed struct(u32) {
                /// Cache Controller Enable
                CEN: u1,
                padding: u31 = 0,
            }),
            /// Cache Status Register
            /// offset: 0x0c
            SR: mmio.Mmio(packed struct(u32) {
                /// Cache Controller Status
                CSTS: u1,
                padding: u31 = 0,
            }),
            /// Cache Lock per Way Register
            /// offset: 0x10
            LCKWAY: mmio.Mmio(packed struct(u32) {
                /// Lockdown way Register
                LCKWAY: u4,
                padding: u28 = 0,
            }),
            /// offset: 0x14
            reserved32: [12]u8,
            /// Cache Maintenance Register 0
            /// offset: 0x20
            MAINT0: mmio.Mmio(packed struct(u32) {
                /// Cache Controller invalidate All
                INVALL: u1,
                padding: u31 = 0,
            }),
            /// Cache Maintenance Register 1
            /// offset: 0x24
            MAINT1: mmio.Mmio(packed struct(u32) {
                reserved4: u4 = 0,
                /// Invalidate Index
                INDEX: u8,
                reserved28: u16 = 0,
                /// Invalidate Way
                WAY: CMCC_MAINT1__WAY,
            }),
            /// Cache Monitor Configuration Register
            /// offset: 0x28
            MCFG: mmio.Mmio(packed struct(u32) {
                /// Cache Controller Monitor Counter Mode
                MODE: CMCC_MCFG__MODE,
                padding: u30 = 0,
            }),
            /// Cache Monitor Enable Register
            /// offset: 0x2c
            MEN: mmio.Mmio(packed struct(u32) {
                /// Cache Controller Monitor Enable
                MENABLE: u1,
                padding: u31 = 0,
            }),
            /// Cache Monitor Control Register
            /// offset: 0x30
            MCTRL: mmio.Mmio(packed struct(u32) {
                /// Cache Controller Software Reset
                SWRST: u1,
                padding: u31 = 0,
            }),
            /// Cache Monitor Status Register
            /// offset: 0x34
            MSR: mmio.Mmio(packed struct(u32) {
                /// Monitor Event Counter
                EVENT_CNT: u32,
            }),
        };

        pub const CoreDebug = extern struct {
            /// Debug Halting Control and Status Register
            /// offset: 0x00
            DHCSR: mmio.Mmio(packed struct(u32) {
                C_DEBUGEN: u1,
                C_HALT: u1,
                C_STEP: u1,
                C_MASKINTS: u1,
                reserved5: u1 = 0,
                C_SNAPSTALL: u1,
                reserved16: u10 = 0,
                S_REGRDY: u1,
                S_HALT: u1,
                S_SLEEP: u1,
                S_LOCKUP: u1,
                reserved24: u4 = 0,
                S_RETIRE_ST: u1,
                S_RESET_ST: u1,
                padding: u6 = 0,
            }),
            /// Debug Core Register Selector Register
            /// offset: 0x04
            DCRSR: mmio.Mmio(packed struct(u32) {
                REGSEL: u5,
                reserved16: u11 = 0,
                REGWnR: u1,
                padding: u15 = 0,
            }),
            /// Debug Core Register Data Register
            /// offset: 0x08
            DCRDR: u32,
            /// Debug Exception and Monitor Control Register
            /// offset: 0x0c
            DEMCR: mmio.Mmio(packed struct(u32) {
                VC_CORERESET: u1,
                reserved4: u3 = 0,
                VC_MMERR: u1,
                VC_NOCPERR: u1,
                VC_CHKERR: u1,
                VC_STATERR: u1,
                VC_BUSERR: u1,
                VC_INTERR: u1,
                VC_HARDERR: u1,
                reserved16: u5 = 0,
                MON_EN: u1,
                MON_PEND: u1,
                MON_STEP: u1,
                MON_REQ: u1,
                reserved24: u4 = 0,
                TRCENA: u1,
                padding: u7 = 0,
            }),
        };

        pub const DAC = extern struct {
            pub const DAC_CTRLB__REFSEL = enum(u2) {
                /// External reference unbuffered
                VREFPU = 0x0,
                /// Analog supply
                VDDANA = 0x1,
                /// External reference buffered
                VREFPB = 0x2,
                /// Internal bandgap reference
                INTREF = 0x3,
            };

            pub const DAC_DACCTRL__CCTRL = enum(u2) {
                /// 100kSPS
                CC100K = 0x0,
                /// 500kSPS
                CC1M = 0x1,
                /// 1MSPS
                CC12M = 0x2,
                _,
            };

            pub const DAC_DACCTRL__OSR = enum(u3) {
                /// No Over Sampling
                OSR_1 = 0x0,
                /// 2x Over Sampling Ratio
                OSR_2 = 0x1,
                /// 4x Over Sampling Ratio
                OSR_4 = 0x2,
                /// 8x Over Sampling Ratio
                OSR_8 = 0x3,
                /// 16x Over Sampling Ratio
                OSR_16 = 0x4,
                /// 32x Over Sampling Ratio
                OSR_32 = 0x5,
                _,
            };

            pub const DAC_DACCTRL__REFRESH = enum(u4) {
                /// Do not Refresh
                REFRESH_0 = 0x0,
                /// Refresh every 30 us
                REFRESH_1 = 0x1,
                /// Refresh every 60 us
                REFRESH_2 = 0x2,
                /// Refresh every 90 us
                REFRESH_3 = 0x3,
                /// Refresh every 120 us
                REFRESH_4 = 0x4,
                /// Refresh every 150 us
                REFRESH_5 = 0x5,
                /// Refresh every 180 us
                REFRESH_6 = 0x6,
                /// Refresh every 210 us
                REFRESH_7 = 0x7,
                /// Refresh every 240 us
                REFRESH_8 = 0x8,
                /// Refresh every 270 us
                REFRESH_9 = 0x9,
                /// Refresh every 300 us
                REFRESH_10 = 0xa,
                /// Refresh every 330 us
                REFRESH_11 = 0xb,
                /// Refresh every 360 us
                REFRESH_12 = 0xc,
                /// Refresh every 390 us
                REFRESH_13 = 0xd,
                /// Refresh every 420 us
                REFRESH_14 = 0xe,
                /// Refresh every 450 us
                REFRESH_15 = 0xf,
            };

            /// Control A
            /// offset: 0x00
            CTRLA: mmio.Mmio(packed struct(u8) {
                /// Software Reset
                SWRST: u1,
                /// Enable DAC Controller
                ENABLE: u1,
                padding: u6 = 0,
            }),
            /// Control B
            /// offset: 0x01
            CTRLB: mmio.Mmio(packed struct(u8) {
                /// Differential mode enable
                DIFF: u1,
                /// Reference Selection for DAC0/1
                REFSEL: DAC_CTRLB__REFSEL,
                padding: u5 = 0,
            }),
            /// Event Control
            /// offset: 0x02
            EVCTRL: mmio.Mmio(packed struct(u8) {
                /// Start Conversion Event Input DAC 0
                STARTEI0: u1,
                /// Start Conversion Event Input DAC 1
                STARTEI1: u1,
                /// Data Buffer Empty Event Output DAC 0
                EMPTYEO0: u1,
                /// Data Buffer Empty Event Output DAC 1
                EMPTYEO1: u1,
                /// Enable Invertion of DAC 0 input event
                INVEI0: u1,
                /// Enable Invertion of DAC 1 input event
                INVEI1: u1,
                /// Result Ready Event Output 0
                RESRDYEO0: u1,
                /// Result Ready Event Output 1
                RESRDYEO1: u1,
            }),
            /// offset: 0x03
            reserved4: [1]u8,
            /// Interrupt Enable Clear
            /// offset: 0x04
            INTENCLR: mmio.Mmio(packed struct(u8) {
                /// Underrun 0 Interrupt Enable
                UNDERRUN0: u1,
                /// Underrun 1 Interrupt Enable
                UNDERRUN1: u1,
                /// Data Buffer 0 Empty Interrupt Enable
                EMPTY0: u1,
                /// Data Buffer 1 Empty Interrupt Enable
                EMPTY1: u1,
                /// Result 0 Ready Interrupt Enable
                RESRDY0: u1,
                /// Result 1 Ready Interrupt Enable
                RESRDY1: u1,
                /// Overrun 0 Interrupt Enable
                OVERRUN0: u1,
                /// Overrun 1 Interrupt Enable
                OVERRUN1: u1,
            }),
            /// Interrupt Enable Set
            /// offset: 0x05
            INTENSET: mmio.Mmio(packed struct(u8) {
                /// Underrun 0 Interrupt Enable
                UNDERRUN0: u1,
                /// Underrun 1 Interrupt Enable
                UNDERRUN1: u1,
                /// Data Buffer 0 Empty Interrupt Enable
                EMPTY0: u1,
                /// Data Buffer 1 Empty Interrupt Enable
                EMPTY1: u1,
                /// Result 0 Ready Interrupt Enable
                RESRDY0: u1,
                /// Result 1 Ready Interrupt Enable
                RESRDY1: u1,
                /// Overrun 0 Interrupt Enable
                OVERRUN0: u1,
                /// Overrun 1 Interrupt Enable
                OVERRUN1: u1,
            }),
            /// Interrupt Flag Status and Clear
            /// offset: 0x06
            INTFLAG: mmio.Mmio(packed struct(u8) {
                /// Result 0 Underrun
                UNDERRUN0: u1,
                /// Result 1 Underrun
                UNDERRUN1: u1,
                /// Data Buffer 0 Empty
                EMPTY0: u1,
                /// Data Buffer 1 Empty
                EMPTY1: u1,
                /// Result 0 Ready
                RESRDY0: u1,
                /// Result 1 Ready
                RESRDY1: u1,
                /// Result 0 Overrun
                OVERRUN0: u1,
                /// Result 1 Overrun
                OVERRUN1: u1,
            }),
            /// Status
            /// offset: 0x07
            STATUS: mmio.Mmio(packed struct(u8) {
                /// DAC 0 Startup Ready
                READY0: u1,
                /// DAC 1 Startup Ready
                READY1: u1,
                /// DAC 0 End of Conversion
                EOC0: u1,
                /// DAC 1 End of Conversion
                EOC1: u1,
                padding: u4 = 0,
            }),
            /// Synchronization Busy
            /// offset: 0x08
            SYNCBUSY: mmio.Mmio(packed struct(u32) {
                /// Software Reset
                SWRST: u1,
                /// DAC Enable Status
                ENABLE: u1,
                /// Data DAC 0
                DATA0: u1,
                /// Data DAC 1
                DATA1: u1,
                /// Data Buffer DAC 0
                DATABUF0: u1,
                /// Data Buffer DAC 1
                DATABUF1: u1,
                padding: u26 = 0,
            }),
            /// DAC n Control
            /// offset: 0x0c
            DACCTRL: [2]mmio.Mmio(packed struct(u16) {
                /// Left Adjusted Data
                LEFTADJ: u1,
                /// Enable DAC0
                ENABLE: u1,
                /// Current Control
                CCTRL: DAC_DACCTRL__CCTRL,
                reserved5: u1 = 0,
                /// Standalone Filter
                FEXT: u1,
                /// Run in Standby
                RUNSTDBY: u1,
                /// Dithering Mode
                DITHER: u1,
                /// Refresh period
                REFRESH: DAC_DACCTRL__REFRESH,
                reserved13: u1 = 0,
                /// Sampling Rate
                OSR: DAC_DACCTRL__OSR,
            }),
            /// DAC n Data
            /// offset: 0x10
            DATA: [2]mmio.Mmio(packed struct(u16) {
                /// DAC0 Data
                DATA: u16,
            }),
            /// DAC n Data Buffer
            /// offset: 0x14
            DATABUF: [2]mmio.Mmio(packed struct(u16) {
                /// DAC0 Data Buffer
                DATABUF: u16,
            }),
            /// Debug Control
            /// offset: 0x18
            DBGCTRL: mmio.Mmio(packed struct(u8) {
                /// Debug Run
                DBGRUN: u1,
                padding: u7 = 0,
            }),
            /// offset: 0x19
            reserved28: [3]u8,
            /// Filter Result
            /// offset: 0x1c
            RESULT: [2]mmio.Mmio(packed struct(u16) {
                /// Filter Result
                RESULT: u16,
            }),
        };

        pub const DMAC = struct {
            pub const DMAC_BTCTRL__BEATSIZE = enum(u2) {
                /// 8-bit bus transfer
                BYTE = 0x0,
                /// 16-bit bus transfer
                HWORD = 0x1,
                /// 32-bit bus transfer
                WORD = 0x2,
                _,
            };

            pub const DMAC_BTCTRL__BLOCKACT = enum(u2) {
                /// Channel will be disabled if it is the last block transfer in the transaction
                NOACT = 0x0,
                /// Channel will be disabled if it is the last block transfer in the transaction and block interrupt
                INT = 0x1,
                /// Channel suspend operation is completed
                SUSPEND = 0x2,
                /// Both channel suspend operation and block interrupt
                BOTH = 0x3,
            };

            pub const DMAC_BTCTRL__EVOSEL = enum(u2) {
                /// Event generation disabled
                DISABLE = 0x0,
                /// Block event strobe
                BLOCK = 0x1,
                /// Burst event strobe
                BURST = 0x3,
                _,
            };

            pub const DMAC_BTCTRL__STEPSEL = enum(u1) {
                /// Step size settings apply to the destination address
                DST = 0x0,
                /// Step size settings apply to the source address
                SRC = 0x1,
            };

            pub const DMAC_BTCTRL__STEPSIZE = enum(u3) {
                /// Next ADDR = ADDR + (1<<BEATSIZE) * 1
                X1 = 0x0,
                /// Next ADDR = ADDR + (1<<BEATSIZE) * 2
                X2 = 0x1,
                /// Next ADDR = ADDR + (1<<BEATSIZE) * 4
                X4 = 0x2,
                /// Next ADDR = ADDR + (1<<BEATSIZE) * 8
                X8 = 0x3,
                /// Next ADDR = ADDR + (1<<BEATSIZE) * 16
                X16 = 0x4,
                /// Next ADDR = ADDR + (1<<BEATSIZE) * 32
                X32 = 0x5,
                /// Next ADDR = ADDR + (1<<BEATSIZE) * 64
                X64 = 0x6,
                /// Next ADDR = ADDR + (1<<BEATSIZE) * 128
                X128 = 0x7,
            };

            pub const DMAC_CHCTRLA__BURSTLEN = enum(u4) {
                /// Single-beat burst length
                SINGLE = 0x0,
                /// 2-beats burst length
                @"2BEAT" = 0x1,
                /// 3-beats burst length
                @"3BEAT" = 0x2,
                /// 4-beats burst length
                @"4BEAT" = 0x3,
                /// 5-beats burst length
                @"5BEAT" = 0x4,
                /// 6-beats burst length
                @"6BEAT" = 0x5,
                /// 7-beats burst length
                @"7BEAT" = 0x6,
                /// 8-beats burst length
                @"8BEAT" = 0x7,
                /// 9-beats burst length
                @"9BEAT" = 0x8,
                /// 10-beats burst length
                @"10BEAT" = 0x9,
                /// 11-beats burst length
                @"11BEAT" = 0xa,
                /// 12-beats burst length
                @"12BEAT" = 0xb,
                /// 13-beats burst length
                @"13BEAT" = 0xc,
                /// 14-beats burst length
                @"14BEAT" = 0xd,
                /// 15-beats burst length
                @"15BEAT" = 0xe,
                /// 16-beats burst length
                @"16BEAT" = 0xf,
            };

            pub const DMAC_CHCTRLA__THRESHOLD = enum(u2) {
                /// Destination write starts after each beat source address read
                @"1BEAT" = 0x0,
                /// Destination write starts after 2-beats source address read
                @"2BEATS" = 0x1,
                /// Destination write starts after 4-beats source address read
                @"4BEATS" = 0x2,
                /// Destination write starts after 8-beats source address read
                @"8BEATS" = 0x3,
            };

            pub const DMAC_CHCTRLA__TRIGACT = enum(u2) {
                /// One trigger required for each block transfer
                BLOCK = 0x0,
                /// One trigger required for each burst transfer
                BURST = 0x2,
                /// One trigger required for each transaction
                TRANSACTION = 0x3,
                _,
            };

            pub const DMAC_CHCTRLA__TRIGSRC = enum(u1) {
                /// Only software/event triggers
                DISABLE = 0x0,
                _,
            };

            pub const DMAC_CHCTRLB__CMD = enum(u2) {
                /// No action
                NOACT = 0x0,
                /// Channel suspend operation
                SUSPEND = 0x1,
                /// Channel resume operation
                RESUME = 0x2,
                _,
            };

            pub const DMAC_CHEVCTRL__EVACT = enum(u3) {
                /// No action
                NOACT = 0x0,
                /// Transfer and periodic transfer trigger
                TRIG = 0x1,
                /// Conditional transfer trigger
                CTRIG = 0x2,
                /// Conditional block transfer
                CBLOCK = 0x3,
                /// Channel suspend operation
                SUSPEND = 0x4,
                /// Channel resume operation
                RESUME = 0x5,
                /// Skip next block suspend action
                SSKIP = 0x6,
                /// Increase priority
                INCPRI = 0x7,
            };

            pub const DMAC_CHEVCTRL__EVOMODE = enum(u1) {
                /// Block event output selection. Refer to BTCTRL.EVOSEL for available selections.
                DEFAULT = 0x0,
                /// Ongoing trigger action
                TRIGACT = 0x1,
            };

            pub const DMAC_CHPRILVL__PRILVL = enum(u2) {
                /// Channel Priority Level 0 (Lowest Level)
                LVL0 = 0x0,
                /// Channel Priority Level 1
                LVL1 = 0x1,
                /// Channel Priority Level 2
                LVL2 = 0x2,
                /// Channel Priority Level 3 (Highest Level)
                LVL3 = 0x3,
            };

            pub const DMAC_CRCCTRL__CRCBEATSIZE = enum(u2) {
                /// 8-bit bus transfer
                BYTE = 0x0,
                /// 16-bit bus transfer
                HWORD = 0x1,
                /// 32-bit bus transfer
                WORD = 0x2,
                _,
            };

            pub const DMAC_CRCCTRL__CRCMODE = enum(u2) {
                /// Default operating mode
                DEFAULT = 0x0,
                /// Memory CRC monitor operating mode
                CRCMON = 0x2,
                /// Memory CRC generation operating mode
                CRCGEN = 0x3,
                _,
            };

            pub const DMAC_CRCCTRL__CRCPOLY = enum(u1) {
                /// CRC-16 (CRC-CCITT)
                CRC16 = 0x0,
                /// CRC32 (IEEE 802.3)
                CRC32 = 0x1,
            };

            pub const DMAC_CRCCTRL__CRCSRC = enum(u6) {
                /// CRC Disabled
                DISABLE = 0x0,
                /// I/O interface
                IO = 0x1,
                /// DMA Channel 0
                CHN0 = 0x20,
                /// DMA Channel 1
                CHN1 = 0x21,
                /// DMA Channel 2
                CHN2 = 0x22,
                /// DMA Channel 3
                CHN3 = 0x23,
                /// DMA Channel 4
                CHN4 = 0x24,
                /// DMA Channel 5
                CHN5 = 0x25,
                /// DMA Channel 6
                CHN6 = 0x26,
                /// DMA Channel 7
                CHN7 = 0x27,
                /// DMA Channel 8
                CHN8 = 0x28,
                /// DMA Channel 9
                CHN9 = 0x29,
                /// DMA Channel 10
                CHN10 = 0x2a,
                /// DMA Channel 11
                CHN11 = 0x2b,
                /// DMA Channel 12
                CHN12 = 0x2c,
                /// DMA Channel 13
                CHN13 = 0x2d,
                /// DMA Channel 14
                CHN14 = 0x2e,
                /// DMA Channel 15
                CHN15 = 0x2f,
                /// DMA Channel 16
                CHN16 = 0x30,
                /// DMA Channel 17
                CHN17 = 0x31,
                /// DMA Channel 18
                CHN18 = 0x32,
                /// DMA Channel 19
                CHN19 = 0x33,
                /// DMA Channel 20
                CHN20 = 0x34,
                /// DMA Channel 21
                CHN21 = 0x35,
                /// DMA Channel 22
                CHN22 = 0x36,
                /// DMA Channel 23
                CHN23 = 0x37,
                /// DMA Channel 24
                CHN24 = 0x38,
                /// DMA Channel 25
                CHN25 = 0x39,
                /// DMA Channel 26
                CHN26 = 0x3a,
                /// DMA Channel 27
                CHN27 = 0x3b,
                /// DMA Channel 28
                CHN28 = 0x3c,
                /// DMA Channel 29
                CHN29 = 0x3d,
                /// DMA Channel 30
                CHN30 = 0x3e,
                /// DMA Channel 31
                CHN31 = 0x3f,
                _,
            };

            pub const DMAC_PRICTRL0__QOS0 = enum(u2) {
                /// Regular delivery
                REGULAR = 0x0,
                /// Bandwidth shortage
                SHORTAGE = 0x1,
                /// Latency sensitive
                SENSITIVE = 0x2,
                /// Latency critical
                CRITICAL = 0x3,
            };

            pub const DMAC_PRICTRL0__QOS1 = enum(u2) {
                /// Regular delivery
                REGULAR = 0x0,
                /// Bandwidth shortage
                SHORTAGE = 0x1,
                /// Latency sensitive
                SENSITIVE = 0x2,
                /// Latency critical
                CRITICAL = 0x3,
            };

            pub const DMAC_PRICTRL0__QOS2 = enum(u2) {
                /// Regular delivery
                REGULAR = 0x0,
                /// Bandwidth shortage
                SHORTAGE = 0x1,
                /// Latency sensitive
                SENSITIVE = 0x2,
                /// Latency critical
                CRITICAL = 0x3,
            };

            pub const DMAC_PRICTRL0__QOS3 = enum(u2) {
                /// Regular delivery
                REGULAR = 0x0,
                /// Bandwidth shortage
                SHORTAGE = 0x1,
                /// Latency sensitive
                SENSITIVE = 0x2,
                /// Latency critical
                CRITICAL = 0x3,
            };

            pub const CHANNEL = extern struct {
                /// Channel n Control A
                /// offset: 0x00
                CHCTRLA: mmio.Mmio(packed struct(u32) {
                    /// Channel Software Reset
                    SWRST: u1,
                    /// Channel Enable
                    ENABLE: u1,
                    reserved6: u4 = 0,
                    /// Channel Run in Standby
                    RUNSTDBY: u1,
                    reserved8: u1 = 0,
                    /// Trigger Source
                    TRIGSRC: DMAC_CHCTRLA__TRIGSRC,
                    reserved20: u5 = 0,
                    /// Trigger Action
                    TRIGACT: DMAC_CHCTRLA__TRIGACT,
                    reserved24: u2 = 0,
                    /// Burst Length
                    BURSTLEN: DMAC_CHCTRLA__BURSTLEN,
                    /// FIFO Threshold
                    THRESHOLD: DMAC_CHCTRLA__THRESHOLD,
                    padding: u2 = 0,
                }),
                /// Channel n Control B
                /// offset: 0x04
                CHCTRLB: mmio.Mmio(packed struct(u8) {
                    /// Software Command
                    CMD: DMAC_CHCTRLB__CMD,
                    padding: u6 = 0,
                }),
                /// Channel n Priority Level
                /// offset: 0x05
                CHPRILVL: mmio.Mmio(packed struct(u8) {
                    /// Channel Priority Level
                    PRILVL: DMAC_CHPRILVL__PRILVL,
                    padding: u6 = 0,
                }),
                /// Channel n Event Control
                /// offset: 0x06
                CHEVCTRL: mmio.Mmio(packed struct(u8) {
                    /// Channel Event Input Action
                    EVACT: DMAC_CHEVCTRL__EVACT,
                    reserved4: u1 = 0,
                    /// Channel Event Output Mode
                    EVOMODE: DMAC_CHEVCTRL__EVOMODE,
                    /// Channel Event Input Enable
                    EVIE: u1,
                    /// Channel Event Output Enable
                    EVOE: u1,
                }),
                /// offset: 0x07
                reserved12: [5]u8,
                /// Channel n Interrupt Enable Clear
                /// offset: 0x0c
                CHINTENCLR: mmio.Mmio(packed struct(u8) {
                    /// Channel Transfer Error Interrupt Enable
                    TERR: u1,
                    /// Channel Transfer Complete Interrupt Enable
                    TCMPL: u1,
                    /// Channel Suspend Interrupt Enable
                    SUSP: u1,
                    padding: u5 = 0,
                }),
                /// Channel n Interrupt Enable Set
                /// offset: 0x0d
                CHINTENSET: mmio.Mmio(packed struct(u8) {
                    /// Channel Transfer Error Interrupt Enable
                    TERR: u1,
                    /// Channel Transfer Complete Interrupt Enable
                    TCMPL: u1,
                    /// Channel Suspend Interrupt Enable
                    SUSP: u1,
                    padding: u5 = 0,
                }),
                /// Channel n Interrupt Flag Status and Clear
                /// offset: 0x0e
                CHINTFLAG: mmio.Mmio(packed struct(u8) {
                    /// Channel Transfer Error
                    TERR: u1,
                    /// Channel Transfer Complete
                    TCMPL: u1,
                    /// Channel Suspend
                    SUSP: u1,
                    padding: u5 = 0,
                }),
                /// Channel n Status
                /// offset: 0x0f
                CHSTATUS: mmio.Mmio(packed struct(u8) {
                    /// Channel Pending
                    PEND: u1,
                    /// Channel Busy
                    BUSY: u1,
                    /// Channel Fetch Error
                    FERR: u1,
                    /// Channel CRC Error
                    CRCERR: u1,
                    padding: u4 = 0,
                }),
            };

            /// Direct Memory Access Controller
            pub const DMAC = extern struct {
                /// Control
                /// offset: 0x00
                CTRL: mmio.Mmio(packed struct(u16) {
                    /// Software Reset
                    SWRST: u1,
                    /// DMA Enable
                    DMAENABLE: u1,
                    reserved8: u6 = 0,
                    /// Priority Level 0 Enable
                    LVLEN0: u1,
                    /// Priority Level 1 Enable
                    LVLEN1: u1,
                    /// Priority Level 2 Enable
                    LVLEN2: u1,
                    /// Priority Level 3 Enable
                    LVLEN3: u1,
                    padding: u4 = 0,
                }),
                /// CRC Control
                /// offset: 0x02
                CRCCTRL: mmio.Mmio(packed struct(u16) {
                    /// CRC Beat Size
                    CRCBEATSIZE: DMAC_CRCCTRL__CRCBEATSIZE,
                    /// CRC Polynomial Type
                    CRCPOLY: DMAC_CRCCTRL__CRCPOLY,
                    reserved8: u4 = 0,
                    /// CRC Input Source
                    CRCSRC: DMAC_CRCCTRL__CRCSRC,
                    /// CRC Operating Mode
                    CRCMODE: DMAC_CRCCTRL__CRCMODE,
                }),
                /// CRC Data Input
                /// offset: 0x04
                CRCDATAIN: mmio.Mmio(packed struct(u32) {
                    /// CRC Data Input
                    CRCDATAIN: u32,
                }),
                /// CRC Checksum
                /// offset: 0x08
                CRCCHKSUM: mmio.Mmio(packed struct(u32) {
                    /// CRC Checksum
                    CRCCHKSUM: u32,
                }),
                /// CRC Status
                /// offset: 0x0c
                CRCSTATUS: mmio.Mmio(packed struct(u8) {
                    /// CRC Module Busy
                    CRCBUSY: u1,
                    /// CRC Zero
                    CRCZERO: u1,
                    /// CRC Error
                    CRCERR: u1,
                    padding: u5 = 0,
                }),
                /// Debug Control
                /// offset: 0x0d
                DBGCTRL: mmio.Mmio(packed struct(u8) {
                    /// Debug Run
                    DBGRUN: u1,
                    padding: u7 = 0,
                }),
                /// offset: 0x0e
                reserved16: [2]u8,
                /// Software Trigger Control
                /// offset: 0x10
                SWTRIGCTRL: mmio.Mmio(packed struct(u32) {
                    /// Channel 0 Software Trigger
                    SWTRIG0: u1,
                    /// Channel 1 Software Trigger
                    SWTRIG1: u1,
                    /// Channel 2 Software Trigger
                    SWTRIG2: u1,
                    /// Channel 3 Software Trigger
                    SWTRIG3: u1,
                    /// Channel 4 Software Trigger
                    SWTRIG4: u1,
                    /// Channel 5 Software Trigger
                    SWTRIG5: u1,
                    /// Channel 6 Software Trigger
                    SWTRIG6: u1,
                    /// Channel 7 Software Trigger
                    SWTRIG7: u1,
                    /// Channel 8 Software Trigger
                    SWTRIG8: u1,
                    /// Channel 9 Software Trigger
                    SWTRIG9: u1,
                    /// Channel 10 Software Trigger
                    SWTRIG10: u1,
                    /// Channel 11 Software Trigger
                    SWTRIG11: u1,
                    /// Channel 12 Software Trigger
                    SWTRIG12: u1,
                    /// Channel 13 Software Trigger
                    SWTRIG13: u1,
                    /// Channel 14 Software Trigger
                    SWTRIG14: u1,
                    /// Channel 15 Software Trigger
                    SWTRIG15: u1,
                    /// Channel 16 Software Trigger
                    SWTRIG16: u1,
                    /// Channel 17 Software Trigger
                    SWTRIG17: u1,
                    /// Channel 18 Software Trigger
                    SWTRIG18: u1,
                    /// Channel 19 Software Trigger
                    SWTRIG19: u1,
                    /// Channel 20 Software Trigger
                    SWTRIG20: u1,
                    /// Channel 21 Software Trigger
                    SWTRIG21: u1,
                    /// Channel 22 Software Trigger
                    SWTRIG22: u1,
                    /// Channel 23 Software Trigger
                    SWTRIG23: u1,
                    /// Channel 24 Software Trigger
                    SWTRIG24: u1,
                    /// Channel 25 Software Trigger
                    SWTRIG25: u1,
                    /// Channel 26 Software Trigger
                    SWTRIG26: u1,
                    /// Channel 27 Software Trigger
                    SWTRIG27: u1,
                    /// Channel 28 Software Trigger
                    SWTRIG28: u1,
                    /// Channel 29 Software Trigger
                    SWTRIG29: u1,
                    /// Channel 30 Software Trigger
                    SWTRIG30: u1,
                    /// Channel 31 Software Trigger
                    SWTRIG31: u1,
                }),
                /// Priority Control 0
                /// offset: 0x14
                PRICTRL0: mmio.Mmio(packed struct(u32) {
                    /// Level 0 Channel Priority Number
                    LVLPRI0: u5,
                    /// Level 0 Quality of Service
                    QOS0: DMAC_PRICTRL0__QOS0,
                    /// Level 0 Round-Robin Scheduling Enable
                    RRLVLEN0: u1,
                    /// Level 1 Channel Priority Number
                    LVLPRI1: u5,
                    /// Level 1 Quality of Service
                    QOS1: DMAC_PRICTRL0__QOS1,
                    /// Level 1 Round-Robin Scheduling Enable
                    RRLVLEN1: u1,
                    /// Level 2 Channel Priority Number
                    LVLPRI2: u5,
                    /// Level 2 Quality of Service
                    QOS2: DMAC_PRICTRL0__QOS2,
                    /// Level 2 Round-Robin Scheduling Enable
                    RRLVLEN2: u1,
                    /// Level 3 Channel Priority Number
                    LVLPRI3: u5,
                    /// Level 3 Quality of Service
                    QOS3: DMAC_PRICTRL0__QOS3,
                    /// Level 3 Round-Robin Scheduling Enable
                    RRLVLEN3: u1,
                }),
                /// offset: 0x18
                reserved32: [8]u8,
                /// Interrupt Pending
                /// offset: 0x20
                INTPEND: mmio.Mmio(packed struct(u16) {
                    /// Channel ID
                    ID: u5,
                    reserved8: u3 = 0,
                    /// Transfer Error
                    TERR: u1,
                    /// Transfer Complete
                    TCMPL: u1,
                    /// Channel Suspend
                    SUSP: u1,
                    reserved12: u1 = 0,
                    /// CRC Error
                    CRCERR: u1,
                    /// Fetch Error
                    FERR: u1,
                    /// Busy
                    BUSY: u1,
                    /// Pending
                    PEND: u1,
                }),
                /// offset: 0x22
                reserved36: [2]u8,
                /// Interrupt Status
                /// offset: 0x24
                INTSTATUS: mmio.Mmio(packed struct(u32) {
                    /// Channel 0 Pending Interrupt
                    CHINT0: u1,
                    /// Channel 1 Pending Interrupt
                    CHINT1: u1,
                    /// Channel 2 Pending Interrupt
                    CHINT2: u1,
                    /// Channel 3 Pending Interrupt
                    CHINT3: u1,
                    /// Channel 4 Pending Interrupt
                    CHINT4: u1,
                    /// Channel 5 Pending Interrupt
                    CHINT5: u1,
                    /// Channel 6 Pending Interrupt
                    CHINT6: u1,
                    /// Channel 7 Pending Interrupt
                    CHINT7: u1,
                    /// Channel 8 Pending Interrupt
                    CHINT8: u1,
                    /// Channel 9 Pending Interrupt
                    CHINT9: u1,
                    /// Channel 10 Pending Interrupt
                    CHINT10: u1,
                    /// Channel 11 Pending Interrupt
                    CHINT11: u1,
                    /// Channel 12 Pending Interrupt
                    CHINT12: u1,
                    /// Channel 13 Pending Interrupt
                    CHINT13: u1,
                    /// Channel 14 Pending Interrupt
                    CHINT14: u1,
                    /// Channel 15 Pending Interrupt
                    CHINT15: u1,
                    /// Channel 16 Pending Interrupt
                    CHINT16: u1,
                    /// Channel 17 Pending Interrupt
                    CHINT17: u1,
                    /// Channel 18 Pending Interrupt
                    CHINT18: u1,
                    /// Channel 19 Pending Interrupt
                    CHINT19: u1,
                    /// Channel 20 Pending Interrupt
                    CHINT20: u1,
                    /// Channel 21 Pending Interrupt
                    CHINT21: u1,
                    /// Channel 22 Pending Interrupt
                    CHINT22: u1,
                    /// Channel 23 Pending Interrupt
                    CHINT23: u1,
                    /// Channel 24 Pending Interrupt
                    CHINT24: u1,
                    /// Channel 25 Pending Interrupt
                    CHINT25: u1,
                    /// Channel 26 Pending Interrupt
                    CHINT26: u1,
                    /// Channel 27 Pending Interrupt
                    CHINT27: u1,
                    /// Channel 28 Pending Interrupt
                    CHINT28: u1,
                    /// Channel 29 Pending Interrupt
                    CHINT29: u1,
                    /// Channel 30 Pending Interrupt
                    CHINT30: u1,
                    /// Channel 31 Pending Interrupt
                    CHINT31: u1,
                }),
                /// Busy Channels
                /// offset: 0x28
                BUSYCH: mmio.Mmio(packed struct(u32) {
                    /// Busy Channel 0
                    BUSYCH0: u1,
                    /// Busy Channel 1
                    BUSYCH1: u1,
                    /// Busy Channel 2
                    BUSYCH2: u1,
                    /// Busy Channel 3
                    BUSYCH3: u1,
                    /// Busy Channel 4
                    BUSYCH4: u1,
                    /// Busy Channel 5
                    BUSYCH5: u1,
                    /// Busy Channel 6
                    BUSYCH6: u1,
                    /// Busy Channel 7
                    BUSYCH7: u1,
                    /// Busy Channel 8
                    BUSYCH8: u1,
                    /// Busy Channel 9
                    BUSYCH9: u1,
                    /// Busy Channel 10
                    BUSYCH10: u1,
                    /// Busy Channel 11
                    BUSYCH11: u1,
                    /// Busy Channel 12
                    BUSYCH12: u1,
                    /// Busy Channel 13
                    BUSYCH13: u1,
                    /// Busy Channel 14
                    BUSYCH14: u1,
                    /// Busy Channel 15
                    BUSYCH15: u1,
                    /// Busy Channel 16
                    BUSYCH16: u1,
                    /// Busy Channel 17
                    BUSYCH17: u1,
                    /// Busy Channel 18
                    BUSYCH18: u1,
                    /// Busy Channel 19
                    BUSYCH19: u1,
                    /// Busy Channel 20
                    BUSYCH20: u1,
                    /// Busy Channel 21
                    BUSYCH21: u1,
                    /// Busy Channel 22
                    BUSYCH22: u1,
                    /// Busy Channel 23
                    BUSYCH23: u1,
                    /// Busy Channel 24
                    BUSYCH24: u1,
                    /// Busy Channel 25
                    BUSYCH25: u1,
                    /// Busy Channel 26
                    BUSYCH26: u1,
                    /// Busy Channel 27
                    BUSYCH27: u1,
                    /// Busy Channel 28
                    BUSYCH28: u1,
                    /// Busy Channel 29
                    BUSYCH29: u1,
                    /// Busy Channel 30
                    BUSYCH30: u1,
                    /// Busy Channel 31
                    BUSYCH31: u1,
                }),
                /// Pending Channels
                /// offset: 0x2c
                PENDCH: mmio.Mmio(packed struct(u32) {
                    /// Pending Channel 0
                    PENDCH0: u1,
                    /// Pending Channel 1
                    PENDCH1: u1,
                    /// Pending Channel 2
                    PENDCH2: u1,
                    /// Pending Channel 3
                    PENDCH3: u1,
                    /// Pending Channel 4
                    PENDCH4: u1,
                    /// Pending Channel 5
                    PENDCH5: u1,
                    /// Pending Channel 6
                    PENDCH6: u1,
                    /// Pending Channel 7
                    PENDCH7: u1,
                    /// Pending Channel 8
                    PENDCH8: u1,
                    /// Pending Channel 9
                    PENDCH9: u1,
                    /// Pending Channel 10
                    PENDCH10: u1,
                    /// Pending Channel 11
                    PENDCH11: u1,
                    /// Pending Channel 12
                    PENDCH12: u1,
                    /// Pending Channel 13
                    PENDCH13: u1,
                    /// Pending Channel 14
                    PENDCH14: u1,
                    /// Pending Channel 15
                    PENDCH15: u1,
                    /// Pending Channel 16
                    PENDCH16: u1,
                    /// Pending Channel 17
                    PENDCH17: u1,
                    /// Pending Channel 18
                    PENDCH18: u1,
                    /// Pending Channel 19
                    PENDCH19: u1,
                    /// Pending Channel 20
                    PENDCH20: u1,
                    /// Pending Channel 21
                    PENDCH21: u1,
                    /// Pending Channel 22
                    PENDCH22: u1,
                    /// Pending Channel 23
                    PENDCH23: u1,
                    /// Pending Channel 24
                    PENDCH24: u1,
                    /// Pending Channel 25
                    PENDCH25: u1,
                    /// Pending Channel 26
                    PENDCH26: u1,
                    /// Pending Channel 27
                    PENDCH27: u1,
                    /// Pending Channel 28
                    PENDCH28: u1,
                    /// Pending Channel 29
                    PENDCH29: u1,
                    /// Pending Channel 30
                    PENDCH30: u1,
                    /// Pending Channel 31
                    PENDCH31: u1,
                }),
                /// Active Channel and Levels
                /// offset: 0x30
                ACTIVE: mmio.Mmio(packed struct(u32) {
                    /// Level 0 Channel Trigger Request Executing
                    LVLEX0: u1,
                    /// Level 1 Channel Trigger Request Executing
                    LVLEX1: u1,
                    /// Level 2 Channel Trigger Request Executing
                    LVLEX2: u1,
                    /// Level 3 Channel Trigger Request Executing
                    LVLEX3: u1,
                    reserved8: u4 = 0,
                    /// Active Channel ID
                    ID: u5,
                    reserved15: u2 = 0,
                    /// Active Channel Busy
                    ABUSY: u1,
                    /// Active Channel Block Transfer Count
                    BTCNT: u16,
                }),
                /// Descriptor Memory Section Base Address
                /// offset: 0x34
                BASEADDR: mmio.Mmio(packed struct(u32) {
                    /// Descriptor Memory Base Address
                    BASEADDR: u32,
                }),
                /// Write-Back Memory Section Base Address
                /// offset: 0x38
                WRBADDR: mmio.Mmio(packed struct(u32) {
                    /// Write-Back Memory Base Address
                    WRBADDR: u32,
                }),
                /// offset: 0x3c
                reserved64: [4]u8,
                /// offset: 0x40
                CHANNEL: [32]u128,
            };

            /// Direct Memory Access Controller
            pub const DMAC_DESCRIPTOR = extern struct {
                /// Block Transfer Control
                /// offset: 0x00
                BTCTRL: mmio.Mmio(packed struct(u16) {
                    /// Descriptor Valid
                    VALID: u1,
                    /// Block Event Output Selection
                    EVOSEL: DMAC_BTCTRL__EVOSEL,
                    /// Block Action
                    BLOCKACT: DMAC_BTCTRL__BLOCKACT,
                    reserved8: u3 = 0,
                    /// Beat Size
                    BEATSIZE: DMAC_BTCTRL__BEATSIZE,
                    /// Source Address Increment Enable
                    SRCINC: u1,
                    /// Destination Address Increment Enable
                    DSTINC: u1,
                    /// Step Selection
                    STEPSEL: DMAC_BTCTRL__STEPSEL,
                    /// Address Increment Step Size
                    STEPSIZE: DMAC_BTCTRL__STEPSIZE,
                }),
                /// Block Transfer Count
                /// offset: 0x02
                BTCNT: mmio.Mmio(packed struct(u16) {
                    /// Block Transfer Count
                    BTCNT: u16,
                }),
                /// Block Transfer Source Address
                /// offset: 0x04
                SRCADDR: mmio.Mmio(packed struct(u32) {
                    /// Transfer Source Address
                    SRCADDR: u32,
                }),
                /// Block Transfer Destination Address
                /// offset: 0x08
                DSTADDR: mmio.Mmio(packed struct(u32) {
                    /// CRC Checksum Initial Value
                    CHKINIT: u32,
                }),
                /// Next Descriptor Address
                /// offset: 0x0c
                DESCADDR: mmio.Mmio(packed struct(u32) {
                    /// Next Descriptor Address
                    DESCADDR: u32,
                }),
            };
        };

        pub const DSU = extern struct {
            pub const DSU_CFG__DCCDMALEVEL = enum(u1) {
                /// Trigger rises when DCC is empty
                EMPTY = 0x0,
                /// Trigger rises when DCC is full
                FULL = 0x1,
            };

            pub const DSU_DID__FAMILY = enum(u2) {
                /// General purpose microcontroller
                SAMD5X = 0x0,
                /// PicoPower
                SAME5X = 0x3,
                _,
            };

            pub const DSU_DID__PROCESSOR = enum(u3) {
                /// Cortex-M4 with FPU
                CM4F = 0x6,
                _,
            };

            pub const DSU_DID__SERIES = enum(u3) {
                /// SAM E51
                SAME51 = 0x1,
                /// SAM E53
                SAME53 = 0x3,
                /// SAM E54
                SAME54 = 0x4,
                /// SAM D51
                SAMD51 = 0x6,
                _,
            };

            /// Control
            /// offset: 0x00
            CTRL: mmio.Mmio(packed struct(u8) {
                /// Software Reset
                SWRST: u1,
                reserved2: u1 = 0,
                /// 32-bit Cyclic Redundancy Code
                CRC: u1,
                /// Memory built-in self-test
                MBIST: u1,
                /// Chip-Erase
                CE: u1,
                padding: u3 = 0,
            }),
            /// Status A
            /// offset: 0x01
            STATUSA: mmio.Mmio(packed struct(u8) {
                /// Done
                DONE: u1,
                /// CPU Reset Phase Extension
                CRSTEXT: u1,
                /// Bus Error
                BERR: u1,
                /// Failure
                FAIL: u1,
                /// Protection Error
                PERR: u1,
                padding: u3 = 0,
            }),
            /// Status B
            /// offset: 0x02
            STATUSB: mmio.Mmio(packed struct(u8) {
                /// Protected
                PROT: u1,
                /// Debugger Present
                DBGPRES: u1,
                /// Debug Communication Channel 0 Dirty
                DCCD0: u1,
                /// Debug Communication Channel 1 Dirty
                DCCD1: u1,
                /// Hot-Plugging Enable
                HPE: u1,
                /// Chip Erase Locked
                CELCK: u1,
                padding: u2 = 0,
            }),
            /// offset: 0x03
            reserved4: [1]u8,
            /// Address
            /// offset: 0x04
            ADDR: mmio.Mmio(packed struct(u32) {
                /// Access Mode
                AMOD: u2,
                /// Address
                ADDR: u30,
            }),
            /// Length
            /// offset: 0x08
            LENGTH: mmio.Mmio(packed struct(u32) {
                reserved2: u2 = 0,
                /// Length
                LENGTH: u30,
            }),
            /// Data
            /// offset: 0x0c
            DATA: mmio.Mmio(packed struct(u32) {
                /// Data
                DATA: u32,
            }),
            /// Debug Communication Channel n
            /// offset: 0x10
            DCC: [2]mmio.Mmio(packed struct(u32) {
                /// Data
                DATA: u32,
            }),
            /// Device Identification
            /// offset: 0x18
            DID: mmio.Mmio(packed struct(u32) {
                /// Device Select
                DEVSEL: u8,
                /// Revision Number
                REVISION: u4,
                /// Die Number
                DIE: u4,
                /// Series
                SERIES: DSU_DID__SERIES,
                reserved23: u1 = 0,
                /// Family
                FAMILY: DSU_DID__FAMILY,
                /// Processor
                PROCESSOR: DSU_DID__PROCESSOR,
            }),
            /// Configuration
            /// offset: 0x1c
            CFG: mmio.Mmio(packed struct(u32) {
                /// Latency Quality Of Service
                LQOS: u2,
                /// DMA Trigger Level
                DCCDMALEVEL: DSU_CFG__DCCDMALEVEL,
                /// Trace Control
                ETBRAMEN: u1,
                padding: u27 = 0,
            }),
            /// offset: 0x20
            reserved240: [208]u8,
            /// Device Configuration
            /// offset: 0xf0
            DCFG: [2]mmio.Mmio(packed struct(u32) {
                /// Device Configuration
                DCFG: u32,
            }),
            /// offset: 0xf8
            reserved4096: [3848]u8,
            /// CoreSight ROM Table Entry 0
            /// offset: 0x1000
            ENTRY0: mmio.Mmio(packed struct(u32) {
                /// Entry Present
                EPRES: u1,
                /// Format
                FMT: u1,
                reserved12: u10 = 0,
                /// Address Offset
                ADDOFF: u20,
            }),
            /// CoreSight ROM Table Entry 1
            /// offset: 0x1004
            ENTRY1: u32,
            /// CoreSight ROM Table End
            /// offset: 0x1008
            END: mmio.Mmio(packed struct(u32) {
                /// End Marker
                END: u32,
            }),
            /// offset: 0x100c
            reserved8140: [4032]u8,
            /// CoreSight ROM Table Memory Type
            /// offset: 0x1fcc
            MEMTYPE: mmio.Mmio(packed struct(u32) {
                /// System Memory Present
                SMEMP: u1,
                padding: u31 = 0,
            }),
            /// Peripheral Identification 4
            /// offset: 0x1fd0
            PID4: mmio.Mmio(packed struct(u32) {
                /// JEP-106 Continuation Code
                JEPCC: u4,
                /// 4KB count
                FKBC: u4,
                padding: u24 = 0,
            }),
            /// Peripheral Identification 5
            /// offset: 0x1fd4
            PID5: u32,
            /// Peripheral Identification 6
            /// offset: 0x1fd8
            PID6: u32,
            /// Peripheral Identification 7
            /// offset: 0x1fdc
            PID7: u32,
            /// Peripheral Identification 0
            /// offset: 0x1fe0
            PID0: mmio.Mmio(packed struct(u32) {
                /// Part Number Low
                PARTNBL: u8,
                padding: u24 = 0,
            }),
            /// Peripheral Identification 1
            /// offset: 0x1fe4
            PID1: mmio.Mmio(packed struct(u32) {
                /// Part Number High
                PARTNBH: u4,
                /// Low part of the JEP-106 Identity Code
                JEPIDCL: u4,
                padding: u24 = 0,
            }),
            /// Peripheral Identification 2
            /// offset: 0x1fe8
            PID2: mmio.Mmio(packed struct(u32) {
                /// JEP-106 Identity Code High
                JEPIDCH: u3,
                /// JEP-106 Identity Code is used
                JEPU: u1,
                /// Revision Number
                REVISION: u4,
                padding: u24 = 0,
            }),
            /// Peripheral Identification 3
            /// offset: 0x1fec
            PID3: mmio.Mmio(packed struct(u32) {
                /// ARM CUSMOD
                CUSMOD: u4,
                /// Revision Number
                REVAND: u4,
                padding: u24 = 0,
            }),
            /// Component Identification 0
            /// offset: 0x1ff0
            CID0: mmio.Mmio(packed struct(u32) {
                /// Preamble Byte 0
                PREAMBLEB0: u8,
                padding: u24 = 0,
            }),
            /// Component Identification 1
            /// offset: 0x1ff4
            CID1: mmio.Mmio(packed struct(u32) {
                /// Preamble
                PREAMBLE: u4,
                /// Component Class
                CCLASS: u4,
                padding: u24 = 0,
            }),
            /// Component Identification 2
            /// offset: 0x1ff8
            CID2: mmio.Mmio(packed struct(u32) {
                /// Preamble Byte 2
                PREAMBLEB2: u8,
                padding: u24 = 0,
            }),
            /// Component Identification 3
            /// offset: 0x1ffc
            CID3: mmio.Mmio(packed struct(u32) {
                /// Preamble Byte 3
                PREAMBLEB3: u8,
                padding: u24 = 0,
            }),
        };

        pub const DWT = extern struct {
            /// Control Register
            /// offset: 0x00
            CTRL: mmio.Mmio(packed struct(u32) {
                CYCCNTENA: u1,
                POSTPRESET: u4,
                POSTINIT: u4,
                CYCTAP: u1,
                SYNCTAP: u2,
                PCSAMPLENA: u1,
                reserved16: u3 = 0,
                EXCTRCENA: u1,
                CPIEVTENA: u1,
                EXCEVTENA: u1,
                SLEEPEVTENA: u1,
                LSUEVTENA: u1,
                FOLDEVTENA: u1,
                CYCEVTENA: u1,
                reserved24: u1 = 0,
                NOPRFCNT: u1,
                NOCYCCNT: u1,
                NOEXTTRIG: u1,
                NOTRCPKT: u1,
                NUMCOMP: u4,
            }),
            /// Cycle Count Register
            /// offset: 0x04
            CYCCNT: u32,
            /// CPI Count Register
            /// offset: 0x08
            CPICNT: mmio.Mmio(packed struct(u32) {
                CPICNT: u8,
                padding: u24 = 0,
            }),
            /// Exception Overhead Count Register
            /// offset: 0x0c
            EXCCNT: mmio.Mmio(packed struct(u32) {
                EXCCNT: u8,
                padding: u24 = 0,
            }),
            /// Sleep Count Register
            /// offset: 0x10
            SLEEPCNT: mmio.Mmio(packed struct(u32) {
                SLEEPCNT: u8,
                padding: u24 = 0,
            }),
            /// LSU Count Register
            /// offset: 0x14
            LSUCNT: mmio.Mmio(packed struct(u32) {
                LSUCNT: u8,
                padding: u24 = 0,
            }),
            /// Folded-instruction Count Register
            /// offset: 0x18
            FOLDCNT: mmio.Mmio(packed struct(u32) {
                FOLDCNT: u8,
                padding: u24 = 0,
            }),
            /// Program Counter Sample Register
            /// offset: 0x1c
            PCSR: u32,
            /// Comparator Register 0
            /// offset: 0x20
            COMP0: u32,
            /// Mask Register 0
            /// offset: 0x24
            MASK0: mmio.Mmio(packed struct(u32) {
                MASK: u5,
                padding: u27 = 0,
            }),
            /// Function Register 0
            /// offset: 0x28
            FUNCTION0: mmio.Mmio(packed struct(u32) {
                FUNCTION: u4,
                reserved5: u1 = 0,
                EMITRANGE: u1,
                reserved7: u1 = 0,
                CYCMATCH: u1,
                DATAVMATCH: u1,
                LNK1ENA: u1,
                DATAVSIZE: u2,
                DATAVADDR0: u4,
                DATAVADDR1: u4,
                reserved24: u4 = 0,
                MATCHED: u1,
                padding: u7 = 0,
            }),
            /// offset: 0x2c
            reserved48: [4]u8,
            /// Comparator Register 1
            /// offset: 0x30
            COMP1: u32,
            /// Mask Register 1
            /// offset: 0x34
            MASK1: mmio.Mmio(packed struct(u32) {
                MASK: u5,
                padding: u27 = 0,
            }),
            /// Function Register 1
            /// offset: 0x38
            FUNCTION1: mmio.Mmio(packed struct(u32) {
                FUNCTION: u4,
                reserved5: u1 = 0,
                EMITRANGE: u1,
                reserved7: u1 = 0,
                CYCMATCH: u1,
                DATAVMATCH: u1,
                LNK1ENA: u1,
                DATAVSIZE: u2,
                DATAVADDR0: u4,
                DATAVADDR1: u4,
                reserved24: u4 = 0,
                MATCHED: u1,
                padding: u7 = 0,
            }),
            /// offset: 0x3c
            reserved64: [4]u8,
            /// Comparator Register 2
            /// offset: 0x40
            COMP2: u32,
            /// Mask Register 2
            /// offset: 0x44
            MASK2: mmio.Mmio(packed struct(u32) {
                MASK: u5,
                padding: u27 = 0,
            }),
            /// Function Register 2
            /// offset: 0x48
            FUNCTION2: mmio.Mmio(packed struct(u32) {
                FUNCTION: u4,
                reserved5: u1 = 0,
                EMITRANGE: u1,
                reserved7: u1 = 0,
                CYCMATCH: u1,
                DATAVMATCH: u1,
                LNK1ENA: u1,
                DATAVSIZE: u2,
                DATAVADDR0: u4,
                DATAVADDR1: u4,
                reserved24: u4 = 0,
                MATCHED: u1,
                padding: u7 = 0,
            }),
            /// offset: 0x4c
            reserved80: [4]u8,
            /// Comparator Register 3
            /// offset: 0x50
            COMP3: u32,
            /// Mask Register 3
            /// offset: 0x54
            MASK3: mmio.Mmio(packed struct(u32) {
                MASK: u5,
                padding: u27 = 0,
            }),
            /// Function Register 3
            /// offset: 0x58
            FUNCTION3: mmio.Mmio(packed struct(u32) {
                FUNCTION: u4,
                reserved5: u1 = 0,
                EMITRANGE: u1,
                reserved7: u1 = 0,
                CYCMATCH: u1,
                DATAVMATCH: u1,
                LNK1ENA: u1,
                DATAVSIZE: u2,
                DATAVADDR0: u4,
                DATAVADDR1: u4,
                reserved24: u4 = 0,
                MATCHED: u1,
                padding: u7 = 0,
            }),
        };

        pub const EIC = extern struct {
            pub const EIC_ASYNCH__ASYNCH = enum(u1) {
                /// Edge detection is clock synchronously operated
                SYNC = 0x0,
                /// Edge detection is clock asynchronously operated
                ASYNC = 0x1,
            };

            pub const EIC_CONFIG__SENSE0 = enum(u3) {
                /// No detection
                NONE = 0x0,
                /// Rising edge detection
                RISE = 0x1,
                /// Falling edge detection
                FALL = 0x2,
                /// Both edges detection
                BOTH = 0x3,
                /// High level detection
                HIGH = 0x4,
                /// Low level detection
                LOW = 0x5,
                _,
            };

            pub const EIC_CONFIG__SENSE1 = enum(u3) {
                /// No detection
                NONE = 0x0,
                /// Rising edge detection
                RISE = 0x1,
                /// Falling edge detection
                FALL = 0x2,
                /// Both edges detection
                BOTH = 0x3,
                /// High level detection
                HIGH = 0x4,
                /// Low level detection
                LOW = 0x5,
                _,
            };

            pub const EIC_CONFIG__SENSE2 = enum(u3) {
                /// No detection
                NONE = 0x0,
                /// Rising edge detection
                RISE = 0x1,
                /// Falling edge detection
                FALL = 0x2,
                /// Both edges detection
                BOTH = 0x3,
                /// High level detection
                HIGH = 0x4,
                /// Low level detection
                LOW = 0x5,
                _,
            };

            pub const EIC_CONFIG__SENSE3 = enum(u3) {
                /// No detection
                NONE = 0x0,
                /// Rising edge detection
                RISE = 0x1,
                /// Falling edge detection
                FALL = 0x2,
                /// Both edges detection
                BOTH = 0x3,
                /// High level detection
                HIGH = 0x4,
                /// Low level detection
                LOW = 0x5,
                _,
            };

            pub const EIC_CONFIG__SENSE4 = enum(u3) {
                /// No detection
                NONE = 0x0,
                /// Rising edge detection
                RISE = 0x1,
                /// Falling edge detection
                FALL = 0x2,
                /// Both edges detection
                BOTH = 0x3,
                /// High level detection
                HIGH = 0x4,
                /// Low level detection
                LOW = 0x5,
                _,
            };

            pub const EIC_CONFIG__SENSE5 = enum(u3) {
                /// No detection
                NONE = 0x0,
                /// Rising edge detection
                RISE = 0x1,
                /// Falling edge detection
                FALL = 0x2,
                /// Both edges detection
                BOTH = 0x3,
                /// High level detection
                HIGH = 0x4,
                /// Low level detection
                LOW = 0x5,
                _,
            };

            pub const EIC_CONFIG__SENSE6 = enum(u3) {
                /// No detection
                NONE = 0x0,
                /// Rising edge detection
                RISE = 0x1,
                /// Falling edge detection
                FALL = 0x2,
                /// Both edges detection
                BOTH = 0x3,
                /// High level detection
                HIGH = 0x4,
                /// Low level detection
                LOW = 0x5,
                _,
            };

            pub const EIC_CONFIG__SENSE7 = enum(u3) {
                /// No detection
                NONE = 0x0,
                /// Rising edge detection
                RISE = 0x1,
                /// Falling edge detection
                FALL = 0x2,
                /// Both edges detection
                BOTH = 0x3,
                /// High level detection
                HIGH = 0x4,
                /// Low level detection
                LOW = 0x5,
                _,
            };

            pub const EIC_CTRLA__CKSEL = enum(u1) {
                /// Clocked by GCLK
                CLK_GCLK = 0x0,
                /// Clocked by ULP32K
                CLK_ULP32K = 0x1,
            };

            pub const EIC_DPRESCALER__PRESCALER0 = enum(u3) {
                /// EIC clock divided by 2
                DIV2 = 0x0,
                /// EIC clock divided by 4
                DIV4 = 0x1,
                /// EIC clock divided by 8
                DIV8 = 0x2,
                /// EIC clock divided by 16
                DIV16 = 0x3,
                /// EIC clock divided by 32
                DIV32 = 0x4,
                /// EIC clock divided by 64
                DIV64 = 0x5,
                /// EIC clock divided by 128
                DIV128 = 0x6,
                /// EIC clock divided by 256
                DIV256 = 0x7,
            };

            pub const EIC_DPRESCALER__PRESCALER1 = enum(u3) {
                /// EIC clock divided by 2
                DIV2 = 0x0,
                /// EIC clock divided by 4
                DIV4 = 0x1,
                /// EIC clock divided by 8
                DIV8 = 0x2,
                /// EIC clock divided by 16
                DIV16 = 0x3,
                /// EIC clock divided by 32
                DIV32 = 0x4,
                /// EIC clock divided by 64
                DIV64 = 0x5,
                /// EIC clock divided by 128
                DIV128 = 0x6,
                /// EIC clock divided by 256
                DIV256 = 0x7,
            };

            pub const EIC_DPRESCALER__STATES0 = enum(u1) {
                /// 3 low frequency samples
                LFREQ3 = 0x0,
                /// 7 low frequency samples
                LFREQ7 = 0x1,
            };

            pub const EIC_DPRESCALER__STATES1 = enum(u1) {
                /// 3 low frequency samples
                LFREQ3 = 0x0,
                /// 7 low frequency samples
                LFREQ7 = 0x1,
            };

            pub const EIC_DPRESCALER__TICKON = enum(u1) {
                /// Clocked by GCLK
                CLK_GCLK_EIC = 0x0,
                /// Clocked by Low Frequency Clock
                CLK_LFREQ = 0x1,
            };

            pub const EIC_NMICTRL__NMIASYNCH = enum(u1) {
                /// Edge detection is clock synchronously operated
                SYNC = 0x0,
                /// Edge detection is clock asynchronously operated
                ASYNC = 0x1,
            };

            pub const EIC_NMICTRL__NMISENSE = enum(u3) {
                /// No detection
                NONE = 0x0,
                /// Rising-edge detection
                RISE = 0x1,
                /// Falling-edge detection
                FALL = 0x2,
                /// Both-edges detection
                BOTH = 0x3,
                /// High-level detection
                HIGH = 0x4,
                /// Low-level detection
                LOW = 0x5,
                _,
            };

            /// Control A
            /// offset: 0x00
            CTRLA: mmio.Mmio(packed struct(u8) {
                /// Software Reset
                SWRST: u1,
                /// Enable
                ENABLE: u1,
                reserved4: u2 = 0,
                /// Clock Selection
                CKSEL: EIC_CTRLA__CKSEL,
                padding: u3 = 0,
            }),
            /// Non-Maskable Interrupt Control
            /// offset: 0x01
            NMICTRL: mmio.Mmio(packed struct(u8) {
                /// Non-Maskable Interrupt Sense Configuration
                NMISENSE: EIC_NMICTRL__NMISENSE,
                /// Non-Maskable Interrupt Filter Enable
                NMIFILTEN: u1,
                /// Asynchronous Edge Detection Mode
                NMIASYNCH: EIC_NMICTRL__NMIASYNCH,
                padding: u3 = 0,
            }),
            /// Non-Maskable Interrupt Flag Status and Clear
            /// offset: 0x02
            NMIFLAG: mmio.Mmio(packed struct(u16) {
                /// Non-Maskable Interrupt
                NMI: u1,
                padding: u15 = 0,
            }),
            /// Synchronization Busy
            /// offset: 0x04
            SYNCBUSY: mmio.Mmio(packed struct(u32) {
                /// Software Reset Synchronization Busy Status
                SWRST: u1,
                /// Enable Synchronization Busy Status
                ENABLE: u1,
                padding: u30 = 0,
            }),
            /// Event Control
            /// offset: 0x08
            EVCTRL: mmio.Mmio(packed struct(u32) {
                /// External Interrupt Event Output Enable
                EXTINTEO: u16,
                padding: u16 = 0,
            }),
            /// Interrupt Enable Clear
            /// offset: 0x0c
            INTENCLR: mmio.Mmio(packed struct(u32) {
                /// External Interrupt Enable
                EXTINT: u16,
                padding: u16 = 0,
            }),
            /// Interrupt Enable Set
            /// offset: 0x10
            INTENSET: mmio.Mmio(packed struct(u32) {
                /// External Interrupt Enable
                EXTINT: u16,
                padding: u16 = 0,
            }),
            /// Interrupt Flag Status and Clear
            /// offset: 0x14
            INTFLAG: mmio.Mmio(packed struct(u32) {
                /// External Interrupt
                EXTINT: u16,
                padding: u16 = 0,
            }),
            /// External Interrupt Asynchronous Mode
            /// offset: 0x18
            ASYNCH: mmio.Mmio(packed struct(u32) {
                /// Asynchronous Edge Detection Mode
                ASYNCH: EIC_ASYNCH__ASYNCH,
                padding: u16 = 0,
            }),
            /// External Interrupt Sense Configuration
            /// offset: 0x1c
            CONFIG: [2]mmio.Mmio(packed struct(u32) {
                /// Input Sense Configuration 0
                SENSE0: EIC_CONFIG__SENSE0,
                /// Filter Enable 0
                FILTEN0: u1,
                /// Input Sense Configuration 1
                SENSE1: EIC_CONFIG__SENSE1,
                /// Filter Enable 1
                FILTEN1: u1,
                /// Input Sense Configuration 2
                SENSE2: EIC_CONFIG__SENSE2,
                /// Filter Enable 2
                FILTEN2: u1,
                /// Input Sense Configuration 3
                SENSE3: EIC_CONFIG__SENSE3,
                /// Filter Enable 3
                FILTEN3: u1,
                /// Input Sense Configuration 4
                SENSE4: EIC_CONFIG__SENSE4,
                /// Filter Enable 4
                FILTEN4: u1,
                /// Input Sense Configuration 5
                SENSE5: EIC_CONFIG__SENSE5,
                /// Filter Enable 5
                FILTEN5: u1,
                /// Input Sense Configuration 6
                SENSE6: EIC_CONFIG__SENSE6,
                /// Filter Enable 6
                FILTEN6: u1,
                /// Input Sense Configuration 7
                SENSE7: EIC_CONFIG__SENSE7,
                /// Filter Enable 7
                FILTEN7: u1,
            }),
            /// offset: 0x24
            reserved48: [12]u8,
            /// Debouncer Enable
            /// offset: 0x30
            DEBOUNCEN: mmio.Mmio(packed struct(u32) {
                /// Debouncer Enable
                DEBOUNCEN: u16,
                padding: u16 = 0,
            }),
            /// Debouncer Prescaler
            /// offset: 0x34
            DPRESCALER: mmio.Mmio(packed struct(u32) {
                /// Debouncer Prescaler
                PRESCALER0: EIC_DPRESCALER__PRESCALER0,
                /// Debouncer number of states
                STATES0: EIC_DPRESCALER__STATES0,
                /// Debouncer Prescaler
                PRESCALER1: EIC_DPRESCALER__PRESCALER1,
                /// Debouncer number of states
                STATES1: EIC_DPRESCALER__STATES1,
                reserved16: u8 = 0,
                /// Pin Sampler frequency selection
                TICKON: EIC_DPRESCALER__TICKON,
                padding: u15 = 0,
            }),
            /// Pin State
            /// offset: 0x38
            PINSTATE: mmio.Mmio(packed struct(u32) {
                /// Pin State
                PINSTATE: u16,
                padding: u16 = 0,
            }),
        };

        pub const ETM = extern struct {
            /// ETM Main Control Register
            /// offset: 0x00
            CR: mmio.Mmio(packed struct(u32) {
                /// ETM Power Down
                ETMPD: u1,
                reserved4: u3 = 0,
                /// Port Size bits 2:0
                PORTSIZE: u3,
                /// Stall Processor
                STALL: u1,
                /// Branch Output
                BROUT: u1,
                /// Debug Request Control
                DBGRQ: u1,
                /// ETM Programming
                PROG: u1,
                /// ETM Port Select
                PORTSEL: u1,
                reserved13: u1 = 0,
                /// Port Mode bit 2
                PORTMODE2: u1,
                reserved16: u2 = 0,
                /// Port Mode bits 1:0
                PORTMODE: u2,
                reserved21: u3 = 0,
                /// Port Size bit 3
                PORTSIZE3: u1,
                reserved28: u6 = 0,
                /// TimeStamp Enable
                TSEN: u1,
                padding: u3 = 0,
            }),
            /// ETM Configuration Code Register
            /// offset: 0x04
            CCR: u32,
            /// ETM Trigger Event Register
            /// offset: 0x08
            TRIGGER: u32,
            /// offset: 0x0c
            reserved16: [4]u8,
            /// ETM Status Register
            /// offset: 0x10
            SR: u32,
            /// ETM System Configuration Register
            /// offset: 0x14
            SCR: u32,
            /// offset: 0x18
            reserved32: [8]u8,
            /// ETM TraceEnable Event Register
            /// offset: 0x20
            TEEVR: u32,
            /// ETM TraceEnable Control 1 Register
            /// offset: 0x24
            TECR1: u32,
            /// ETM FIFO Full Level Register
            /// offset: 0x28
            FFLR: u32,
            /// offset: 0x2c
            reserved320: [276]u8,
            /// ETM Free-running Counter Reload Value
            /// offset: 0x140
            CNTRLDVR1: u32,
            /// offset: 0x144
            reserved480: [156]u8,
            /// ETM Synchronization Frequency Register
            /// offset: 0x1e0
            SYNCFR: u32,
            /// ETM ID Register
            /// offset: 0x1e4
            IDR: u32,
            /// ETM Configuration Code Extension Register
            /// offset: 0x1e8
            CCER: u32,
            /// offset: 0x1ec
            reserved496: [4]u8,
            /// ETM TraceEnable Start/Stop EmbeddedICE Control Register
            /// offset: 0x1f0
            TESSEICR: u32,
            /// offset: 0x1f4
            reserved504: [4]u8,
            /// ETM TimeStamp Event Register
            /// offset: 0x1f8
            TSEVT: u32,
            /// offset: 0x1fc
            reserved512: [4]u8,
            /// ETM CoreSight Trace ID Register
            /// offset: 0x200
            TRACEIDR: u32,
            /// offset: 0x204
            reserved520: [4]u8,
            /// ETM ID Register 2
            /// offset: 0x208
            IDR2: u32,
            /// offset: 0x20c
            reserved788: [264]u8,
            /// ETM Device Power-Down Status Register
            /// offset: 0x314
            PDSR: u32,
            /// offset: 0x318
            reserved3808: [3016]u8,
            /// ETM Integration Test Miscellaneous Inputs
            /// offset: 0xee0
            ITMISCIN: u32,
            /// offset: 0xee4
            reserved3816: [4]u8,
            /// ETM Integration Test Trigger Out
            /// offset: 0xee8
            ITTRIGOUT: u32,
            /// offset: 0xeec
            reserved3824: [4]u8,
            /// ETM Integration Test ATB Control 2
            /// offset: 0xef0
            ITATBCTR2: u32,
            /// offset: 0xef4
            reserved3832: [4]u8,
            /// ETM Integration Test ATB Control 0
            /// offset: 0xef8
            ITATBCTR0: u32,
            /// offset: 0xefc
            reserved3840: [4]u8,
            /// ETM Integration Mode Control Register
            /// offset: 0xf00
            ITCTRL: mmio.Mmio(packed struct(u32) {
                INTEGRATION: u1,
                padding: u31 = 0,
            }),
            /// offset: 0xf04
            reserved4000: [156]u8,
            /// ETM Claim Tag Set Register
            /// offset: 0xfa0
            CLAIMSET: u32,
            /// ETM Claim Tag Clear Register
            /// offset: 0xfa4
            CLAIMCLR: u32,
            /// offset: 0xfa8
            reserved4016: [8]u8,
            /// ETM Lock Access Register
            /// offset: 0xfb0
            LAR: u32,
            /// ETM Lock Status Register
            /// offset: 0xfb4
            LSR: mmio.Mmio(packed struct(u32) {
                Present: u1,
                Access: u1,
                ByteAcc: u1,
                padding: u29 = 0,
            }),
            /// ETM Authentication Status Register
            /// offset: 0xfb8
            AUTHSTATUS: u32,
            /// offset: 0xfbc
            reserved4044: [16]u8,
            /// ETM CoreSight Device Type Register
            /// offset: 0xfcc
            DEVTYPE: u32,
            /// ETM Peripheral Identification Register #4
            /// offset: 0xfd0
            PIDR4: u32,
            /// ETM Peripheral Identification Register #5
            /// offset: 0xfd4
            PIDR5: u32,
            /// ETM Peripheral Identification Register #6
            /// offset: 0xfd8
            PIDR6: u32,
            /// ETM Peripheral Identification Register #7
            /// offset: 0xfdc
            PIDR7: u32,
            /// ETM Peripheral Identification Register #0
            /// offset: 0xfe0
            PIDR0: u32,
            /// ETM Peripheral Identification Register #1
            /// offset: 0xfe4
            PIDR1: u32,
            /// ETM Peripheral Identification Register #2
            /// offset: 0xfe8
            PIDR2: u32,
            /// ETM Peripheral Identification Register #3
            /// offset: 0xfec
            PIDR3: u32,
            /// ETM Component Identification Register #0
            /// offset: 0xff0
            CIDR0: u32,
            /// ETM Component Identification Register #1
            /// offset: 0xff4
            CIDR1: u32,
            /// ETM Component Identification Register #2
            /// offset: 0xff8
            CIDR2: u32,
            /// ETM Component Identification Register #3
            /// offset: 0xffc
            CIDR3: u32,
        };

        pub const EVSYS = struct {
            pub const EVSYS_CHANNEL__EDGSEL = enum(u2) {
                /// No event output when using the resynchronized or synchronous path
                NO_EVT_OUTPUT = 0x0,
                /// Event detection only on the rising edge of the signal from the event generator when using the resynchronized or synchronous path
                RISING_EDGE = 0x1,
                /// Event detection only on the falling edge of the signal from the event generator when using the resynchronized or synchronous path
                FALLING_EDGE = 0x2,
                /// Event detection on rising and falling edges of the signal from the event generator when using the resynchronized or synchronous path
                BOTH_EDGES = 0x3,
            };

            pub const EVSYS_CHANNEL__PATH = enum(u2) {
                /// Synchronous path
                SYNCHRONOUS = 0x0,
                /// Resynchronized path
                RESYNCHRONIZED = 0x1,
                /// Asynchronous path
                ASYNCHRONOUS = 0x2,
                _,
            };

            pub const CHANNEL = extern struct {
                /// Channel n Control
                /// offset: 0x00
                CHANNEL: mmio.Mmio(packed struct(u32) {
                    /// Event Generator Selection
                    EVGEN: u7,
                    reserved8: u1 = 0,
                    /// Path Selection
                    PATH: EVSYS_CHANNEL__PATH,
                    /// Edge Detection Selection
                    EDGSEL: EVSYS_CHANNEL__EDGSEL,
                    reserved14: u2 = 0,
                    /// Run in standby
                    RUNSTDBY: u1,
                    /// Generic Clock On Demand
                    ONDEMAND: u1,
                    padding: u16 = 0,
                }),
                /// Channel n Interrupt Enable Clear
                /// offset: 0x04
                CHINTENCLR: mmio.Mmio(packed struct(u8) {
                    /// Channel Overrun Interrupt Disable
                    OVR: u1,
                    /// Channel Event Detected Interrupt Disable
                    EVD: u1,
                    padding: u6 = 0,
                }),
                /// Channel n Interrupt Enable Set
                /// offset: 0x05
                CHINTENSET: mmio.Mmio(packed struct(u8) {
                    /// Channel Overrun Interrupt Enable
                    OVR: u1,
                    /// Channel Event Detected Interrupt Enable
                    EVD: u1,
                    padding: u6 = 0,
                }),
                /// Channel n Interrupt Flag Status and Clear
                /// offset: 0x06
                CHINTFLAG: mmio.Mmio(packed struct(u8) {
                    /// Channel Overrun
                    OVR: u1,
                    /// Channel Event Detected
                    EVD: u1,
                    padding: u6 = 0,
                }),
                /// Channel n Status
                /// offset: 0x07
                CHSTATUS: mmio.Mmio(packed struct(u8) {
                    /// Ready User
                    RDYUSR: u1,
                    /// Busy Channel
                    BUSYCH: u1,
                    padding: u6 = 0,
                }),
            };

            /// Event System Interface
            pub const EVSYS = extern struct {
                /// Control
                /// offset: 0x00
                CTRLA: mmio.Mmio(packed struct(u8) {
                    /// Software Reset
                    SWRST: u1,
                    padding: u7 = 0,
                }),
                /// offset: 0x01
                reserved4: [3]u8,
                /// Software Event
                /// offset: 0x04
                SWEVT: mmio.Mmio(packed struct(u32) {
                    /// Channel 0 Software Selection
                    CHANNEL0: u1,
                    /// Channel 1 Software Selection
                    CHANNEL1: u1,
                    /// Channel 2 Software Selection
                    CHANNEL2: u1,
                    /// Channel 3 Software Selection
                    CHANNEL3: u1,
                    /// Channel 4 Software Selection
                    CHANNEL4: u1,
                    /// Channel 5 Software Selection
                    CHANNEL5: u1,
                    /// Channel 6 Software Selection
                    CHANNEL6: u1,
                    /// Channel 7 Software Selection
                    CHANNEL7: u1,
                    /// Channel 8 Software Selection
                    CHANNEL8: u1,
                    /// Channel 9 Software Selection
                    CHANNEL9: u1,
                    /// Channel 10 Software Selection
                    CHANNEL10: u1,
                    /// Channel 11 Software Selection
                    CHANNEL11: u1,
                    /// Channel 12 Software Selection
                    CHANNEL12: u1,
                    /// Channel 13 Software Selection
                    CHANNEL13: u1,
                    /// Channel 14 Software Selection
                    CHANNEL14: u1,
                    /// Channel 15 Software Selection
                    CHANNEL15: u1,
                    /// Channel 16 Software Selection
                    CHANNEL16: u1,
                    /// Channel 17 Software Selection
                    CHANNEL17: u1,
                    /// Channel 18 Software Selection
                    CHANNEL18: u1,
                    /// Channel 19 Software Selection
                    CHANNEL19: u1,
                    /// Channel 20 Software Selection
                    CHANNEL20: u1,
                    /// Channel 21 Software Selection
                    CHANNEL21: u1,
                    /// Channel 22 Software Selection
                    CHANNEL22: u1,
                    /// Channel 23 Software Selection
                    CHANNEL23: u1,
                    /// Channel 24 Software Selection
                    CHANNEL24: u1,
                    /// Channel 25 Software Selection
                    CHANNEL25: u1,
                    /// Channel 26 Software Selection
                    CHANNEL26: u1,
                    /// Channel 27 Software Selection
                    CHANNEL27: u1,
                    /// Channel 28 Software Selection
                    CHANNEL28: u1,
                    /// Channel 29 Software Selection
                    CHANNEL29: u1,
                    /// Channel 30 Software Selection
                    CHANNEL30: u1,
                    /// Channel 31 Software Selection
                    CHANNEL31: u1,
                }),
                /// Priority Control
                /// offset: 0x08
                PRICTRL: mmio.Mmio(packed struct(u8) {
                    /// Channel Priority Number
                    PRI: u4,
                    reserved7: u3 = 0,
                    /// Round-Robin Scheduling Enable
                    RREN: u1,
                }),
                /// offset: 0x09
                reserved16: [7]u8,
                /// Channel Pending Interrupt
                /// offset: 0x10
                INTPEND: mmio.Mmio(packed struct(u16) {
                    /// Channel ID
                    ID: u4,
                    reserved8: u4 = 0,
                    /// Channel Overrun
                    OVR: u1,
                    /// Channel Event Detected
                    EVD: u1,
                    reserved14: u4 = 0,
                    /// Ready
                    READY: u1,
                    /// Busy
                    BUSY: u1,
                }),
                /// offset: 0x12
                reserved20: [2]u8,
                /// Interrupt Status
                /// offset: 0x14
                INTSTATUS: mmio.Mmio(packed struct(u32) {
                    /// Channel 0 Pending Interrupt
                    CHINT0: u1,
                    /// Channel 1 Pending Interrupt
                    CHINT1: u1,
                    /// Channel 2 Pending Interrupt
                    CHINT2: u1,
                    /// Channel 3 Pending Interrupt
                    CHINT3: u1,
                    /// Channel 4 Pending Interrupt
                    CHINT4: u1,
                    /// Channel 5 Pending Interrupt
                    CHINT5: u1,
                    /// Channel 6 Pending Interrupt
                    CHINT6: u1,
                    /// Channel 7 Pending Interrupt
                    CHINT7: u1,
                    /// Channel 8 Pending Interrupt
                    CHINT8: u1,
                    /// Channel 9 Pending Interrupt
                    CHINT9: u1,
                    /// Channel 10 Pending Interrupt
                    CHINT10: u1,
                    /// Channel 11 Pending Interrupt
                    CHINT11: u1,
                    padding: u20 = 0,
                }),
                /// Busy Channels
                /// offset: 0x18
                BUSYCH: mmio.Mmio(packed struct(u32) {
                    /// Busy Channel 0
                    BUSYCH0: u1,
                    /// Busy Channel 1
                    BUSYCH1: u1,
                    /// Busy Channel 2
                    BUSYCH2: u1,
                    /// Busy Channel 3
                    BUSYCH3: u1,
                    /// Busy Channel 4
                    BUSYCH4: u1,
                    /// Busy Channel 5
                    BUSYCH5: u1,
                    /// Busy Channel 6
                    BUSYCH6: u1,
                    /// Busy Channel 7
                    BUSYCH7: u1,
                    /// Busy Channel 8
                    BUSYCH8: u1,
                    /// Busy Channel 9
                    BUSYCH9: u1,
                    /// Busy Channel 10
                    BUSYCH10: u1,
                    /// Busy Channel 11
                    BUSYCH11: u1,
                    padding: u20 = 0,
                }),
                /// Ready Users
                /// offset: 0x1c
                READYUSR: mmio.Mmio(packed struct(u32) {
                    /// Ready User for Channel 0
                    READYUSR0: u1,
                    /// Ready User for Channel 1
                    READYUSR1: u1,
                    /// Ready User for Channel 2
                    READYUSR2: u1,
                    /// Ready User for Channel 3
                    READYUSR3: u1,
                    /// Ready User for Channel 4
                    READYUSR4: u1,
                    /// Ready User for Channel 5
                    READYUSR5: u1,
                    /// Ready User for Channel 6
                    READYUSR6: u1,
                    /// Ready User for Channel 7
                    READYUSR7: u1,
                    /// Ready User for Channel 8
                    READYUSR8: u1,
                    /// Ready User for Channel 9
                    READYUSR9: u1,
                    /// Ready User for Channel 10
                    READYUSR10: u1,
                    /// Ready User for Channel 11
                    READYUSR11: u1,
                    padding: u20 = 0,
                }),
                /// offset: 0x20
                CHANNEL: [32]u64,
                /// User Multiplexer n
                /// offset: 0x120
                USER: [67]mmio.Mmio(packed struct(u32) {
                    /// Channel Event Selection
                    CHANNEL: u6,
                    padding: u26 = 0,
                }),
            };
        };

        pub const FPU = extern struct {
            pub const FPU_FPDSCR__RMODE = enum(u2) {
                /// Round to Nearest
                RN = 0x0,
                /// Round towards Positive Infinity
                RP = 0x1,
                /// Round towards Negative Infinity
                RM = 0x2,
                /// Round towards Zero
                RZ = 0x3,
            };

            /// offset: 0x00
            reserved4: [4]u8,
            /// Floating-Point Context Control Register
            /// offset: 0x04
            FPCCR: mmio.Mmio(packed struct(u32) {
                LSPACT: u1,
                USER: u1,
                reserved3: u1 = 0,
                THREAD: u1,
                HFRDY: u1,
                MMRDY: u1,
                BFRDY: u1,
                reserved8: u1 = 0,
                MONRDY: u1,
                reserved30: u21 = 0,
                LSPEN: u1,
                ASPEN: u1,
            }),
            /// Floating-Point Context Address Register
            /// offset: 0x08
            FPCAR: mmio.Mmio(packed struct(u32) {
                reserved3: u3 = 0,
                /// Address for FP registers in exception stack frame
                ADDRESS: u29,
            }),
            /// Floating-Point Default Status Control Register
            /// offset: 0x0c
            FPDSCR: mmio.Mmio(packed struct(u32) {
                reserved22: u22 = 0,
                /// Default value for FPSCR.RMODE
                RMODE: FPU_FPDSCR__RMODE,
                /// Default value for FPSCR.FZ
                FZ: u1,
                /// Default value for FPSCR.DN
                DN: u1,
                /// Default value for FPSCR.AHP
                AHP: u1,
                padding: u5 = 0,
            }),
            /// Media and FP Feature Register 0
            /// offset: 0x10
            MVFR0: mmio.Mmio(packed struct(u32) {
                A_SIMD_registers: u4,
                Single_precision: u4,
                Double_precision: u4,
                FP_excep_trapping: u4,
                Divide: u4,
                Square_root: u4,
                Short_vectors: u4,
                FP_rounding_modes: u4,
            }),
            /// Media and FP Feature Register 1
            /// offset: 0x14
            MVFR1: mmio.Mmio(packed struct(u32) {
                FtZ_mode: u4,
                D_NaN_mode: u4,
                reserved24: u16 = 0,
                FP_HPFP: u4,
                FP_fused_MAC: u4,
            }),
        };

        pub const FREQM = extern struct {
            /// Control A Register
            /// offset: 0x00
            CTRLA: mmio.Mmio(packed struct(u8) {
                /// Software Reset
                SWRST: u1,
                /// Enable
                ENABLE: u1,
                padding: u6 = 0,
            }),
            /// Control B Register
            /// offset: 0x01
            CTRLB: mmio.Mmio(packed struct(u8) {
                /// Start Measurement
                START: u1,
                padding: u7 = 0,
            }),
            /// Config A register
            /// offset: 0x02
            CFGA: mmio.Mmio(packed struct(u16) {
                /// Number of Reference Clock Cycles
                REFNUM: u8,
                padding: u8 = 0,
            }),
            /// offset: 0x04
            reserved8: [4]u8,
            /// Interrupt Enable Clear Register
            /// offset: 0x08
            INTENCLR: mmio.Mmio(packed struct(u8) {
                /// Measurement Done Interrupt Enable
                DONE: u1,
                padding: u7 = 0,
            }),
            /// Interrupt Enable Set Register
            /// offset: 0x09
            INTENSET: mmio.Mmio(packed struct(u8) {
                /// Measurement Done Interrupt Enable
                DONE: u1,
                padding: u7 = 0,
            }),
            /// Interrupt Flag Register
            /// offset: 0x0a
            INTFLAG: mmio.Mmio(packed struct(u8) {
                /// Measurement Done
                DONE: u1,
                padding: u7 = 0,
            }),
            /// Status Register
            /// offset: 0x0b
            STATUS: mmio.Mmio(packed struct(u8) {
                /// FREQM Status
                BUSY: u1,
                /// Sticky Count Value Overflow
                OVF: u1,
                padding: u6 = 0,
            }),
            /// Synchronization Busy Register
            /// offset: 0x0c
            SYNCBUSY: mmio.Mmio(packed struct(u32) {
                /// Software Reset
                SWRST: u1,
                /// Enable
                ENABLE: u1,
                padding: u30 = 0,
            }),
            /// Count Value Register
            /// offset: 0x10
            VALUE: mmio.Mmio(packed struct(u32) {
                /// Measurement Value
                VALUE: u24,
                padding: u8 = 0,
            }),
        };

        pub const FUSES = struct {
            pub const NVMCTRL_STATUS__BOOTPROT = enum(u4) {
                /// 120 kbytes
                @"120" = 0x0,
                /// 112 kbytes
                @"112" = 0x1,
                /// 104 kbytes
                @"104" = 0x2,
                /// 96 kbytes
                @"96" = 0x3,
                /// 88 kbytes
                @"88" = 0x4,
                /// 80 kbytes
                @"80" = 0x5,
                /// 72 kbytes
                @"72" = 0x6,
                /// 64 kbytes
                @"64" = 0x7,
                /// 56 kbytes
                @"56" = 0x8,
                /// 48 kbytes
                @"48" = 0x9,
                /// 40 kbytes
                @"40" = 0xa,
                /// 32 kbytes
                @"32" = 0xb,
                /// 24 kbytes
                @"24" = 0xc,
                /// 16 kbytes
                @"16" = 0xd,
                /// 8 kbytes
                @"8" = 0xe,
                /// 0 kbytes
                @"0" = 0xf,
            };

            pub const SUPC_BOD33__ACTION = enum(u2) {
                /// No action
                NONE = 0x0,
                /// The BOD33 generates a reset
                RESET = 0x1,
                /// The BOD33 generates an interrupt
                INT = 0x2,
                /// The BOD33 puts the device in backup sleep mode
                BKUP = 0x3,
            };

            pub const WDT_CONFIG__PER = enum(u4) {
                /// 8 clock cycles
                CYC8 = 0x0,
                /// 16 clock cycles
                CYC16 = 0x1,
                /// 32 clock cycles
                CYC32 = 0x2,
                /// 64 clock cycles
                CYC64 = 0x3,
                /// 128 clock cycles
                CYC128 = 0x4,
                /// 256 clock cycles
                CYC256 = 0x5,
                /// 512 clock cycles
                CYC512 = 0x6,
                /// 1024 clock cycles
                CYC1024 = 0x7,
                /// 2048 clock cycles
                CYC2048 = 0x8,
                /// 4096 clock cycles
                CYC4096 = 0x9,
                /// 8192 clock cycles
                CYC8192 = 0xa,
                /// 16384 clock cycles
                CYC16384 = 0xb,
                _,
            };

            pub const WDT_CONFIG__WINDOW = enum(u4) {
                /// 8 clock cycles
                CYC8 = 0x0,
                /// 16 clock cycles
                CYC16 = 0x1,
                /// 32 clock cycles
                CYC32 = 0x2,
                /// 64 clock cycles
                CYC64 = 0x3,
                /// 128 clock cycles
                CYC128 = 0x4,
                /// 256 clock cycles
                CYC256 = 0x5,
                /// 512 clock cycles
                CYC512 = 0x6,
                /// 1024 clock cycles
                CYC1024 = 0x7,
                /// 2048 clock cycles
                CYC2048 = 0x8,
                /// 4096 clock cycles
                CYC4096 = 0x9,
                /// 8192 clock cycles
                CYC8192 = 0xa,
                /// 16384 clock cycles
                CYC16384 = 0xb,
                _,
            };

            pub const WDT_EWCTRL__EWOFFSET = enum(u4) {
                /// 8 clock cycles
                CYC8 = 0x0,
                /// 16 clock cycles
                CYC16 = 0x1,
                /// 32 clock cycles
                CYC32 = 0x2,
                /// 64 clock cycles
                CYC64 = 0x3,
                /// 128 clock cycles
                CYC128 = 0x4,
                /// 256 clock cycles
                CYC256 = 0x5,
                /// 512 clock cycles
                CYC512 = 0x6,
                /// 1024 clock cycles
                CYC1024 = 0x7,
                /// 2048 clock cycles
                CYC2048 = 0x8,
                /// 4096 clock cycles
                CYC4096 = 0x9,
                /// 8192 clock cycles
                CYC8192 = 0xa,
                /// 16384 clock cycles
                CYC16384 = 0xb,
                _,
            };

            pub const SW0_FUSES = extern struct {
                /// SW0 Page Word 0
                /// offset: 0x00
                SW0_WORD_0: mmio.Mmio(packed struct(u32) {
                    /// PAIR0 Bias Calibration
                    AC_BIAS0: u2,
                    /// ADC Comparator Scaling
                    ADC0_BIASCOMP: u3,
                    /// ADC Bias Reference Buffer Scaling
                    ADC0_BIASREFBUF: u3,
                    /// ADC Bias R2R ampli scaling
                    ADC0_BIASR2R: u3,
                    reserved16: u5 = 0,
                    /// ADC Comparator Scaling
                    ADC1_BIASCOMP: u3,
                    /// ADC Bias Reference Buffer Scaling
                    ADC1_BIASREFBUF: u3,
                    /// ADC Bias R2R ampli scaling
                    ADC1_BIASR2R: u3,
                    padding: u7 = 0,
                }),
                /// SW0 Page Word 1
                /// offset: 0x04
                SW0_WORD_1: mmio.Mmio(packed struct(u32) {
                    /// USB pad Transn calibration
                    USB_TRANSN: u5,
                    /// USB pad Transp calibration
                    USB_TRANSP: u5,
                    /// USB pad Trim calibration
                    USB_TRIM: u3,
                    padding: u19 = 0,
                }),
            };

            pub const TEMP_LOG_FUSES = extern struct {
                /// TEMP_LOG Page Word 0
                /// offset: 0x00
                TEMP_LOG_WORD_0: mmio.Mmio(packed struct(u32) {
                    /// Integer part of room temperature in oC
                    ROOM_TEMP_VAL_INT: u8,
                    /// Decimal part of room temperature
                    ROOM_TEMP_VAL_DEC: u4,
                    /// Integer part of hot temperature in oC
                    HOT_TEMP_VAL_INT: u8,
                    /// Decimal part of hot temperature
                    HOT_TEMP_VAL_DEC: u4,
                    /// 2's complement of the internal 1V reference drift at room temperature (versus a 1.0 centered value)
                    ROOM_INT1V_VAL: u8,
                }),
                /// TEMP_LOG Page Word 1
                /// offset: 0x04
                TEMP_LOG_WORD_1: mmio.Mmio(packed struct(u32) {
                    /// 2's complement of the internal 1V reference drift at hot temperature (versus a 1.0 centered value)
                    HOT_INT1V_VAL: u8,
                    /// 12-bit ADC conversion at room temperature PTAT
                    ROOM_ADC_VAL_PTAT: u12,
                    /// 12-bit ADC conversion at hot temperature PTAT
                    HOT_ADC_VAL_PTAT: u12,
                }),
                /// TEMP_LOG Page Word 2
                /// offset: 0x08
                TEMP_LOG_WORD_2: mmio.Mmio(packed struct(u32) {
                    /// 12-bit ADC conversion at room temperature CTAT
                    ROOM_ADC_VAL_CTAT: u12,
                    /// 12-bit ADC conversion at hot temperature CTAT
                    HOT_ADC_VAL_CTAT: u12,
                    padding: u8 = 0,
                }),
            };

            pub const USER_FUSES = extern struct {
                /// USER Page Word 0
                /// offset: 0x00
                USER_WORD_0: mmio.Mmio(packed struct(u32) {
                    /// BOD33 Disable
                    BOD33_DIS: u1,
                    /// BOD33 User Level
                    BOD33USERLEVEL: u8,
                    /// BOD33 Action
                    BOD33_ACTION: SUPC_BOD33__ACTION,
                    /// BOD33 Hysteresis
                    BOD33_HYST: u4,
                    reserved26: u11 = 0,
                    /// Bootloader Size
                    NVMCTRL_BOOTPROT: NVMCTRL_STATUS__BOOTPROT,
                    padding: u2 = 0,
                }),
                /// USER Page Word 1
                /// offset: 0x04
                USER_WORD_1: mmio.Mmio(packed struct(u32) {
                    /// Number Of Physical NVM Blocks Composing a SmartEEPROM Sector
                    NVMCTRL_SEESBLK: u4,
                    /// Size Of SmartEEPROM Page
                    NVMCTRL_SEEPSZ: u3,
                    /// RAM ECC Disable fuse
                    RAMECC_ECCDIS: u1,
                    reserved16: u8 = 0,
                    /// WDT Enable
                    WDT_ENABLE: u1,
                    /// WDT Always On
                    WDT_ALWAYSON: u1,
                    /// WDT Period
                    WDT_PER: WDT_CONFIG__PER,
                    /// WDT Window
                    WDT_WINDOW: WDT_CONFIG__WINDOW,
                    /// WDT Early Warning Offset
                    WDT_EWOFFSET: WDT_EWCTRL__EWOFFSET,
                    /// WDT Window Mode Enable
                    WDT_WEN: u1,
                    padding: u1 = 0,
                }),
                /// USER Page Word 2
                /// offset: 0x08
                USER_WORD_2: mmio.Mmio(packed struct(u32) {
                    /// NVM Region Locks
                    NVMCTRL_REGION_LOCKS: u32,
                }),
            };
        };

        pub const GCLK = extern struct {
            pub const GCLK_GENCTRL__DIVSEL = enum(u1) {
                /// Divide input directly by divider factor
                DIV1 = 0x0,
                /// Divide input by 2^(divider factor+ 1)
                DIV2 = 0x1,
            };

            pub const GCLK_GENCTRL__SRC = enum(u4) {
                /// XOSC0 oscillator output
                XOSC0 = 0x0,
                /// XOSC1 oscillator output
                XOSC1 = 0x1,
                /// Generator input pad
                GCLKIN = 0x2,
                /// Generic clock generator 1 output
                GCLKGEN1 = 0x3,
                /// OSCULP32K oscillator output
                OSCULP32K = 0x4,
                /// XOSC32K oscillator output
                XOSC32K = 0x5,
                /// DFLL output
                DFLL = 0x6,
                /// DPLL0 output
                DPLL0 = 0x7,
                /// DPLL1 output
                DPLL1 = 0x8,
                _,
            };

            pub const GCLK_PCHCTRL__GEN = enum(u4) {
                /// Generic clock generator 0
                GCLK0 = 0x0,
                /// Generic clock generator 1
                GCLK1 = 0x1,
                /// Generic clock generator 2
                GCLK2 = 0x2,
                /// Generic clock generator 3
                GCLK3 = 0x3,
                /// Generic clock generator 4
                GCLK4 = 0x4,
                /// Generic clock generator 5
                GCLK5 = 0x5,
                /// Generic clock generator 6
                GCLK6 = 0x6,
                /// Generic clock generator 7
                GCLK7 = 0x7,
                /// Generic clock generator 8
                GCLK8 = 0x8,
                /// Generic clock generator 9
                GCLK9 = 0x9,
                /// Generic clock generator 10
                GCLK10 = 0xa,
                /// Generic clock generator 11
                GCLK11 = 0xb,
                _,
            };

            pub const GCLK_SYNCBUSY__GENCTRL = enum(u12) {
                /// Generic clock generator 0
                GCLK0 = 0x1,
                /// Generic clock generator 1
                GCLK1 = 0x2,
                /// Generic clock generator 2
                GCLK2 = 0x4,
                /// Generic clock generator 3
                GCLK3 = 0x8,
                /// Generic clock generator 4
                GCLK4 = 0x10,
                /// Generic clock generator 5
                GCLK5 = 0x20,
                /// Generic clock generator 6
                GCLK6 = 0x40,
                /// Generic clock generator 7
                GCLK7 = 0x80,
                /// Generic clock generator 8
                GCLK8 = 0x100,
                /// Generic clock generator 9
                GCLK9 = 0x200,
                /// Generic clock generator 10
                GCLK10 = 0x400,
                /// Generic clock generator 11
                GCLK11 = 0x800,
                _,
            };

            /// Control
            /// offset: 0x00
            CTRLA: mmio.Mmio(packed struct(u8) {
                /// Software Reset
                SWRST: u1,
                padding: u7 = 0,
            }),
            /// offset: 0x01
            reserved4: [3]u8,
            /// Synchronization Busy
            /// offset: 0x04
            SYNCBUSY: mmio.Mmio(packed struct(u32) {
                /// Software Reset Synchroniation Busy bit
                SWRST: u1,
                reserved2: u1 = 0,
                /// Generic Clock Generator Control n Synchronization Busy bits
                GENCTRL: GCLK_SYNCBUSY__GENCTRL,
                padding: u18 = 0,
            }),
            /// offset: 0x08
            reserved32: [24]u8,
            /// Generic Clock Generator Control
            /// offset: 0x20
            GENCTRL: [12]mmio.Mmio(packed struct(u32) {
                /// Source Select
                SRC: GCLK_GENCTRL__SRC,
                reserved8: u4 = 0,
                /// Generic Clock Generator Enable
                GENEN: u1,
                /// Improve Duty Cycle
                IDC: u1,
                /// Output Off Value
                OOV: u1,
                /// Output Enable
                OE: u1,
                /// Divide Selection
                DIVSEL: GCLK_GENCTRL__DIVSEL,
                /// Run in Standby
                RUNSTDBY: u1,
                reserved16: u2 = 0,
                /// Division Factor
                DIV: u16,
            }),
            /// offset: 0x50
            reserved128: [48]u8,
            /// Peripheral Clock Control
            /// offset: 0x80
            PCHCTRL: [48]mmio.Mmio(packed struct(u32) {
                /// Generic Clock Generator
                GEN: GCLK_PCHCTRL__GEN,
                reserved6: u2 = 0,
                /// Channel Enable
                CHEN: u1,
                /// Write Lock
                WRTLOCK: u1,
                padding: u24 = 0,
            }),
        };

        pub const HMATRIXB = struct {
            /// HSB Matrix
            pub const HMATRIXB = extern struct {
                /// offset: 0x00
                PRS: [16]u64,
            };

            pub const PRS = extern struct {
                /// Priority A for Slave
                /// offset: 0x00
                PRAS: u32,
                /// Priority B for Slave
                /// offset: 0x04
                PRBS: u32,
            };
        };

        pub const I2S = extern struct {
            pub const I2S_CLKCTRL__BITDELAY = enum(u1) {
                /// Left Justified (0 Bit Delay)
                LJ = 0x0,
                /// I2S (1 Bit Delay)
                I2S = 0x1,
            };

            pub const I2S_CLKCTRL__FSSEL = enum(u1) {
                /// Divided Serial Clock n is used as Frame Sync n source
                SCKDIV = 0x0,
                /// FSn input pin is used as Frame Sync n source
                FSPIN = 0x1,
            };

            pub const I2S_CLKCTRL__FSWIDTH = enum(u2) {
                /// Frame Sync Pulse is 1 Slot wide (default for I2S protocol)
                SLOT = 0x0,
                /// Frame Sync Pulse is half a Frame wide
                HALF = 0x1,
                /// Frame Sync Pulse is 1 Bit wide
                BIT = 0x2,
                /// Clock Unit n operates in Burst mode, with a 1-bit wide Frame Sync pulse per Data sample, only when Data transfer is requested
                BURST = 0x3,
            };

            pub const I2S_CLKCTRL__MCKSEL = enum(u1) {
                /// GCLK_I2S_n is used as Master Clock n source
                GCLK = 0x0,
                /// MCKn input pin is used as Master Clock n source
                MCKPIN = 0x1,
            };

            pub const I2S_CLKCTRL__SCKSEL = enum(u1) {
                /// Divided Master Clock n is used as Serial Clock n source
                MCKDIV = 0x0,
                /// SCKn input pin is used as Serial Clock n source
                SCKPIN = 0x1,
            };

            pub const I2S_CLKCTRL__SLOTSIZE = enum(u2) {
                /// 8-bit Slot for Clock Unit n
                @"8" = 0x0,
                /// 16-bit Slot for Clock Unit n
                @"16" = 0x1,
                /// 24-bit Slot for Clock Unit n
                @"24" = 0x2,
                /// 32-bit Slot for Clock Unit n
                @"32" = 0x3,
            };

            pub const I2S_RXCTRL__BITREV = enum(u1) {
                /// Transfer Data Most Significant Bit (MSB) first (default for I2S protocol)
                MSBIT = 0x0,
                /// Transfer Data Least Significant Bit (LSB) first
                LSBIT = 0x1,
            };

            pub const I2S_RXCTRL__CLKSEL = enum(u1) {
                /// Use Clock Unit 0
                CLK0 = 0x0,
                /// Use Clock Unit 1
                CLK1 = 0x1,
            };

            pub const I2S_RXCTRL__DATASIZE = enum(u3) {
                /// 32 bits
                @"32" = 0x0,
                /// 24 bits
                @"24" = 0x1,
                /// 20 bits
                @"20" = 0x2,
                /// 18 bits
                @"18" = 0x3,
                /// 16 bits
                @"16" = 0x4,
                /// 16 bits compact stereo
                @"16C" = 0x5,
                /// 8 bits
                @"8" = 0x6,
                /// 8 bits compact stereo
                @"8C" = 0x7,
            };

            pub const I2S_RXCTRL__DMA = enum(u1) {
                /// Single DMA channel
                SINGLE = 0x0,
                /// One DMA channel per data channel
                MULTIPLE = 0x1,
            };

            pub const I2S_RXCTRL__EXTEND = enum(u2) {
                /// Extend with zeroes
                ZERO = 0x0,
                /// Extend with ones
                ONE = 0x1,
                /// Extend with Most Significant Bit
                MSBIT = 0x2,
                /// Extend with Least Significant Bit
                LSBIT = 0x3,
            };

            pub const I2S_RXCTRL__MONO = enum(u1) {
                /// Normal mode
                STEREO = 0x0,
                /// Left channel data is duplicated to right channel
                MONO = 0x1,
            };

            pub const I2S_RXCTRL__SERMODE = enum(u2) {
                /// Receive
                RX = 0x0,
                /// Receive one PDM data on each serial clock edge
                PDM2 = 0x2,
                _,
            };

            pub const I2S_RXCTRL__SLOTADJ = enum(u1) {
                /// Data is right adjusted in slot
                RIGHT = 0x0,
                /// Data is left adjusted in slot
                LEFT = 0x1,
            };

            pub const I2S_RXCTRL__WORDADJ = enum(u1) {
                /// Data is right adjusted in word
                RIGHT = 0x0,
                /// Data is left adjusted in word
                LEFT = 0x1,
            };

            pub const I2S_TXCTRL__BITREV = enum(u1) {
                /// Transfer Data Most Significant Bit (MSB) first (default for I2S protocol)
                MSBIT = 0x0,
                /// Transfer Data Least Significant Bit (LSB) first
                LSBIT = 0x1,
            };

            pub const I2S_TXCTRL__DATASIZE = enum(u3) {
                /// 32 bits
                @"32" = 0x0,
                /// 24 bits
                @"24" = 0x1,
                /// 20 bits
                @"20" = 0x2,
                /// 18 bits
                @"18" = 0x3,
                /// 16 bits
                @"16" = 0x4,
                /// 16 bits compact stereo
                @"16C" = 0x5,
                /// 8 bits
                @"8" = 0x6,
                /// 8 bits compact stereo
                @"8C" = 0x7,
            };

            pub const I2S_TXCTRL__DMA = enum(u1) {
                /// Single DMA channel
                SINGLE = 0x0,
                /// One DMA channel per data channel
                MULTIPLE = 0x1,
            };

            pub const I2S_TXCTRL__EXTEND = enum(u2) {
                /// Extend with zeroes
                ZERO = 0x0,
                /// Extend with ones
                ONE = 0x1,
                /// Extend with Most Significant Bit
                MSBIT = 0x2,
                /// Extend with Least Significant Bit
                LSBIT = 0x3,
            };

            pub const I2S_TXCTRL__MONO = enum(u1) {
                /// Normal mode
                STEREO = 0x0,
                /// Left channel data is duplicated to right channel
                MONO = 0x1,
            };

            pub const I2S_TXCTRL__SLOTADJ = enum(u1) {
                /// Data is right adjusted in slot
                RIGHT = 0x0,
                /// Data is left adjusted in slot
                LEFT = 0x1,
            };

            pub const I2S_TXCTRL__TXDEFAULT = enum(u2) {
                /// Output Default Value is 0
                ZERO = 0x0,
                /// Output Default Value is 1
                ONE = 0x1,
                /// Output Default Value is high impedance
                HIZ = 0x3,
                _,
            };

            pub const I2S_TXCTRL__TXSAME = enum(u1) {
                /// Zero data transmitted in case of underrun
                ZERO = 0x0,
                /// Last data transmitted in case of underrun
                SAME = 0x1,
            };

            pub const I2S_TXCTRL__WORDADJ = enum(u1) {
                /// Data is right adjusted in word
                RIGHT = 0x0,
                /// Data is left adjusted in word
                LEFT = 0x1,
            };

            /// Control A
            /// offset: 0x00
            CTRLA: mmio.Mmio(packed struct(u8) {
                /// Software Reset
                SWRST: u1,
                /// Enable
                ENABLE: u1,
                /// Clock Unit 0 Enable
                CKEN0: u1,
                /// Clock Unit 1 Enable
                CKEN1: u1,
                /// Tx Serializer Enable
                TXEN: u1,
                /// Rx Serializer Enable
                RXEN: u1,
                padding: u2 = 0,
            }),
            /// offset: 0x01
            reserved4: [3]u8,
            /// Clock Unit n Control
            /// offset: 0x04
            CLKCTRL: [2]mmio.Mmio(packed struct(u32) {
                /// Slot Size
                SLOTSIZE: I2S_CLKCTRL__SLOTSIZE,
                /// Number of Slots in Frame
                NBSLOTS: u3,
                /// Frame Sync Width
                FSWIDTH: I2S_CLKCTRL__FSWIDTH,
                /// Data Delay from Frame Sync
                BITDELAY: I2S_CLKCTRL__BITDELAY,
                /// Frame Sync Select
                FSSEL: I2S_CLKCTRL__FSSEL,
                /// Frame Sync Invert
                FSINV: u1,
                /// Frame Sync Output Invert
                FSOUTINV: u1,
                /// Serial Clock Select
                SCKSEL: I2S_CLKCTRL__SCKSEL,
                /// Serial Clock Output Invert
                SCKOUTINV: u1,
                /// Master Clock Select
                MCKSEL: I2S_CLKCTRL__MCKSEL,
                /// Master Clock Enable
                MCKEN: u1,
                /// Master Clock Output Invert
                MCKOUTINV: u1,
                /// Master Clock Division Factor
                MCKDIV: u6,
                reserved24: u2 = 0,
                /// Master Clock Output Division Factor
                MCKOUTDIV: u6,
                padding: u2 = 0,
            }),
            /// Interrupt Enable Clear
            /// offset: 0x0c
            INTENCLR: mmio.Mmio(packed struct(u16) {
                /// Receive Ready 0 Interrupt Enable
                RXRDY0: u1,
                /// Receive Ready 1 Interrupt Enable
                RXRDY1: u1,
                reserved4: u2 = 0,
                /// Receive Overrun 0 Interrupt Enable
                RXOR0: u1,
                /// Receive Overrun 1 Interrupt Enable
                RXOR1: u1,
                reserved8: u2 = 0,
                /// Transmit Ready 0 Interrupt Enable
                TXRDY0: u1,
                /// Transmit Ready 1 Interrupt Enable
                TXRDY1: u1,
                reserved12: u2 = 0,
                /// Transmit Underrun 0 Interrupt Enable
                TXUR0: u1,
                /// Transmit Underrun 1 Interrupt Enable
                TXUR1: u1,
                padding: u2 = 0,
            }),
            /// offset: 0x0e
            reserved16: [2]u8,
            /// Interrupt Enable Set
            /// offset: 0x10
            INTENSET: mmio.Mmio(packed struct(u16) {
                /// Receive Ready 0 Interrupt Enable
                RXRDY0: u1,
                /// Receive Ready 1 Interrupt Enable
                RXRDY1: u1,
                reserved4: u2 = 0,
                /// Receive Overrun 0 Interrupt Enable
                RXOR0: u1,
                /// Receive Overrun 1 Interrupt Enable
                RXOR1: u1,
                reserved8: u2 = 0,
                /// Transmit Ready 0 Interrupt Enable
                TXRDY0: u1,
                /// Transmit Ready 1 Interrupt Enable
                TXRDY1: u1,
                reserved12: u2 = 0,
                /// Transmit Underrun 0 Interrupt Enable
                TXUR0: u1,
                /// Transmit Underrun 1 Interrupt Enable
                TXUR1: u1,
                padding: u2 = 0,
            }),
            /// offset: 0x12
            reserved20: [2]u8,
            /// Interrupt Flag Status and Clear
            /// offset: 0x14
            INTFLAG: mmio.Mmio(packed struct(u16) {
                /// Receive Ready 0
                RXRDY0: u1,
                /// Receive Ready 1
                RXRDY1: u1,
                reserved4: u2 = 0,
                /// Receive Overrun 0
                RXOR0: u1,
                /// Receive Overrun 1
                RXOR1: u1,
                reserved8: u2 = 0,
                /// Transmit Ready 0
                TXRDY0: u1,
                /// Transmit Ready 1
                TXRDY1: u1,
                reserved12: u2 = 0,
                /// Transmit Underrun 0
                TXUR0: u1,
                /// Transmit Underrun 1
                TXUR1: u1,
                padding: u2 = 0,
            }),
            /// offset: 0x16
            reserved24: [2]u8,
            /// Synchronization Status
            /// offset: 0x18
            SYNCBUSY: mmio.Mmio(packed struct(u16) {
                /// Software Reset Synchronization Status
                SWRST: u1,
                /// Enable Synchronization Status
                ENABLE: u1,
                /// Clock Unit 0 Enable Synchronization Status
                CKEN0: u1,
                /// Clock Unit 1 Enable Synchronization Status
                CKEN1: u1,
                /// Tx Serializer Enable Synchronization Status
                TXEN: u1,
                /// Rx Serializer Enable Synchronization Status
                RXEN: u1,
                reserved8: u2 = 0,
                /// Tx Data Synchronization Status
                TXDATA: u1,
                /// Rx Data Synchronization Status
                RXDATA: u1,
                padding: u6 = 0,
            }),
            /// offset: 0x1a
            reserved32: [6]u8,
            /// Tx Serializer Control
            /// offset: 0x20
            TXCTRL: mmio.Mmio(packed struct(u32) {
                reserved2: u2 = 0,
                /// Line Default Line when Slot Disabled
                TXDEFAULT: I2S_TXCTRL__TXDEFAULT,
                /// Transmit Data when Underrun
                TXSAME: I2S_TXCTRL__TXSAME,
                reserved7: u2 = 0,
                /// Data Slot Formatting Adjust
                SLOTADJ: I2S_TXCTRL__SLOTADJ,
                /// Data Word Size
                DATASIZE: I2S_TXCTRL__DATASIZE,
                reserved12: u1 = 0,
                /// Data Word Formatting Adjust
                WORDADJ: I2S_TXCTRL__WORDADJ,
                /// Data Formatting Bit Extension
                EXTEND: I2S_TXCTRL__EXTEND,
                /// Data Formatting Bit Reverse
                BITREV: I2S_TXCTRL__BITREV,
                /// Slot 0 Disabled for this Serializer
                SLOTDIS0: u1,
                /// Slot 1 Disabled for this Serializer
                SLOTDIS1: u1,
                /// Slot 2 Disabled for this Serializer
                SLOTDIS2: u1,
                /// Slot 3 Disabled for this Serializer
                SLOTDIS3: u1,
                /// Slot 4 Disabled for this Serializer
                SLOTDIS4: u1,
                /// Slot 5 Disabled for this Serializer
                SLOTDIS5: u1,
                /// Slot 6 Disabled for this Serializer
                SLOTDIS6: u1,
                /// Slot 7 Disabled for this Serializer
                SLOTDIS7: u1,
                /// Mono Mode
                MONO: I2S_TXCTRL__MONO,
                /// Single or Multiple DMA Channels
                DMA: I2S_TXCTRL__DMA,
                padding: u6 = 0,
            }),
            /// Rx Serializer Control
            /// offset: 0x24
            RXCTRL: mmio.Mmio(packed struct(u32) {
                /// Serializer Mode
                SERMODE: I2S_RXCTRL__SERMODE,
                reserved5: u3 = 0,
                /// Clock Unit Selection
                CLKSEL: I2S_RXCTRL__CLKSEL,
                reserved7: u1 = 0,
                /// Data Slot Formatting Adjust
                SLOTADJ: I2S_RXCTRL__SLOTADJ,
                /// Data Word Size
                DATASIZE: I2S_RXCTRL__DATASIZE,
                reserved12: u1 = 0,
                /// Data Word Formatting Adjust
                WORDADJ: I2S_RXCTRL__WORDADJ,
                /// Data Formatting Bit Extension
                EXTEND: I2S_RXCTRL__EXTEND,
                /// Data Formatting Bit Reverse
                BITREV: I2S_RXCTRL__BITREV,
                /// Slot 0 Disabled for this Serializer
                SLOTDIS0: u1,
                /// Slot 1 Disabled for this Serializer
                SLOTDIS1: u1,
                /// Slot 2 Disabled for this Serializer
                SLOTDIS2: u1,
                /// Slot 3 Disabled for this Serializer
                SLOTDIS3: u1,
                /// Slot 4 Disabled for this Serializer
                SLOTDIS4: u1,
                /// Slot 5 Disabled for this Serializer
                SLOTDIS5: u1,
                /// Slot 6 Disabled for this Serializer
                SLOTDIS6: u1,
                /// Slot 7 Disabled for this Serializer
                SLOTDIS7: u1,
                /// Mono Mode
                MONO: I2S_RXCTRL__MONO,
                /// Single or Multiple DMA Channels
                DMA: I2S_RXCTRL__DMA,
                /// Loop-back Test Mode
                RXLOOP: u1,
                padding: u5 = 0,
            }),
            /// offset: 0x28
            reserved48: [8]u8,
            /// Tx Data
            /// offset: 0x30
            TXDATA: mmio.Mmio(packed struct(u32) {
                /// Sample Data
                DATA: u32,
            }),
            /// Rx Data
            /// offset: 0x34
            RXDATA: mmio.Mmio(packed struct(u32) {
                /// Sample Data
                DATA: u32,
            }),
        };

        pub const ICM = struct {
            pub const ICM_CFG__UALGO = enum(u3) {
                /// SHA1 Algorithm
                SHA1 = 0x0,
                /// SHA256 Algorithm
                SHA256 = 0x1,
                /// SHA224 Algorithm
                SHA224 = 0x4,
                _,
            };

            pub const ICM_RCFG__BEIEN = enum(u1) {
                EN = 0x0,
                DIS = 0x1,
            };

            pub const ICM_RCFG__CDWBN = enum(u1) {
                WRBA = 0x0,
                COMP = 0x1,
            };

            pub const ICM_RCFG__DMIEN = enum(u1) {
                EN = 0x0,
                DIS = 0x1,
            };

            pub const ICM_RCFG__ECIEN = enum(u1) {
                EN = 0x0,
                DIS = 0x1,
            };

            pub const ICM_RCFG__EOM = enum(u1) {
                NO = 0x0,
                YES = 0x1,
            };

            pub const ICM_RCFG__PROCDLY = enum(u1) {
                SHORT = 0x0,
                LONG = 0x1,
            };

            pub const ICM_RCFG__RHIEN = enum(u1) {
                EN = 0x0,
                DIS = 0x1,
            };

            pub const ICM_RCFG__SUIEN = enum(u1) {
                EN = 0x0,
                DIS = 0x1,
            };

            pub const ICM_RCFG__WCIEN = enum(u1) {
                EN = 0x0,
                DIS = 0x1,
            };

            pub const ICM_RCFG__WRAP = enum(u1) {
                NO = 0x0,
                YES = 0x1,
            };

            pub const ICM_UASR__URAT = enum(u3) {
                /// Unspecified structure member set to one detected when the descriptor is loaded
                UNSPEC_STRUCT_MEMBER = 0x0,
                /// CFG modified during active monitoring
                CFG_MODIFIED = 0x1,
                /// DSCR modified during active monitoring
                DSCR_MODIFIED = 0x2,
                /// HASH modified during active monitoring
                HASH_MODIFIED = 0x3,
                /// Write-only register read access
                READ_ACCESS = 0x4,
                _,
            };

            /// Integrity Check Monitor
            pub const ICM = extern struct {
                /// Configuration
                /// offset: 0x00
                CFG: mmio.Mmio(packed struct(u32) {
                    /// Write Back Disable
                    WBDIS: u1,
                    /// End of Monitoring Disable
                    EOMDIS: u1,
                    /// Secondary List Branching Disable
                    SLBDIS: u1,
                    reserved4: u1 = 0,
                    /// Bus Burden Control
                    BBC: u4,
                    /// Automatic Switch To Compare Digest
                    ASCD: u1,
                    /// Dual Input Buffer
                    DUALBUFF: u1,
                    reserved12: u2 = 0,
                    /// User Initial Hash Value
                    UIHASH: u1,
                    /// User SHA Algorithm
                    UALGO: ICM_CFG__UALGO,
                    padding: u16 = 0,
                }),
                /// Control
                /// offset: 0x04
                CTRL: mmio.Mmio(packed struct(u32) {
                    /// ICM Enable
                    ENABLE: u1,
                    /// ICM Disable Register
                    DISABLE: u1,
                    /// Software Reset
                    SWRST: u1,
                    reserved4: u1 = 0,
                    /// Recompute Internal Hash
                    REHASH: u4,
                    /// Region Monitoring Disable
                    RMDIS: u4,
                    /// Region Monitoring Enable
                    RMEN: u4,
                    padding: u16 = 0,
                }),
                /// Status
                /// offset: 0x08
                SR: mmio.Mmio(packed struct(u32) {
                    /// ICM Controller Enable Register
                    ENABLE: u1,
                    reserved8: u7 = 0,
                    /// RAW Region Monitoring Disabled Status
                    RAWRMDIS: u4,
                    /// Region Monitoring Disabled Status
                    RMDIS: u4,
                    padding: u16 = 0,
                }),
                /// offset: 0x0c
                reserved16: [4]u8,
                /// Interrupt Enable
                /// offset: 0x10
                IER: mmio.Mmio(packed struct(u32) {
                    /// Region Hash Completed Interrupt Enable
                    RHC: u4,
                    /// Region Digest Mismatch Interrupt Enable
                    RDM: u4,
                    /// Region Bus Error Interrupt Enable
                    RBE: u4,
                    /// Region Wrap Condition detected Interrupt Enable
                    RWC: u4,
                    /// Region End bit Condition Detected Interrupt Enable
                    REC: u4,
                    /// Region Status Updated Interrupt Disable
                    RSU: u4,
                    /// Undefined Register Access Detection Interrupt Enable
                    URAD: u1,
                    padding: u7 = 0,
                }),
                /// Interrupt Disable
                /// offset: 0x14
                IDR: mmio.Mmio(packed struct(u32) {
                    /// Region Hash Completed Interrupt Disable
                    RHC: u4,
                    /// Region Digest Mismatch Interrupt Disable
                    RDM: u4,
                    /// Region Bus Error Interrupt Disable
                    RBE: u4,
                    /// Region Wrap Condition Detected Interrupt Disable
                    RWC: u4,
                    /// Region End bit Condition detected Interrupt Disable
                    REC: u4,
                    /// Region Status Updated Interrupt Disable
                    RSU: u4,
                    /// Undefined Register Access Detection Interrupt Disable
                    URAD: u1,
                    padding: u7 = 0,
                }),
                /// Interrupt Mask
                /// offset: 0x18
                IMR: mmio.Mmio(packed struct(u32) {
                    /// Region Hash Completed Interrupt Mask
                    RHC: u4,
                    /// Region Digest Mismatch Interrupt Mask
                    RDM: u4,
                    /// Region Bus Error Interrupt Mask
                    RBE: u4,
                    /// Region Wrap Condition Detected Interrupt Mask
                    RWC: u4,
                    /// Region End bit Condition Detected Interrupt Mask
                    REC: u4,
                    /// Region Status Updated Interrupt Mask
                    RSU: u4,
                    /// Undefined Register Access Detection Interrupt Mask
                    URAD: u1,
                    padding: u7 = 0,
                }),
                /// Interrupt Status
                /// offset: 0x1c
                ISR: mmio.Mmio(packed struct(u32) {
                    /// Region Hash Completed
                    RHC: u4,
                    /// Region Digest Mismatch
                    RDM: u4,
                    /// Region Bus Error
                    RBE: u4,
                    /// Region Wrap Condition Detected
                    RWC: u4,
                    /// Region End bit Condition Detected
                    REC: u4,
                    /// Region Status Updated Detected
                    RSU: u4,
                    /// Undefined Register Access Detection Status
                    URAD: u1,
                    padding: u7 = 0,
                }),
                /// Undefined Access Status
                /// offset: 0x20
                UASR: mmio.Mmio(packed struct(u32) {
                    /// Undefined Register Access Trace
                    URAT: ICM_UASR__URAT,
                    padding: u29 = 0,
                }),
                /// offset: 0x24
                reserved48: [12]u8,
                /// Region Descriptor Area Start Address
                /// offset: 0x30
                DSCR: mmio.Mmio(packed struct(u32) {
                    reserved6: u6 = 0,
                    /// Descriptor Area Start Address
                    DASA: u26,
                }),
                /// Region Hash Area Start Address
                /// offset: 0x34
                HASH: mmio.Mmio(packed struct(u32) {
                    reserved7: u7 = 0,
                    /// Hash Area Start Address
                    HASA: u25,
                }),
                /// User Initial Hash Value n
                /// offset: 0x38
                UIHVAL: [8]mmio.Mmio(packed struct(u32) {
                    /// Initial Hash Value
                    VAL: u32,
                }),
            };

            /// Integrity Check Monitor
            pub const ICM_DESCRIPTOR = extern struct {
                /// Region Start Address
                /// offset: 0x00
                RADDR: u32,
                /// Region Configuration
                /// offset: 0x04
                RCFG: mmio.Mmio(packed struct(u32) {
                    /// Compare Digest Write Back
                    CDWBN: ICM_RCFG__CDWBN,
                    /// Region Wrap
                    WRAP: ICM_RCFG__WRAP,
                    /// End of Monitoring
                    EOM: ICM_RCFG__EOM,
                    reserved4: u1 = 0,
                    /// Region Hash Interrupt Enable
                    RHIEN: ICM_RCFG__RHIEN,
                    /// Region Digest Mismatch Interrupt Enable
                    DMIEN: ICM_RCFG__DMIEN,
                    /// Region Bus Error Interrupt Enable
                    BEIEN: ICM_RCFG__BEIEN,
                    /// Region Wrap Condition Detected Interrupt Enable
                    WCIEN: ICM_RCFG__WCIEN,
                    /// Region End bit Condition detected Interrupt Enable
                    ECIEN: ICM_RCFG__ECIEN,
                    /// Region Status Updated Interrupt Enable
                    SUIEN: ICM_RCFG__SUIEN,
                    /// SHA Processing Delay
                    PROCDLY: ICM_RCFG__PROCDLY,
                    reserved12: u1 = 0,
                    /// SHA Algorithm
                    ALGO: u3,
                    reserved24: u9 = 0,
                    /// Memory Region AHB Protection
                    MRPROT: u6,
                    padding: u2 = 0,
                }),
                /// Region Control
                /// offset: 0x08
                RCTRL: mmio.Mmio(packed struct(u32) {
                    /// Transfer Size
                    TRSIZE: u16,
                    padding: u16 = 0,
                }),
                /// Region Next Address
                /// offset: 0x0c
                RNEXT: u32,
            };
        };

        pub const ITM = extern struct {
            /// ITM Stimulus Port Registers
            /// offset: 0x00
            PORT: [32]mmio.Mmio(packed struct(u32) {
                PORT: u8,
                padding: u24 = 0,
            }),
            /// offset: 0x80
            reserved3584: [3456]u8,
            /// ITM Trace Enable Register
            /// offset: 0xe00
            TER: u32,
            /// offset: 0xe04
            reserved3648: [60]u8,
            /// ITM Trace Privilege Register
            /// offset: 0xe40
            TPR: mmio.Mmio(packed struct(u32) {
                PRIVMASK: u4,
                padding: u28 = 0,
            }),
            /// offset: 0xe44
            reserved3712: [60]u8,
            /// ITM Trace Control Register
            /// offset: 0xe80
            TCR: mmio.Mmio(packed struct(u32) {
                ITMENA: u1,
                TSENA: u1,
                SYNCENA: u1,
                DWTENA: u1,
                SWOENA: u1,
                STALLENA: u1,
                reserved8: u2 = 0,
                TSPrescale: u2,
                GTSFREQ: u2,
                reserved16: u4 = 0,
                TraceBusID: u7,
                BUSY: u1,
                padding: u8 = 0,
            }),
            /// offset: 0xe84
            reserved3832: [116]u8,
            /// ITM Integration Write Register
            /// offset: 0xef8
            IWR: mmio.Mmio(packed struct(u32) {
                ATVALIDM: u1,
                padding: u31 = 0,
            }),
            /// ITM Integration Read Register
            /// offset: 0xefc
            IRR: mmio.Mmio(packed struct(u32) {
                ATREADYM: u1,
                padding: u31 = 0,
            }),
            /// offset: 0xf00
            reserved4048: [208]u8,
            /// ITM Peripheral Identification Register #4
            /// offset: 0xfd0
            PID4: u32,
            /// ITM Peripheral Identification Register #5
            /// offset: 0xfd4
            PID5: u32,
            /// ITM Peripheral Identification Register #6
            /// offset: 0xfd8
            PID6: u32,
            /// ITM Peripheral Identification Register #7
            /// offset: 0xfdc
            PID7: u32,
            /// ITM Peripheral Identification Register #0
            /// offset: 0xfe0
            PID0: u32,
            /// ITM Peripheral Identification Register #1
            /// offset: 0xfe4
            PID1: u32,
            /// ITM Peripheral Identification Register #2
            /// offset: 0xfe8
            PID2: u32,
            /// ITM Peripheral Identification Register #3
            /// offset: 0xfec
            PID3: u32,
            /// ITM Component Identification Register #0
            /// offset: 0xff0
            CID0: u32,
            /// ITM Component Identification Register #1
            /// offset: 0xff4
            CID1: u32,
            /// ITM Component Identification Register #2
            /// offset: 0xff8
            CID2: u32,
            /// ITM Component Identification Register #3
            /// offset: 0xffc
            CID3: u32,
        };

        pub const MCLK = extern struct {
            pub const MCLK_CPUDIV__DIV = enum(u8) {
                /// Divide by 1
                DIV1 = 0x1,
                /// Divide by 2
                DIV2 = 0x2,
                /// Divide by 4
                DIV4 = 0x4,
                /// Divide by 8
                DIV8 = 0x8,
                /// Divide by 16
                DIV16 = 0x10,
                /// Divide by 32
                DIV32 = 0x20,
                /// Divide by 64
                DIV64 = 0x40,
                /// Divide by 128
                DIV128 = 0x80,
                _,
            };

            pub const MCLK_HSDIV__DIV = enum(u8) {
                /// Divide by 1
                DIV1 = 0x1,
                _,
            };

            /// offset: 0x00
            reserved1: [1]u8,
            /// Interrupt Enable Clear
            /// offset: 0x01
            INTENCLR: mmio.Mmio(packed struct(u8) {
                /// Clock Ready Interrupt Enable
                CKRDY: u1,
                padding: u7 = 0,
            }),
            /// Interrupt Enable Set
            /// offset: 0x02
            INTENSET: mmio.Mmio(packed struct(u8) {
                /// Clock Ready Interrupt Enable
                CKRDY: u1,
                padding: u7 = 0,
            }),
            /// Interrupt Flag Status and Clear
            /// offset: 0x03
            INTFLAG: mmio.Mmio(packed struct(u8) {
                /// Clock Ready
                CKRDY: u1,
                padding: u7 = 0,
            }),
            /// HS Clock Division
            /// offset: 0x04
            HSDIV: mmio.Mmio(packed struct(u8) {
                /// CPU Clock Division Factor
                DIV: MCLK_HSDIV__DIV,
            }),
            /// CPU Clock Division
            /// offset: 0x05
            CPUDIV: mmio.Mmio(packed struct(u8) {
                /// Low-Power Clock Division Factor
                DIV: MCLK_CPUDIV__DIV,
            }),
            /// offset: 0x06
            reserved16: [10]u8,
            /// AHB Mask
            /// offset: 0x10
            AHBMASK: mmio.Mmio(packed struct(u32) {
                /// HPB0 AHB Clock Mask
                HPB0_: u1,
                /// HPB1 AHB Clock Mask
                HPB1_: u1,
                /// HPB2 AHB Clock Mask
                HPB2_: u1,
                /// HPB3 AHB Clock Mask
                HPB3_: u1,
                /// DSU AHB Clock Mask
                DSU_: u1,
                reserved6: u1 = 0,
                /// NVMCTRL AHB Clock Mask
                NVMCTRL_: u1,
                reserved8: u1 = 0,
                /// CMCC AHB Clock Mask
                CMCC_: u1,
                /// DMAC AHB Clock Mask
                DMAC_: u1,
                /// USB AHB Clock Mask
                USB_: u1,
                reserved12: u1 = 0,
                /// PAC AHB Clock Mask
                PAC_: u1,
                /// QSPI AHB Clock Mask
                QSPI_: u1,
                reserved15: u1 = 0,
                /// SDHC0 AHB Clock Mask
                SDHC0_: u1,
                /// SDHC1 AHB Clock Mask
                SDHC1_: u1,
                reserved19: u2 = 0,
                /// ICM AHB Clock Mask
                ICM_: u1,
                /// PUKCC AHB Clock Mask
                PUKCC_: u1,
                /// QSPI_2X AHB Clock Mask
                QSPI_2X_: u1,
                /// NVMCTRL_SMEEPROM AHB Clock Mask
                NVMCTRL_SMEEPROM_: u1,
                /// NVMCTRL_CACHE AHB Clock Mask
                NVMCTRL_CACHE_: u1,
                padding: u8 = 0,
            }),
            /// APBA Mask
            /// offset: 0x14
            APBAMASK: mmio.Mmio(packed struct(u32) {
                /// PAC APB Clock Enable
                PAC_: u1,
                /// PM APB Clock Enable
                PM_: u1,
                /// MCLK APB Clock Enable
                MCLK_: u1,
                /// RSTC APB Clock Enable
                RSTC_: u1,
                /// OSCCTRL APB Clock Enable
                OSCCTRL_: u1,
                /// OSC32KCTRL APB Clock Enable
                OSC32KCTRL_: u1,
                /// SUPC APB Clock Enable
                SUPC_: u1,
                /// GCLK APB Clock Enable
                GCLK_: u1,
                /// WDT APB Clock Enable
                WDT_: u1,
                /// RTC APB Clock Enable
                RTC_: u1,
                /// EIC APB Clock Enable
                EIC_: u1,
                /// FREQM APB Clock Enable
                FREQM_: u1,
                /// SERCOM0 APB Clock Enable
                SERCOM0_: u1,
                /// SERCOM1 APB Clock Enable
                SERCOM1_: u1,
                /// TC0 APB Clock Enable
                TC0_: u1,
                /// TC1 APB Clock Enable
                TC1_: u1,
                padding: u16 = 0,
            }),
            /// APBB Mask
            /// offset: 0x18
            APBBMASK: mmio.Mmio(packed struct(u32) {
                /// USB APB Clock Enable
                USB_: u1,
                /// DSU APB Clock Enable
                DSU_: u1,
                /// NVMCTRL APB Clock Enable
                NVMCTRL_: u1,
                reserved4: u1 = 0,
                /// PORT APB Clock Enable
                PORT_: u1,
                reserved7: u2 = 0,
                /// EVSYS APB Clock Enable
                EVSYS_: u1,
                reserved9: u1 = 0,
                /// SERCOM2 APB Clock Enable
                SERCOM2_: u1,
                /// SERCOM3 APB Clock Enable
                SERCOM3_: u1,
                /// TCC0 APB Clock Enable
                TCC0_: u1,
                /// TCC1 APB Clock Enable
                TCC1_: u1,
                /// TC2 APB Clock Enable
                TC2_: u1,
                /// TC3 APB Clock Enable
                TC3_: u1,
                reserved16: u1 = 0,
                /// RAMECC APB Clock Enable
                RAMECC_: u1,
                padding: u15 = 0,
            }),
            /// APBC Mask
            /// offset: 0x1c
            APBCMASK: mmio.Mmio(packed struct(u32) {
                reserved3: u3 = 0,
                /// TCC2 APB Clock Enable
                TCC2_: u1,
                /// TCC3 APB Clock Enable
                TCC3_: u1,
                /// TC4 APB Clock Enable
                TC4_: u1,
                /// TC5 APB Clock Enable
                TC5_: u1,
                /// PDEC APB Clock Enable
                PDEC_: u1,
                /// AC APB Clock Enable
                AC_: u1,
                /// AES APB Clock Enable
                AES_: u1,
                /// TRNG APB Clock Enable
                TRNG_: u1,
                /// ICM APB Clock Enable
                ICM_: u1,
                reserved13: u1 = 0,
                /// QSPI APB Clock Enable
                QSPI_: u1,
                /// CCL APB Clock Enable
                CCL_: u1,
                padding: u17 = 0,
            }),
            /// APBD Mask
            /// offset: 0x20
            APBDMASK: mmio.Mmio(packed struct(u32) {
                /// SERCOM4 APB Clock Enable
                SERCOM4_: u1,
                /// SERCOM5 APB Clock Enable
                SERCOM5_: u1,
                /// SERCOM6 APB Clock Enable
                SERCOM6_: u1,
                /// SERCOM7 APB Clock Enable
                SERCOM7_: u1,
                /// TCC4 APB Clock Enable
                TCC4_: u1,
                /// TC6 APB Clock Enable
                TC6_: u1,
                /// TC7 APB Clock Enable
                TC7_: u1,
                /// ADC0 APB Clock Enable
                ADC0_: u1,
                /// ADC1 APB Clock Enable
                ADC1_: u1,
                /// DAC APB Clock Enable
                DAC_: u1,
                /// I2S APB Clock Enable
                I2S_: u1,
                /// PCC APB Clock Enable
                PCC_: u1,
                padding: u20 = 0,
            }),
        };

        pub const MPU = extern struct {
            /// MPU Type Register
            /// offset: 0x00
            TYPE: mmio.Mmio(packed struct(u32) {
                /// Separate instruction and Data Memory MapsRegions
                SEPARATE: u1,
                reserved8: u7 = 0,
                /// Number of Data Regions
                DREGION: u8,
                /// Number of Instruction Regions
                IREGION: u8,
                padding: u8 = 0,
            }),
            /// MPU Control Register
            /// offset: 0x04
            CTRL: mmio.Mmio(packed struct(u32) {
                /// MPU Enable
                ENABLE: u1,
                /// Enable Hard Fault and NMI handlers
                HFNMIENA: u1,
                /// Enables privileged software access to default memory map
                PRIVDEFENA: u1,
                padding: u29 = 0,
            }),
            /// MPU Region Number Register
            /// offset: 0x08
            RNR: mmio.Mmio(packed struct(u32) {
                /// Region referenced by RBAR and RASR
                REGION: u8,
                padding: u24 = 0,
            }),
            /// MPU Region Base Address Register
            /// offset: 0x0c
            RBAR: mmio.Mmio(packed struct(u32) {
                /// Region number
                REGION: u4,
                /// Region number valid
                VALID: u1,
                /// Region base address
                ADDR: u27,
            }),
            /// MPU Region Attribute and Size Register
            /// offset: 0x10
            RASR: mmio.Mmio(packed struct(u32) {
                /// Region Enable
                ENABLE: u1,
                /// Region Size
                SIZE: u1,
                reserved8: u6 = 0,
                /// Sub-region disable
                SRD: u8,
                /// Bufferable bit
                B: u1,
                /// Cacheable bit
                C: u1,
                /// Shareable bit
                S: u1,
                /// TEX bit
                TEX: u3,
                reserved24: u2 = 0,
                /// Access Permission
                AP: u3,
                reserved28: u1 = 0,
                /// Execute Never Attribute
                XN: u1,
                padding: u3 = 0,
            }),
            /// MPU Alias 1 Region Base Address Register
            /// offset: 0x14
            RBAR_A1: mmio.Mmio(packed struct(u32) {
                /// Region number
                REGION: u4,
                /// Region number valid
                VALID: u1,
                /// Region base address
                ADDR: u27,
            }),
            /// MPU Alias 1 Region Attribute and Size Register
            /// offset: 0x18
            RASR_A1: mmio.Mmio(packed struct(u32) {
                /// Region Enable
                ENABLE: u1,
                /// Region Size
                SIZE: u1,
                reserved8: u6 = 0,
                /// Sub-region disable
                SRD: u8,
                /// Bufferable bit
                B: u1,
                /// Cacheable bit
                C: u1,
                /// Shareable bit
                S: u1,
                /// TEX bit
                TEX: u3,
                reserved24: u2 = 0,
                /// Access Permission
                AP: u3,
                reserved28: u1 = 0,
                /// Execute Never Attribute
                XN: u1,
                padding: u3 = 0,
            }),
            /// MPU Alias 2 Region Base Address Register
            /// offset: 0x1c
            RBAR_A2: mmio.Mmio(packed struct(u32) {
                /// Region number
                REGION: u4,
                /// Region number valid
                VALID: u1,
                /// Region base address
                ADDR: u27,
            }),
            /// MPU Alias 2 Region Attribute and Size Register
            /// offset: 0x20
            RASR_A2: mmio.Mmio(packed struct(u32) {
                /// Region Enable
                ENABLE: u1,
                /// Region Size
                SIZE: u1,
                reserved8: u6 = 0,
                /// Sub-region disable
                SRD: u8,
                /// Bufferable bit
                B: u1,
                /// Cacheable bit
                C: u1,
                /// Shareable bit
                S: u1,
                /// TEX bit
                TEX: u3,
                reserved24: u2 = 0,
                /// Access Permission
                AP: u3,
                reserved28: u1 = 0,
                /// Execute Never Attribute
                XN: u1,
                padding: u3 = 0,
            }),
            /// MPU Alias 3 Region Base Address Register
            /// offset: 0x24
            RBAR_A3: mmio.Mmio(packed struct(u32) {
                /// Region number
                REGION: u4,
                /// Region number valid
                VALID: u1,
                /// Region base address
                ADDR: u27,
            }),
            /// MPU Alias 3 Region Attribute and Size Register
            /// offset: 0x28
            RASR_A3: mmio.Mmio(packed struct(u32) {
                /// Region Enable
                ENABLE: u1,
                /// Region Size
                SIZE: u1,
                reserved8: u6 = 0,
                /// Sub-region disable
                SRD: u8,
                /// Bufferable bit
                B: u1,
                /// Cacheable bit
                C: u1,
                /// Shareable bit
                S: u1,
                /// TEX bit
                TEX: u3,
                reserved24: u2 = 0,
                /// Access Permission
                AP: u3,
                reserved28: u1 = 0,
                /// Execute Never Attribute
                XN: u1,
                padding: u3 = 0,
            }),
        };

        pub const NVIC = extern struct {
            /// Interrupt Set Enable Register
            /// offset: 0x00
            ISER: [5]mmio.Mmio(packed struct(u32) {
                /// Interrupt set enable bits
                SETENA: u32,
            }),
            /// offset: 0x14
            reserved128: [108]u8,
            /// Interrupt Clear Enable Register
            /// offset: 0x80
            ICER: [5]mmio.Mmio(packed struct(u32) {
                /// Interrupt clear-enable bits
                CLRENA: u32,
            }),
            /// offset: 0x94
            reserved256: [108]u8,
            /// Interrupt Set Pending Register
            /// offset: 0x100
            ISPR: [5]mmio.Mmio(packed struct(u32) {
                /// Interrupt set-pending bits
                SETPEND: u32,
            }),
            /// offset: 0x114
            reserved384: [108]u8,
            /// Interrupt Clear Pending Register
            /// offset: 0x180
            ICPR: [5]mmio.Mmio(packed struct(u32) {
                /// Interrupt clear-pending bits
                CLRPEND: u32,
            }),
            /// offset: 0x194
            reserved512: [108]u8,
            /// Interrupt Active Bit Register
            /// offset: 0x200
            IABR: [5]mmio.Mmio(packed struct(u32) {
                /// Interrupt active bits
                ACTIVE: u32,
            }),
            /// offset: 0x214
            reserved768: [236]u8,
            /// Interrupt Priority Register n
            /// offset: 0x300
            IP: [35]mmio.Mmio(packed struct(u8) {
                /// Priority of interrupt n
                PRI0: u3,
                padding: u5 = 0,
            }),
            /// offset: 0x323
            reserved3584: [2781]u8,
            /// Software Trigger Interrupt Register
            /// offset: 0xe00
            STIR: mmio.Mmio(packed struct(u32) {
                /// Interrupt ID to trigger
                INTID: u9,
                padding: u23 = 0,
            }),
        };

        pub const NVMCTRL = extern struct {
            pub const NVMCTRL_CTRLA__PRM = enum(u2) {
                /// NVM block enters low-power mode when entering standby mode. NVM block enters low-power mode when SPRM command is issued. NVM block exits low-power mode upon first access.
                SEMIAUTO = 0x0,
                /// NVM block enters low-power mode when entering standby mode. NVM block enters low-power mode when SPRM command is issued. NVM block exits low-power mode when system is not in standby mode.
                FULLAUTO = 0x1,
                /// NVM block does not enter low-power mode when entering standby mode. NVM block enters low-power mode when SPRM command is issued. NVM block exits low-power mode upon first access.
                MANUAL = 0x3,
                _,
            };

            pub const NVMCTRL_CTRLA__WMODE = enum(u2) {
                /// Manual Write
                MAN = 0x0,
                /// Automatic Double Word Write
                ADW = 0x1,
                /// Automatic Quad Word
                AQW = 0x2,
                /// Automatic Page Write
                AP = 0x3,
            };

            pub const NVMCTRL_CTRLB__CMD = enum(u6) {
                /// Erase Page - Only supported in the USER and AUX pages.
                EP = 0x0,
                /// Erase Block - Erases the block addressed by the ADDR register, not supported in the user page
                EB = 0x1,
                /// Write Page - Writes the contents of the page buffer to the page addressed by the ADDR register, not supported in the user page
                WP = 0x3,
                /// Write Quad Word - Writes a 128-bit word at the location addressed by the ADDR register.
                WQW = 0x4,
                /// Software Reset - Power-Cycle the NVM memory and replay the device automatic calibration procedure and resets the module configuration registers
                SWRST = 0x10,
                /// Lock Region - Locks the region containing the address location in the ADDR register.
                LR = 0x11,
                /// Unlock Region - Unlocks the region containing the address location in the ADDR register.
                UR = 0x12,
                /// Sets the power reduction mode.
                SPRM = 0x13,
                /// Clears the power reduction mode.
                CPRM = 0x14,
                /// Page Buffer Clear - Clears the page buffer.
                PBC = 0x15,
                /// Set Security Bit
                SSB = 0x16,
                /// Bank swap and system reset, if SMEE is used also reallocate SMEE data into the opposite BANK
                BKSWRST = 0x17,
                /// Chip Erase Lock - DSU.CE command is not available
                CELCK = 0x18,
                /// Chip Erase Unlock - DSU.CE command is available
                CEULCK = 0x19,
                /// Sets STATUS.BPDIS, Boot loader protection is discarded until CBPDIS is issued or next start-up sequence
                SBPDIS = 0x1a,
                /// Clears STATUS.BPDIS, Boot loader protection is not discarded
                CBPDIS = 0x1b,
                /// Activate SmartEEPROM Sector 0, deactivate Sector 1
                ASEES0 = 0x30,
                /// Activate SmartEEPROM Sector 1, deactivate Sector 0
                ASEES1 = 0x31,
                /// Starts SmartEEPROM sector reallocation algorithm
                SEERALOC = 0x32,
                /// Flush SMEE data when in buffered mode
                SEEFLUSH = 0x33,
                /// Lock access to SmartEEPROM data from any mean
                LSEE = 0x34,
                /// Unlock access to SmartEEPROM data
                USEE = 0x35,
                /// Lock access to the SmartEEPROM Register Address Space (above 64KB)
                LSEER = 0x36,
                /// Unlock access to the SmartEEPROM Register Address Space (above 64KB)
                USEER = 0x37,
                _,
            };

            pub const NVMCTRL_CTRLB__CMDEX = enum(u8) {
                /// Execution Key
                KEY = 0xa5,
                _,
            };

            pub const NVMCTRL_ECCERR__TYPEH = enum(u2) {
                /// No Error Detected Since Last Read
                None = 0x0,
                /// At Least One Single Error Detected Since last Read
                Single = 0x1,
                /// At Least One Dual Error Detected Since Last Read
                Dual = 0x2,
                _,
            };

            pub const NVMCTRL_ECCERR__TYPEL = enum(u2) {
                /// No Error Detected Since Last Read
                None = 0x0,
                /// At Least One Single Error Detected Since last Read
                Single = 0x1,
                /// At Least One Dual Error Detected Since Last Read
                Dual = 0x2,
                _,
            };

            pub const NVMCTRL_PARAM__PSZ = enum(u3) {
                /// 8 bytes
                @"8" = 0x0,
                /// 16 bytes
                @"16" = 0x1,
                /// 32 bytes
                @"32" = 0x2,
                /// 64 bytes
                @"64" = 0x3,
                /// 128 bytes
                @"128" = 0x4,
                /// 256 bytes
                @"256" = 0x5,
                /// 512 bytes
                @"512" = 0x6,
                /// 1024 bytes
                @"1024" = 0x7,
            };

            pub const NVMCTRL_PARAM__SEE = enum(u1) {
                /// No SmartEEPROM support
                NOSMARTEEPROM = 0x0,
                /// SmartEEPROM is supported
                SMARTEEPROM = 0x1,
            };

            pub const NVMCTRL_SEECFG__WMODE = enum(u1) {
                /// A NVM write command is issued after each write in the pagebuffer
                UNBUFFERED = 0x0,
                /// A NVM write command is issued when a write to a new page is requested
                BUFFERED = 0x1,
            };

            pub const NVMCTRL_STATUS__BOOTPROT = enum(u4) {
                /// 120 kbytes
                @"120" = 0x0,
                /// 112 kbytes
                @"112" = 0x1,
                /// 104 kbytes
                @"104" = 0x2,
                /// 96 kbytes
                @"96" = 0x3,
                /// 88 kbytes
                @"88" = 0x4,
                /// 80 kbytes
                @"80" = 0x5,
                /// 72 kbytes
                @"72" = 0x6,
                /// 64 kbytes
                @"64" = 0x7,
                /// 56 kbytes
                @"56" = 0x8,
                /// 48 kbytes
                @"48" = 0x9,
                /// 40 kbytes
                @"40" = 0xa,
                /// 32 kbytes
                @"32" = 0xb,
                /// 24 kbytes
                @"24" = 0xc,
                /// 16 kbytes
                @"16" = 0xd,
                /// 8 kbytes
                @"8" = 0xe,
                /// 0 kbytes
                @"0" = 0xf,
            };

            /// Control A
            /// offset: 0x00
            CTRLA: mmio.Mmio(packed struct(u16) {
                reserved2: u2 = 0,
                /// Auto Wait State Enable
                AUTOWS: u1,
                /// Suspend Enable
                SUSPEN: u1,
                /// Write Mode
                WMODE: NVMCTRL_CTRLA__WMODE,
                /// Power Reduction Mode during Sleep
                PRM: NVMCTRL_CTRLA__PRM,
                /// NVM Read Wait States
                RWS: u4,
                /// Force AHB0 access to NONSEQ, burst transfers are continuously rearbitrated
                AHBNS0: u1,
                /// Force AHB1 access to NONSEQ, burst transfers are continuously rearbitrated
                AHBNS1: u1,
                /// AHB0 Cache Disable
                CACHEDIS0: u1,
                /// AHB1 Cache Disable
                CACHEDIS1: u1,
            }),
            /// offset: 0x02
            reserved4: [2]u8,
            /// Control B
            /// offset: 0x04
            CTRLB: mmio.Mmio(packed struct(u16) {
                /// Command
                CMD: NVMCTRL_CTRLB__CMD,
                reserved8: u1 = 0,
                /// Command Execution
                CMDEX: NVMCTRL_CTRLB__CMDEX,
            }),
            /// offset: 0x06
            reserved8: [2]u8,
            /// NVM Parameter
            /// offset: 0x08
            PARAM: mmio.Mmio(packed struct(u32) {
                /// NVM Pages
                NVMP: u16,
                /// Page Size
                PSZ: NVMCTRL_PARAM__PSZ,
                reserved31: u12 = 0,
                /// SmartEEPROM Supported
                SEE: NVMCTRL_PARAM__SEE,
            }),
            /// Interrupt Enable Clear
            /// offset: 0x0c
            INTENCLR: mmio.Mmio(packed struct(u16) {
                /// Command Done Interrupt Clear
                DONE: u1,
                /// Address Error
                ADDRE: u1,
                /// Programming Error Interrupt Clear
                PROGE: u1,
                /// Lock Error Interrupt Clear
                LOCKE: u1,
                /// ECC Single Error Interrupt Clear
                ECCSE: u1,
                /// ECC Dual Error Interrupt Clear
                ECCDE: u1,
                /// NVM Error Interrupt Clear
                NVME: u1,
                /// Suspended Write Or Erase Interrupt Clear
                SUSP: u1,
                /// Active SEES Full Interrupt Clear
                SEESFULL: u1,
                /// Active SEES Overflow Interrupt Clear
                SEESOVF: u1,
                /// SEE Write Completed Interrupt Clear
                SEEWRC: u1,
                padding: u5 = 0,
            }),
            /// Interrupt Enable Set
            /// offset: 0x0e
            INTENSET: mmio.Mmio(packed struct(u16) {
                /// Command Done Interrupt Enable
                DONE: u1,
                /// Address Error Interrupt Enable
                ADDRE: u1,
                /// Programming Error Interrupt Enable
                PROGE: u1,
                /// Lock Error Interrupt Enable
                LOCKE: u1,
                /// ECC Single Error Interrupt Enable
                ECCSE: u1,
                /// ECC Dual Error Interrupt Enable
                ECCDE: u1,
                /// NVM Error Interrupt Enable
                NVME: u1,
                /// Suspended Write Or Erase Interrupt Enable
                SUSP: u1,
                /// Active SEES Full Interrupt Enable
                SEESFULL: u1,
                /// Active SEES Overflow Interrupt Enable
                SEESOVF: u1,
                /// SEE Write Completed Interrupt Enable
                SEEWRC: u1,
                padding: u5 = 0,
            }),
            /// Interrupt Flag Status and Clear
            /// offset: 0x10
            INTFLAG: mmio.Mmio(packed struct(u16) {
                /// Command Done
                DONE: u1,
                /// Address Error
                ADDRE: u1,
                /// Programming Error
                PROGE: u1,
                /// Lock Error
                LOCKE: u1,
                /// ECC Single Error
                ECCSE: u1,
                /// ECC Dual Error
                ECCDE: u1,
                /// NVM Error
                NVME: u1,
                /// Suspended Write Or Erase Operation
                SUSP: u1,
                /// Active SEES Full
                SEESFULL: u1,
                /// Active SEES Overflow
                SEESOVF: u1,
                /// SEE Write Completed
                SEEWRC: u1,
                padding: u5 = 0,
            }),
            /// Status
            /// offset: 0x12
            STATUS: mmio.Mmio(packed struct(u16) {
                /// Ready to accept a command
                READY: u1,
                /// Power Reduction Mode
                PRM: u1,
                /// NVM Page Buffer Active Loading
                LOAD: u1,
                /// NVM Write Or Erase Operation Is Suspended
                SUSP: u1,
                /// BANKA First
                AFIRST: u1,
                /// Boot Loader Protection Disable
                BPDIS: u1,
                reserved8: u2 = 0,
                /// Boot Loader Protection Size
                BOOTPROT: NVMCTRL_STATUS__BOOTPROT,
                padding: u4 = 0,
            }),
            /// Address
            /// offset: 0x14
            ADDR: mmio.Mmio(packed struct(u32) {
                /// NVM Address
                ADDR: u24,
                padding: u8 = 0,
            }),
            /// Lock Section
            /// offset: 0x18
            RUNLOCK: mmio.Mmio(packed struct(u32) {
                /// Region Un-Lock Bits
                RUNLOCK: u32,
            }),
            /// Page Buffer Load Data x
            /// offset: 0x1c
            PBLDATA: [2]mmio.Mmio(packed struct(u32) {
                /// Page Buffer Data
                DATA: u32,
            }),
            /// ECC Error Status Register
            /// offset: 0x24
            ECCERR: mmio.Mmio(packed struct(u32) {
                /// Error Address
                ADDR: u24,
                reserved28: u4 = 0,
                /// Low Double-Word Error Type
                TYPEL: NVMCTRL_ECCERR__TYPEL,
                /// High Double-Word Error Type
                TYPEH: NVMCTRL_ECCERR__TYPEH,
            }),
            /// Debug Control
            /// offset: 0x28
            DBGCTRL: mmio.Mmio(packed struct(u8) {
                /// Debugger ECC Read Disable
                ECCDIS: u1,
                /// Debugger ECC Error Tracking Mode
                ECCELOG: u1,
                padding: u6 = 0,
            }),
            /// offset: 0x29
            reserved42: [1]u8,
            /// SmartEEPROM Configuration Register
            /// offset: 0x2a
            SEECFG: mmio.Mmio(packed struct(u8) {
                /// Write Mode
                WMODE: NVMCTRL_SEECFG__WMODE,
                /// Automatic Page Reallocation Disable
                APRDIS: u1,
                padding: u6 = 0,
            }),
            /// offset: 0x2b
            reserved44: [1]u8,
            /// SmartEEPROM Status Register
            /// offset: 0x2c
            SEESTAT: mmio.Mmio(packed struct(u32) {
                /// Active SmartEEPROM Sector
                ASEES: u1,
                /// Page Buffer Loaded
                LOAD: u1,
                /// Busy
                BUSY: u1,
                /// SmartEEPROM Write Access Is Locked
                LOCK: u1,
                /// SmartEEPROM Write Access To Register Address Space Is Locked
                RLOCK: u1,
                reserved8: u3 = 0,
                /// Blocks Number In a Sector
                SBLK: u4,
                reserved16: u4 = 0,
                /// SmartEEPROM Page Size
                PSZ: u3,
                padding: u13 = 0,
            }),
        };

        pub const OSC32KCTRL = extern struct {
            pub const OSC32KCTRL_RTCCTRL__RTCSEL = enum(u3) {
                /// 1.024kHz from 32kHz internal ULP oscillator
                ULP1K = 0x0,
                /// 32.768kHz from 32kHz internal ULP oscillator
                ULP32K = 0x1,
                /// 1.024kHz from 32.768kHz internal oscillator
                XOSC1K = 0x4,
                /// 32.768kHz from 32.768kHz external crystal oscillator
                XOSC32K = 0x5,
                _,
            };

            pub const OSC32KCTRL_XOSC32K__CGM = enum(u2) {
                /// Standard mode
                XT = 0x1,
                /// High Speed mode
                HS = 0x2,
                _,
            };

            pub const OSC32KCTRL_XOSC32K__STARTUP = enum(u3) {
                /// 62.6 ms
                CYCLE2048 = 0x0,
                /// 125 ms
                CYCLE4096 = 0x1,
                /// 500 ms
                CYCLE16384 = 0x2,
                /// 1000 ms
                CYCLE32768 = 0x3,
                /// 2000 ms
                CYCLE65536 = 0x4,
                /// 4000 ms
                CYCLE131072 = 0x5,
                /// 8000 ms
                CYCLE262144 = 0x6,
                _,
            };

            /// Interrupt Enable Clear
            /// offset: 0x00
            INTENCLR: mmio.Mmio(packed struct(u32) {
                /// XOSC32K Ready Interrupt Enable
                XOSC32KRDY: u1,
                reserved2: u1 = 0,
                /// XOSC32K Clock Failure Detector Interrupt Enable
                XOSC32KFAIL: u1,
                padding: u29 = 0,
            }),
            /// Interrupt Enable Set
            /// offset: 0x04
            INTENSET: mmio.Mmio(packed struct(u32) {
                /// XOSC32K Ready Interrupt Enable
                XOSC32KRDY: u1,
                reserved2: u1 = 0,
                /// XOSC32K Clock Failure Detector Interrupt Enable
                XOSC32KFAIL: u1,
                padding: u29 = 0,
            }),
            /// Interrupt Flag Status and Clear
            /// offset: 0x08
            INTFLAG: mmio.Mmio(packed struct(u32) {
                /// XOSC32K Ready
                XOSC32KRDY: u1,
                reserved2: u1 = 0,
                /// XOSC32K Clock Failure Detector
                XOSC32KFAIL: u1,
                padding: u29 = 0,
            }),
            /// Power and Clocks Status
            /// offset: 0x0c
            STATUS: mmio.Mmio(packed struct(u32) {
                /// XOSC32K Ready
                XOSC32KRDY: u1,
                reserved2: u1 = 0,
                /// XOSC32K Clock Failure Detector
                XOSC32KFAIL: u1,
                /// XOSC32K Clock switch
                XOSC32KSW: u1,
                padding: u28 = 0,
            }),
            /// RTC Clock Selection
            /// offset: 0x10
            RTCCTRL: mmio.Mmio(packed struct(u8) {
                /// RTC Clock Selection
                RTCSEL: OSC32KCTRL_RTCCTRL__RTCSEL,
                padding: u5 = 0,
            }),
            /// offset: 0x11
            reserved20: [3]u8,
            /// 32kHz External Crystal Oscillator (XOSC32K) Control
            /// offset: 0x14
            XOSC32K: mmio.Mmio(packed struct(u16) {
                reserved1: u1 = 0,
                /// Oscillator Enable
                ENABLE: u1,
                /// Crystal Oscillator Enable
                XTALEN: u1,
                /// 32kHz Output Enable
                EN32K: u1,
                /// 1kHz Output Enable
                EN1K: u1,
                reserved6: u1 = 0,
                /// Run in Standby
                RUNSTDBY: u1,
                /// On Demand Control
                ONDEMAND: u1,
                /// Oscillator Start-Up Time
                STARTUP: OSC32KCTRL_XOSC32K__STARTUP,
                reserved12: u1 = 0,
                /// Write Lock
                WRTLOCK: u1,
                /// Control Gain Mode
                CGM: OSC32KCTRL_XOSC32K__CGM,
                padding: u1 = 0,
            }),
            /// Clock Failure Detector Control
            /// offset: 0x16
            CFDCTRL: mmio.Mmio(packed struct(u8) {
                /// Clock Failure Detector Enable
                CFDEN: u1,
                /// Clock Switch Back
                SWBACK: u1,
                /// Clock Failure Detector Prescaler
                CFDPRESC: u1,
                padding: u5 = 0,
            }),
            /// Event Control
            /// offset: 0x17
            EVCTRL: mmio.Mmio(packed struct(u8) {
                /// Clock Failure Detector Event Output Enable
                CFDEO: u1,
                padding: u7 = 0,
            }),
            /// offset: 0x18
            reserved28: [4]u8,
            /// 32kHz Ultra Low Power Internal Oscillator (OSCULP32K) Control
            /// offset: 0x1c
            OSCULP32K: mmio.Mmio(packed struct(u32) {
                reserved1: u1 = 0,
                /// Enable Out 32k
                EN32K: u1,
                /// Enable Out 1k
                EN1K: u1,
                reserved15: u12 = 0,
                /// Write Lock
                WRTLOCK: u1,
                padding: u16 = 0,
            }),
        };

        pub const OSCCTRL = struct {
            pub const OSCCTRL_DPLLCTRLB__DCOFILTER = enum(u3) {
                /// Capacitor(pF) = 0.5 and Bandwidth Fn (MHz) = 3.21
                FILTER1 = 0x0,
                /// Capacitor(pF) = 1 and Bandwidth Fn (MHz) = 1.6
                FILTER2 = 0x1,
                /// Capacitor(pF) = 1.5 and Bandwidth Fn (MHz) = 1.1
                FILTER3 = 0x2,
                /// Capacitor(pF) = 2 and Bandwidth Fn (MHz) = 0.8
                FILTER4 = 0x3,
                /// Capacitor(pF) = 2.5 and Bandwidth Fn (MHz) = 0.64
                FILTER5 = 0x4,
                /// Capacitor(pF) = 3 and Bandwidth Fn (MHz) = 0.55
                FILTER6 = 0x5,
                /// Capacitor(pF) = 3.5 and Bandwidth Fn (MHz) = 0.45
                FILTER7 = 0x6,
                /// Capacitor(pF) = 4 and Bandwidth Fn (MHz) = 0.4
                FILTER8 = 0x7,
            };

            pub const OSCCTRL_DPLLCTRLB__FILTER = enum(u4) {
                /// Bandwidth = 92.7Khz and Damping Factor = 0.76
                FILTER1 = 0x0,
                /// Bandwidth = 131Khz and Damping Factor = 1.08
                FILTER2 = 0x1,
                /// Bandwidth = 46.4Khz and Damping Factor = 0.38
                FILTER3 = 0x2,
                /// Bandwidth = 65.6Khz and Damping Factor = 0.54
                FILTER4 = 0x3,
                /// Bandwidth = 131Khz and Damping Factor = 0.56
                FILTER5 = 0x4,
                /// Bandwidth = 185Khz and Damping Factor = 0.79
                FILTER6 = 0x5,
                /// Bandwidth = 65.6Khz and Damping Factor = 0.28
                FILTER7 = 0x6,
                /// Bandwidth = 92.7Khz and Damping Factor = 0.39
                FILTER8 = 0x7,
                /// Bandwidth = 46.4Khz and Damping Factor = 1.49
                FILTER9 = 0x8,
                /// Bandwidth = 65.6Khz and Damping Factor = 2.11
                FILTER10 = 0x9,
                /// Bandwidth = 23.2Khz and Damping Factor = 0.75
                FILTER11 = 0xa,
                /// Bandwidth = 32.8Khz and Damping Factor = 1.06
                FILTER12 = 0xb,
                /// Bandwidth = 65.6Khz and Damping Factor = 1.07
                FILTER13 = 0xc,
                /// Bandwidth = 92.7Khz and Damping Factor = 1.51
                FILTER14 = 0xd,
                /// Bandwidth = 32.8Khz and Damping Factor = 0.53
                FILTER15 = 0xe,
                /// Bandwidth = 46.4Khz and Damping Factor = 0.75
                FILTER16 = 0xf,
            };

            pub const OSCCTRL_DPLLCTRLB__LTIME = enum(u3) {
                /// No time-out. Automatic lock
                DEFAULT = 0x0,
                /// Time-out if no lock within 800us
                @"800US" = 0x4,
                /// Time-out if no lock within 900us
                @"900US" = 0x5,
                /// Time-out if no lock within 1ms
                @"1MS" = 0x6,
                /// Time-out if no lock within 1.1ms
                @"1P1MS" = 0x7,
                _,
            };

            pub const OSCCTRL_DPLLCTRLB__REFCLK = enum(u3) {
                /// Dedicated GCLK clock reference
                GCLK = 0x0,
                /// XOSC32K clock reference
                XOSC32 = 0x1,
                /// XOSC0 clock reference
                XOSC0 = 0x2,
                /// XOSC1 clock reference
                XOSC1 = 0x3,
            };

            pub const OSCCTRL_XOSCCTRL__CFDPRESC = enum(u4) {
                /// 48 MHz
                DIV1 = 0x0,
                /// 24 MHz
                DIV2 = 0x1,
                /// 12 MHz
                DIV4 = 0x2,
                /// 6 MHz
                DIV8 = 0x3,
                /// 3 MHz
                DIV16 = 0x4,
                /// 1.5 MHz
                DIV32 = 0x5,
                /// 0.75 MHz
                DIV64 = 0x6,
                /// 0.3125 MHz
                DIV128 = 0x7,
            };

            pub const OSCCTRL_XOSCCTRL__STARTUP = enum(u4) {
                /// 31 us
                CYCLE1 = 0x0,
                /// 61 us
                CYCLE2 = 0x1,
                /// 122 us
                CYCLE4 = 0x2,
                /// 244 us
                CYCLE8 = 0x3,
                /// 488 us
                CYCLE16 = 0x4,
                /// 977 us
                CYCLE32 = 0x5,
                /// 1953 us
                CYCLE64 = 0x6,
                /// 3906 us
                CYCLE128 = 0x7,
                /// 7813 us
                CYCLE256 = 0x8,
                /// 15625 us
                CYCLE512 = 0x9,
                /// 31250 us
                CYCLE1024 = 0xa,
                /// 62500 us
                CYCLE2048 = 0xb,
                /// 125000 us
                CYCLE4096 = 0xc,
                /// 250000 us
                CYCLE8192 = 0xd,
                /// 500000 us
                CYCLE16384 = 0xe,
                /// 1000000 us
                CYCLE32768 = 0xf,
            };

            pub const DPLL = extern struct {
                /// DPLL Control A
                /// offset: 0x00
                DPLLCTRLA: mmio.Mmio(packed struct(u8) {
                    reserved1: u1 = 0,
                    /// DPLL Enable
                    ENABLE: u1,
                    reserved6: u4 = 0,
                    /// Run in Standby
                    RUNSTDBY: u1,
                    /// On Demand Control
                    ONDEMAND: u1,
                }),
                /// offset: 0x01
                reserved4: [3]u8,
                /// DPLL Ratio Control
                /// offset: 0x04
                DPLLRATIO: mmio.Mmio(packed struct(u32) {
                    /// Loop Divider Ratio
                    LDR: u13,
                    reserved16: u3 = 0,
                    /// Loop Divider Ratio Fractional Part
                    LDRFRAC: u5,
                    padding: u11 = 0,
                }),
                /// DPLL Control B
                /// offset: 0x08
                DPLLCTRLB: mmio.Mmio(packed struct(u32) {
                    /// Proportional Integral Filter Selection
                    FILTER: OSCCTRL_DPLLCTRLB__FILTER,
                    /// Wake Up Fast
                    WUF: u1,
                    /// Reference Clock Selection
                    REFCLK: OSCCTRL_DPLLCTRLB__REFCLK,
                    /// Lock Time
                    LTIME: OSCCTRL_DPLLCTRLB__LTIME,
                    /// Lock Bypass
                    LBYPASS: u1,
                    /// Sigma-Delta DCO Filter Selection
                    DCOFILTER: OSCCTRL_DPLLCTRLB__DCOFILTER,
                    /// DCO Filter Enable
                    DCOEN: u1,
                    /// Clock Divider
                    DIV: u11,
                    padding: u5 = 0,
                }),
                /// DPLL Synchronization Busy
                /// offset: 0x0c
                DPLLSYNCBUSY: mmio.Mmio(packed struct(u32) {
                    reserved1: u1 = 0,
                    /// DPLL Enable Synchronization Status
                    ENABLE: u1,
                    /// DPLL Loop Divider Ratio Synchronization Status
                    DPLLRATIO: u1,
                    padding: u29 = 0,
                }),
                /// DPLL Status
                /// offset: 0x10
                DPLLSTATUS: mmio.Mmio(packed struct(u32) {
                    /// DPLL Lock Status
                    LOCK: u1,
                    /// DPLL Clock Ready
                    CLKRDY: u1,
                    padding: u30 = 0,
                }),
            };

            /// Oscillators Control
            pub const OSCCTRL = extern struct {
                /// Event Control
                /// offset: 0x00
                EVCTRL: mmio.Mmio(packed struct(u8) {
                    /// Clock 0 Failure Detector Event Output Enable
                    CFDEO0: u1,
                    /// Clock 1 Failure Detector Event Output Enable
                    CFDEO1: u1,
                    padding: u6 = 0,
                }),
                /// offset: 0x01
                reserved4: [3]u8,
                /// Interrupt Enable Clear
                /// offset: 0x04
                INTENCLR: mmio.Mmio(packed struct(u32) {
                    /// XOSC 0 Ready Interrupt Enable
                    XOSCRDY0: u1,
                    /// XOSC 1 Ready Interrupt Enable
                    XOSCRDY1: u1,
                    /// XOSC 0 Clock Failure Detector Interrupt Enable
                    XOSCFAIL0: u1,
                    /// XOSC 1 Clock Failure Detector Interrupt Enable
                    XOSCFAIL1: u1,
                    reserved8: u4 = 0,
                    /// DFLL Ready Interrupt Enable
                    DFLLRDY: u1,
                    /// DFLL Out Of Bounds Interrupt Enable
                    DFLLOOB: u1,
                    /// DFLL Lock Fine Interrupt Enable
                    DFLLLCKF: u1,
                    /// DFLL Lock Coarse Interrupt Enable
                    DFLLLCKC: u1,
                    /// DFLL Reference Clock Stopped Interrupt Enable
                    DFLLRCS: u1,
                    reserved16: u3 = 0,
                    /// DPLL0 Lock Rise Interrupt Enable
                    DPLL0LCKR: u1,
                    /// DPLL0 Lock Fall Interrupt Enable
                    DPLL0LCKF: u1,
                    /// DPLL0 Lock Timeout Interrupt Enable
                    DPLL0LTO: u1,
                    /// DPLL0 Loop Divider Ratio Update Complete Interrupt Enable
                    DPLL0LDRTO: u1,
                    reserved24: u4 = 0,
                    /// DPLL1 Lock Rise Interrupt Enable
                    DPLL1LCKR: u1,
                    /// DPLL1 Lock Fall Interrupt Enable
                    DPLL1LCKF: u1,
                    /// DPLL1 Lock Timeout Interrupt Enable
                    DPLL1LTO: u1,
                    /// DPLL1 Loop Divider Ratio Update Complete Interrupt Enable
                    DPLL1LDRTO: u1,
                    padding: u4 = 0,
                }),
                /// Interrupt Enable Set
                /// offset: 0x08
                INTENSET: mmio.Mmio(packed struct(u32) {
                    /// XOSC 0 Ready Interrupt Enable
                    XOSCRDY0: u1,
                    /// XOSC 1 Ready Interrupt Enable
                    XOSCRDY1: u1,
                    /// XOSC 0 Clock Failure Detector Interrupt Enable
                    XOSCFAIL0: u1,
                    /// XOSC 1 Clock Failure Detector Interrupt Enable
                    XOSCFAIL1: u1,
                    reserved8: u4 = 0,
                    /// DFLL Ready Interrupt Enable
                    DFLLRDY: u1,
                    /// DFLL Out Of Bounds Interrupt Enable
                    DFLLOOB: u1,
                    /// DFLL Lock Fine Interrupt Enable
                    DFLLLCKF: u1,
                    /// DFLL Lock Coarse Interrupt Enable
                    DFLLLCKC: u1,
                    /// DFLL Reference Clock Stopped Interrupt Enable
                    DFLLRCS: u1,
                    reserved16: u3 = 0,
                    /// DPLL0 Lock Rise Interrupt Enable
                    DPLL0LCKR: u1,
                    /// DPLL0 Lock Fall Interrupt Enable
                    DPLL0LCKF: u1,
                    /// DPLL0 Lock Timeout Interrupt Enable
                    DPLL0LTO: u1,
                    /// DPLL0 Loop Divider Ratio Update Complete Interrupt Enable
                    DPLL0LDRTO: u1,
                    reserved24: u4 = 0,
                    /// DPLL1 Lock Rise Interrupt Enable
                    DPLL1LCKR: u1,
                    /// DPLL1 Lock Fall Interrupt Enable
                    DPLL1LCKF: u1,
                    /// DPLL1 Lock Timeout Interrupt Enable
                    DPLL1LTO: u1,
                    /// DPLL1 Loop Divider Ratio Update Complete Interrupt Enable
                    DPLL1LDRTO: u1,
                    padding: u4 = 0,
                }),
                /// Interrupt Flag Status and Clear
                /// offset: 0x0c
                INTFLAG: mmio.Mmio(packed struct(u32) {
                    /// XOSC 0 Ready
                    XOSCRDY0: u1,
                    /// XOSC 1 Ready
                    XOSCRDY1: u1,
                    /// XOSC 0 Clock Failure Detector
                    XOSCFAIL0: u1,
                    /// XOSC 1 Clock Failure Detector
                    XOSCFAIL1: u1,
                    reserved8: u4 = 0,
                    /// DFLL Ready
                    DFLLRDY: u1,
                    /// DFLL Out Of Bounds
                    DFLLOOB: u1,
                    /// DFLL Lock Fine
                    DFLLLCKF: u1,
                    /// DFLL Lock Coarse
                    DFLLLCKC: u1,
                    /// DFLL Reference Clock Stopped
                    DFLLRCS: u1,
                    reserved16: u3 = 0,
                    /// DPLL0 Lock Rise
                    DPLL0LCKR: u1,
                    /// DPLL0 Lock Fall
                    DPLL0LCKF: u1,
                    /// DPLL0 Lock Timeout
                    DPLL0LTO: u1,
                    /// DPLL0 Loop Divider Ratio Update Complete
                    DPLL0LDRTO: u1,
                    reserved24: u4 = 0,
                    /// DPLL1 Lock Rise
                    DPLL1LCKR: u1,
                    /// DPLL1 Lock Fall
                    DPLL1LCKF: u1,
                    /// DPLL1 Lock Timeout
                    DPLL1LTO: u1,
                    /// DPLL1 Loop Divider Ratio Update Complete
                    DPLL1LDRTO: u1,
                    padding: u4 = 0,
                }),
                /// Status
                /// offset: 0x10
                STATUS: mmio.Mmio(packed struct(u32) {
                    /// XOSC 0 Ready
                    XOSCRDY0: u1,
                    /// XOSC 1 Ready
                    XOSCRDY1: u1,
                    /// XOSC 0 Clock Failure Detector
                    XOSCFAIL0: u1,
                    /// XOSC 1 Clock Failure Detector
                    XOSCFAIL1: u1,
                    /// XOSC 0 Clock Switch
                    XOSCCKSW0: u1,
                    /// XOSC 1 Clock Switch
                    XOSCCKSW1: u1,
                    reserved8: u2 = 0,
                    /// DFLL Ready
                    DFLLRDY: u1,
                    /// DFLL Out Of Bounds
                    DFLLOOB: u1,
                    /// DFLL Lock Fine
                    DFLLLCKF: u1,
                    /// DFLL Lock Coarse
                    DFLLLCKC: u1,
                    /// DFLL Reference Clock Stopped
                    DFLLRCS: u1,
                    reserved16: u3 = 0,
                    /// DPLL0 Lock Rise
                    DPLL0LCKR: u1,
                    /// DPLL0 Lock Fall
                    DPLL0LCKF: u1,
                    /// DPLL0 Timeout
                    DPLL0TO: u1,
                    /// DPLL0 Loop Divider Ratio Update Complete
                    DPLL0LDRTO: u1,
                    reserved24: u4 = 0,
                    /// DPLL1 Lock Rise
                    DPLL1LCKR: u1,
                    /// DPLL1 Lock Fall
                    DPLL1LCKF: u1,
                    /// DPLL1 Timeout
                    DPLL1TO: u1,
                    /// DPLL1 Loop Divider Ratio Update Complete
                    DPLL1LDRTO: u1,
                    padding: u4 = 0,
                }),
                /// External Multipurpose Crystal Oscillator Control
                /// offset: 0x14
                XOSCCTRL: [2]mmio.Mmio(packed struct(u32) {
                    reserved1: u1 = 0,
                    /// Oscillator Enable
                    ENABLE: u1,
                    /// Crystal Oscillator Enable
                    XTALEN: u1,
                    reserved6: u3 = 0,
                    /// Run in Standby
                    RUNSTDBY: u1,
                    /// On Demand Control
                    ONDEMAND: u1,
                    /// Low Buffer Gain Enable
                    LOWBUFGAIN: u1,
                    /// Oscillator Current Reference
                    IPTAT: u2,
                    /// Oscillator Current Multiplier
                    IMULT: u4,
                    /// Automatic Loop Control Enable
                    ENALC: u1,
                    /// Clock Failure Detector Enable
                    CFDEN: u1,
                    /// Xosc Clock Switch Enable
                    SWBEN: u1,
                    reserved20: u2 = 0,
                    /// Start-Up Time
                    STARTUP: OSCCTRL_XOSCCTRL__STARTUP,
                    /// Clock Failure Detector Prescaler
                    CFDPRESC: OSCCTRL_XOSCCTRL__CFDPRESC,
                    padding: u4 = 0,
                }),
                /// DFLL48M Control A
                /// offset: 0x1c
                DFLLCTRLA: mmio.Mmio(packed struct(u8) {
                    reserved1: u1 = 0,
                    /// DFLL Enable
                    ENABLE: u1,
                    reserved6: u4 = 0,
                    /// Run in Standby
                    RUNSTDBY: u1,
                    /// On Demand Control
                    ONDEMAND: u1,
                }),
                /// offset: 0x1d
                reserved32: [3]u8,
                /// DFLL48M Control B
                /// offset: 0x20
                DFLLCTRLB: mmio.Mmio(packed struct(u8) {
                    /// Operating Mode Selection
                    MODE: u1,
                    /// Stable DFLL Frequency
                    STABLE: u1,
                    /// Lose Lock After Wake
                    LLAW: u1,
                    /// USB Clock Recovery Mode
                    USBCRM: u1,
                    /// Chill Cycle Disable
                    CCDIS: u1,
                    /// Quick Lock Disable
                    QLDIS: u1,
                    /// Bypass Coarse Lock
                    BPLCKC: u1,
                    /// Wait Lock
                    WAITLOCK: u1,
                }),
                /// offset: 0x21
                reserved36: [3]u8,
                /// DFLL48M Value
                /// offset: 0x24
                DFLLVAL: mmio.Mmio(packed struct(u32) {
                    /// Fine Value
                    FINE: u8,
                    reserved10: u2 = 0,
                    /// Coarse Value
                    COARSE: u6,
                    /// Multiplication Ratio Difference
                    DIFF: u16,
                }),
                /// DFLL48M Multiplier
                /// offset: 0x28
                DFLLMUL: mmio.Mmio(packed struct(u32) {
                    /// DFLL Multiply Factor
                    MUL: u16,
                    /// Fine Maximum Step
                    FSTEP: u8,
                    reserved26: u2 = 0,
                    /// Coarse Maximum Step
                    CSTEP: u6,
                }),
                /// DFLL48M Synchronization
                /// offset: 0x2c
                DFLLSYNC: mmio.Mmio(packed struct(u8) {
                    reserved1: u1 = 0,
                    /// ENABLE Synchronization Busy
                    ENABLE: u1,
                    /// DFLLCTRLB Synchronization Busy
                    DFLLCTRLB: u1,
                    /// DFLLVAL Synchronization Busy
                    DFLLVAL: u1,
                    /// DFLLMUL Synchronization Busy
                    DFLLMUL: u1,
                    padding: u3 = 0,
                }),
                /// offset: 0x2d
                reserved48: [3]u8,
                /// offset: 0x30
                DPLL: [2]DPLL,
            };
        };

        pub const PAC = extern struct {
            pub const PAC_WRCTRL__KEY = enum(u2) {
                /// No action
                OFF = 0x0,
                /// Clear protection
                CLR = 0x1,
                /// Set protection
                SET = 0x2,
                /// Set and lock protection
                SETLCK = 0x3,
            };

            /// Write control
            /// offset: 0x00
            WRCTRL: mmio.Mmio(packed struct(u32) {
                /// Peripheral identifier
                PERID: u16,
                /// Peripheral access control key
                KEY: PAC_WRCTRL__KEY,
                padding: u8 = 0,
            }),
            /// Event control
            /// offset: 0x04
            EVCTRL: mmio.Mmio(packed struct(u8) {
                /// Peripheral acess error event output
                ERREO: u1,
                padding: u7 = 0,
            }),
            /// offset: 0x05
            reserved8: [3]u8,
            /// Interrupt enable clear
            /// offset: 0x08
            INTENCLR: mmio.Mmio(packed struct(u8) {
                /// Peripheral access error interrupt disable
                ERR: u1,
                padding: u7 = 0,
            }),
            /// Interrupt enable set
            /// offset: 0x09
            INTENSET: mmio.Mmio(packed struct(u8) {
                /// Peripheral access error interrupt enable
                ERR: u1,
                padding: u7 = 0,
            }),
            /// offset: 0x0a
            reserved16: [6]u8,
            /// Bridge interrupt flag status
            /// offset: 0x10
            INTFLAGAHB: mmio.Mmio(packed struct(u32) {
                /// FLASH
                FLASH_: u1,
                /// FLASH_ALT
                FLASH_ALT_: u1,
                /// SEEPROM
                SEEPROM_: u1,
                /// RAMCM4S
                RAMCM4S_: u1,
                /// RAMPPPDSU
                RAMPPPDSU_: u1,
                /// RAMDMAWR
                RAMDMAWR_: u1,
                /// RAMDMACICM
                RAMDMACICM_: u1,
                /// HPB0
                HPB0_: u1,
                /// HPB1
                HPB1_: u1,
                /// HPB2
                HPB2_: u1,
                /// HPB3
                HPB3_: u1,
                /// PUKCC
                PUKCC_: u1,
                /// SDHC0
                SDHC0_: u1,
                /// SDHC1
                SDHC1_: u1,
                /// QSPI
                QSPI_: u1,
                padding: u17 = 0,
            }),
            /// Peripheral interrupt flag status - Bridge A
            /// offset: 0x14
            INTFLAGA: mmio.Mmio(packed struct(u32) {
                /// PAC
                PAC_: u1,
                /// PM
                PM_: u1,
                /// MCLK
                MCLK_: u1,
                /// RSTC
                RSTC_: u1,
                /// OSCCTRL
                OSCCTRL_: u1,
                /// OSC32KCTRL
                OSC32KCTRL_: u1,
                /// SUPC
                SUPC_: u1,
                /// GCLK
                GCLK_: u1,
                /// WDT
                WDT_: u1,
                /// RTC
                RTC_: u1,
                /// EIC
                EIC_: u1,
                /// FREQM
                FREQM_: u1,
                /// SERCOM0
                SERCOM0_: u1,
                /// SERCOM1
                SERCOM1_: u1,
                /// TC0
                TC0_: u1,
                /// TC1
                TC1_: u1,
                padding: u16 = 0,
            }),
            /// Peripheral interrupt flag status - Bridge B
            /// offset: 0x18
            INTFLAGB: mmio.Mmio(packed struct(u32) {
                /// USB
                USB_: u1,
                /// DSU
                DSU_: u1,
                /// NVMCTRL
                NVMCTRL_: u1,
                /// CMCC
                CMCC_: u1,
                /// PORT
                PORT_: u1,
                /// DMAC
                DMAC_: u1,
                reserved7: u1 = 0,
                /// EVSYS
                EVSYS_: u1,
                reserved9: u1 = 0,
                /// SERCOM2
                SERCOM2_: u1,
                /// SERCOM3
                SERCOM3_: u1,
                /// TCC0
                TCC0_: u1,
                /// TCC1
                TCC1_: u1,
                /// TC2
                TC2_: u1,
                /// TC3
                TC3_: u1,
                reserved16: u1 = 0,
                /// RAMECC
                RAMECC_: u1,
                padding: u15 = 0,
            }),
            /// Peripheral interrupt flag status - Bridge C
            /// offset: 0x1c
            INTFLAGC: mmio.Mmio(packed struct(u32) {
                reserved3: u3 = 0,
                /// TCC2
                TCC2_: u1,
                /// TCC3
                TCC3_: u1,
                /// TC4
                TC4_: u1,
                /// TC5
                TC5_: u1,
                /// PDEC
                PDEC_: u1,
                /// AC
                AC_: u1,
                /// AES
                AES_: u1,
                /// TRNG
                TRNG_: u1,
                /// ICM
                ICM_: u1,
                /// PUKCC
                PUKCC_: u1,
                /// QSPI
                QSPI_: u1,
                /// CCL
                CCL_: u1,
                padding: u17 = 0,
            }),
            /// Peripheral interrupt flag status - Bridge D
            /// offset: 0x20
            INTFLAGD: mmio.Mmio(packed struct(u32) {
                /// SERCOM4
                SERCOM4_: u1,
                /// SERCOM5
                SERCOM5_: u1,
                /// SERCOM6
                SERCOM6_: u1,
                /// SERCOM7
                SERCOM7_: u1,
                /// TCC4
                TCC4_: u1,
                /// TC6
                TC6_: u1,
                /// TC7
                TC7_: u1,
                /// ADC0
                ADC0_: u1,
                /// ADC1
                ADC1_: u1,
                /// DAC
                DAC_: u1,
                /// I2S
                I2S_: u1,
                /// PCC
                PCC_: u1,
                padding: u20 = 0,
            }),
            /// offset: 0x24
            reserved52: [16]u8,
            /// Peripheral write protection status - Bridge A
            /// offset: 0x34
            STATUSA: mmio.Mmio(packed struct(u32) {
                /// PAC APB Protect Enable
                PAC_: u1,
                /// PM APB Protect Enable
                PM_: u1,
                /// MCLK APB Protect Enable
                MCLK_: u1,
                /// RSTC APB Protect Enable
                RSTC_: u1,
                /// OSCCTRL APB Protect Enable
                OSCCTRL_: u1,
                /// OSC32KCTRL APB Protect Enable
                OSC32KCTRL_: u1,
                /// SUPC APB Protect Enable
                SUPC_: u1,
                /// GCLK APB Protect Enable
                GCLK_: u1,
                /// WDT APB Protect Enable
                WDT_: u1,
                /// RTC APB Protect Enable
                RTC_: u1,
                /// EIC APB Protect Enable
                EIC_: u1,
                /// FREQM APB Protect Enable
                FREQM_: u1,
                /// SERCOM0 APB Protect Enable
                SERCOM0_: u1,
                /// SERCOM1 APB Protect Enable
                SERCOM1_: u1,
                /// TC0 APB Protect Enable
                TC0_: u1,
                /// TC1 APB Protect Enable
                TC1_: u1,
                padding: u16 = 0,
            }),
            /// Peripheral write protection status - Bridge B
            /// offset: 0x38
            STATUSB: mmio.Mmio(packed struct(u32) {
                /// USB APB Protect Enable
                USB_: u1,
                /// DSU APB Protect Enable
                DSU_: u1,
                /// NVMCTRL APB Protect Enable
                NVMCTRL_: u1,
                /// CMCC APB Protect Enable
                CMCC_: u1,
                /// PORT APB Protect Enable
                PORT_: u1,
                /// DMAC APB Protect Enable
                DMAC_: u1,
                reserved7: u1 = 0,
                /// EVSYS APB Protect Enable
                EVSYS_: u1,
                reserved9: u1 = 0,
                /// SERCOM2 APB Protect Enable
                SERCOM2_: u1,
                /// SERCOM3 APB Protect Enable
                SERCOM3_: u1,
                /// TCC0 APB Protect Enable
                TCC0_: u1,
                /// TCC1 APB Protect Enable
                TCC1_: u1,
                /// TC2 APB Protect Enable
                TC2_: u1,
                /// TC3 APB Protect Enable
                TC3_: u1,
                reserved16: u1 = 0,
                /// RAMECC APB Protect Enable
                RAMECC_: u1,
                padding: u15 = 0,
            }),
            /// Peripheral write protection status - Bridge C
            /// offset: 0x3c
            STATUSC: mmio.Mmio(packed struct(u32) {
                reserved3: u3 = 0,
                /// TCC2 APB Protect Enable
                TCC2_: u1,
                /// TCC3 APB Protect Enable
                TCC3_: u1,
                /// TC4 APB Protect Enable
                TC4_: u1,
                /// TC5 APB Protect Enable
                TC5_: u1,
                /// PDEC APB Protect Enable
                PDEC_: u1,
                /// AC APB Protect Enable
                AC_: u1,
                /// AES APB Protect Enable
                AES_: u1,
                /// TRNG APB Protect Enable
                TRNG_: u1,
                /// ICM APB Protect Enable
                ICM_: u1,
                /// PUKCC APB Protect Enable
                PUKCC_: u1,
                /// QSPI APB Protect Enable
                QSPI_: u1,
                /// CCL APB Protect Enable
                CCL_: u1,
                padding: u17 = 0,
            }),
            /// Peripheral write protection status - Bridge D
            /// offset: 0x40
            STATUSD: mmio.Mmio(packed struct(u32) {
                /// SERCOM4 APB Protect Enable
                SERCOM4_: u1,
                /// SERCOM5 APB Protect Enable
                SERCOM5_: u1,
                /// SERCOM6 APB Protect Enable
                SERCOM6_: u1,
                /// SERCOM7 APB Protect Enable
                SERCOM7_: u1,
                /// TCC4 APB Protect Enable
                TCC4_: u1,
                /// TC6 APB Protect Enable
                TC6_: u1,
                /// TC7 APB Protect Enable
                TC7_: u1,
                /// ADC0 APB Protect Enable
                ADC0_: u1,
                /// ADC1 APB Protect Enable
                ADC1_: u1,
                /// DAC APB Protect Enable
                DAC_: u1,
                /// I2S APB Protect Enable
                I2S_: u1,
                /// PCC APB Protect Enable
                PCC_: u1,
                padding: u20 = 0,
            }),
        };

        pub const PCC = extern struct {
            pub const PCC_MR__DSIZE = enum(u2) {
                /// 1 data is read in the PCC_RHR
                @"1DATA" = 0x0,
                /// 2 data is read in the PCC_RHR
                @"2DATA" = 0x1,
                /// 4 data are read in the PCC_RHR (only for 8 bits data size, ISIZE = 0)
                @"4DATA" = 0x2,
                _,
            };

            pub const PCC_MR__ISIZE = enum(u2) {
                /// Input data bus size is 8 bits
                @"8BITS" = 0x0,
                /// Input data bus size is 10 bits
                @"10BITS" = 0x1,
                /// Input data bus size is 12 bits
                @"12BITS" = 0x2,
                /// Input data bus size is 14 bits
                @"14BITS" = 0x3,
            };

            pub const PCC_WPMR__WPKEY = enum(u23) {
                /// Write Protection Key
                PASSWD = 0x504343,
                _,
            };

            /// Mode Register
            /// offset: 0x00
            MR: mmio.Mmio(packed struct(u32) {
                /// Parallel Capture Enable
                PCEN: u1,
                reserved4: u3 = 0,
                /// Data size
                DSIZE: PCC_MR__DSIZE,
                reserved8: u2 = 0,
                /// Scale data
                SCALE: u1,
                /// Always Sampling
                ALWYS: u1,
                /// Half Sampling
                HALFS: u1,
                /// First sample
                FRSTS: u1,
                reserved16: u4 = 0,
                /// Input Data Size
                ISIZE: PCC_MR__ISIZE,
                reserved30: u11 = 0,
                /// Clear If Disabled
                CID: u2,
            }),
            /// Interrupt Enable Register
            /// offset: 0x04
            IER: mmio.Mmio(packed struct(u32) {
                /// Data Ready Interrupt Enable
                DRDY: u1,
                /// Overrun Error Interrupt Enable
                OVRE: u1,
                padding: u30 = 0,
            }),
            /// Interrupt Disable Register
            /// offset: 0x08
            IDR: mmio.Mmio(packed struct(u32) {
                /// Data Ready Interrupt Disable
                DRDY: u1,
                /// Overrun Error Interrupt Disable
                OVRE: u1,
                padding: u30 = 0,
            }),
            /// Interrupt Mask Register
            /// offset: 0x0c
            IMR: mmio.Mmio(packed struct(u32) {
                /// Data Ready Interrupt Mask
                DRDY: u1,
                /// Overrun Error Interrupt Mask
                OVRE: u1,
                padding: u30 = 0,
            }),
            /// Interrupt Status Register
            /// offset: 0x10
            ISR: mmio.Mmio(packed struct(u32) {
                /// Data Ready Interrupt Status
                DRDY: u1,
                /// Overrun Error Interrupt Status
                OVRE: u1,
                padding: u30 = 0,
            }),
            /// Reception Holding Register
            /// offset: 0x14
            RHR: mmio.Mmio(packed struct(u32) {
                /// Reception Data
                RDATA: u32,
            }),
            /// offset: 0x18
            reserved224: [200]u8,
            /// Write Protection Mode Register
            /// offset: 0xe0
            WPMR: mmio.Mmio(packed struct(u32) {
                /// Write Protection Enable
                WPEN: u1,
                reserved8: u7 = 0,
                /// Write Protection Key
                WPKEY: PCC_WPMR__WPKEY,
            }),
            /// Write Protection Status Register
            /// offset: 0xe4
            WPSR: mmio.Mmio(packed struct(u32) {
                /// Write Protection Violation Source
                WPVS: u1,
                reserved8: u7 = 0,
                /// Write Protection Violation Status
                WPVSRC: u16,
                padding: u8 = 0,
            }),
        };

        pub const PDEC = extern struct {
            pub const PDEC_CTRLA__CONF = enum(u3) {
                /// Quadrature decoder direction
                X4 = 0x0,
                /// Secure Quadrature decoder direction
                X4S = 0x1,
                /// Decoder direction
                X2 = 0x2,
                /// Secure decoder direction
                X2S = 0x3,
                /// Auto correction mode
                AUTOC = 0x4,
                _,
            };

            pub const PDEC_CTRLA__MODE = enum(u2) {
                /// QDEC operating mode
                QDEC = 0x0,
                /// HALL operating mode
                HALL = 0x1,
                /// COUNTER operating mode
                COUNTER = 0x2,
                _,
            };

            pub const PDEC_CTRLBCLR__CMD = enum(u3) {
                /// No action
                NONE = 0x0,
                /// Force a counter restart or retrigger
                RETRIGGER = 0x1,
                /// Force update of double buffered registers
                UPDATE = 0x2,
                /// Force a read synchronization of COUNT
                READSYNC = 0x3,
                /// Start QDEC/HALL
                START = 0x4,
                /// Stop QDEC/HALL
                STOP = 0x5,
                _,
            };

            pub const PDEC_CTRLBSET__CMD = enum(u3) {
                /// No action
                NONE = 0x0,
                /// Force a counter restart or retrigger
                RETRIGGER = 0x1,
                /// Force update of double buffered registers
                UPDATE = 0x2,
                /// Force a read synchronization of COUNT
                READSYNC = 0x3,
                /// Start QDEC/HALL
                START = 0x4,
                /// Stop QDEC/HALL
                STOP = 0x5,
                _,
            };

            pub const PDEC_EVCTRL__EVACT = enum(u2) {
                /// Event action disabled
                OFF = 0x0,
                /// Start, restart or retrigger on event
                RETRIGGER = 0x1,
                /// Count on event
                COUNT = 0x2,
                _,
            };

            pub const PDEC_PRESCBUF__PRESCBUF = enum(u4) {
                /// No division
                DIV1 = 0x0,
                /// Divide by 2
                DIV2 = 0x1,
                /// Divide by 4
                DIV4 = 0x2,
                /// Divide by 8
                DIV8 = 0x3,
                /// Divide by 16
                DIV16 = 0x4,
                /// Divide by 32
                DIV32 = 0x5,
                /// Divide by 64
                DIV64 = 0x6,
                /// Divide by 128
                DIV128 = 0x7,
                /// Divide by 256
                DIV256 = 0x8,
                /// Divide by 512
                DIV512 = 0x9,
                /// Divide by 1024
                DIV1024 = 0xa,
                _,
            };

            pub const PDEC_PRESC__PRESC = enum(u4) {
                /// No division
                DIV1 = 0x0,
                /// Divide by 2
                DIV2 = 0x1,
                /// Divide by 4
                DIV4 = 0x2,
                /// Divide by 8
                DIV8 = 0x3,
                /// Divide by 16
                DIV16 = 0x4,
                /// Divide by 32
                DIV32 = 0x5,
                /// Divide by 64
                DIV64 = 0x6,
                /// Divide by 128
                DIV128 = 0x7,
                /// Divide by 256
                DIV256 = 0x8,
                /// Divide by 512
                DIV512 = 0x9,
                /// Divide by 1024
                DIV1024 = 0xa,
                _,
            };

            /// Control A
            /// offset: 0x00
            CTRLA: mmio.Mmio(packed struct(u32) {
                /// Software Reset
                SWRST: u1,
                /// Enable
                ENABLE: u1,
                /// Operation Mode
                MODE: PDEC_CTRLA__MODE,
                reserved6: u2 = 0,
                /// Run in Standby
                RUNSTDBY: u1,
                reserved8: u1 = 0,
                /// PDEC Configuration
                CONF: PDEC_CTRLA__CONF,
                /// Auto Lock
                ALOCK: u1,
                reserved14: u2 = 0,
                /// PDEC Phase A and B Swap
                SWAP: u1,
                /// Period Enable
                PEREN: u1,
                /// PDEC Input From Pin 0 Enable
                PINEN0: u1,
                /// PDEC Input From Pin 1 Enable
                PINEN1: u1,
                /// PDEC Input From Pin 2 Enable
                PINEN2: u1,
                reserved20: u1 = 0,
                /// IO Pin 0 Invert Enable
                PINVEN0: u1,
                /// IO Pin 1 Invert Enable
                PINVEN1: u1,
                /// IO Pin 2 Invert Enable
                PINVEN2: u1,
                reserved24: u1 = 0,
                /// Angular Counter Length
                ANGULAR: u3,
                reserved28: u1 = 0,
                /// Maximum Consecutive Missing Pulses
                MAXCMP: u4,
            }),
            /// Control B Clear
            /// offset: 0x04
            CTRLBCLR: mmio.Mmio(packed struct(u8) {
                reserved1: u1 = 0,
                /// Lock Update
                LUPD: u1,
                reserved5: u3 = 0,
                /// Command
                CMD: PDEC_CTRLBCLR__CMD,
            }),
            /// Control B Set
            /// offset: 0x05
            CTRLBSET: mmio.Mmio(packed struct(u8) {
                reserved1: u1 = 0,
                /// Lock Update
                LUPD: u1,
                reserved5: u3 = 0,
                /// Command
                CMD: PDEC_CTRLBSET__CMD,
            }),
            /// Event Control
            /// offset: 0x06
            EVCTRL: mmio.Mmio(packed struct(u16) {
                /// Event Action
                EVACT: PDEC_EVCTRL__EVACT,
                /// Inverted Event Input Enable
                EVINV: u3,
                /// Event Input Enable
                EVEI: u3,
                /// Overflow/Underflow Output Event Enable
                OVFEO: u1,
                /// Error Output Event Enable
                ERREO: u1,
                /// Direction Output Event Enable
                DIREO: u1,
                /// Velocity Output Event Enable
                VLCEO: u1,
                /// Match Channel 0 Event Output Enable
                MCEO0: u1,
                /// Match Channel 1 Event Output Enable
                MCEO1: u1,
                padding: u2 = 0,
            }),
            /// Interrupt Enable Clear
            /// offset: 0x08
            INTENCLR: mmio.Mmio(packed struct(u8) {
                /// Overflow/Underflow Interrupt Disable
                OVF: u1,
                /// Error Interrupt Disable
                ERR: u1,
                /// Direction Interrupt Disable
                DIR: u1,
                /// Velocity Interrupt Disable
                VLC: u1,
                /// Channel 0 Compare Match Disable
                MC0: u1,
                /// Channel 1 Compare Match Disable
                MC1: u1,
                padding: u2 = 0,
            }),
            /// Interrupt Enable Set
            /// offset: 0x09
            INTENSET: mmio.Mmio(packed struct(u8) {
                /// Overflow/Underflow Interrupt Enable
                OVF: u1,
                /// Error Interrupt Enable
                ERR: u1,
                /// Direction Interrupt Enable
                DIR: u1,
                /// Velocity Interrupt Enable
                VLC: u1,
                /// Channel 0 Compare Match Enable
                MC0: u1,
                /// Channel 1 Compare Match Enable
                MC1: u1,
                padding: u2 = 0,
            }),
            /// Interrupt Flag Status and Clear
            /// offset: 0x0a
            INTFLAG: mmio.Mmio(packed struct(u8) {
                /// Overflow/Underflow
                OVF: u1,
                /// Error
                ERR: u1,
                /// Direction Change
                DIR: u1,
                /// Velocity
                VLC: u1,
                /// Channel 0 Compare Match
                MC0: u1,
                /// Channel 1 Compare Match
                MC1: u1,
                padding: u2 = 0,
            }),
            /// offset: 0x0b
            reserved12: [1]u8,
            /// Status
            /// offset: 0x0c
            STATUS: mmio.Mmio(packed struct(u16) {
                /// Quadrature Error Flag
                QERR: u1,
                /// Index Error Flag
                IDXERR: u1,
                /// Missing Pulse Error flag
                MPERR: u1,
                reserved4: u1 = 0,
                /// Window Error Flag
                WINERR: u1,
                /// Hall Error Flag
                HERR: u1,
                /// Stop
                STOP: u1,
                /// Direction Status Flag
                DIR: u1,
                /// Prescaler Buffer Valid
                PRESCBUFV: u1,
                /// Filter Buffer Valid
                FILTERBUFV: u1,
                reserved12: u2 = 0,
                /// Compare Channel 0 Buffer Valid
                CCBUFV0: u1,
                /// Compare Channel 1 Buffer Valid
                CCBUFV1: u1,
                padding: u2 = 0,
            }),
            /// offset: 0x0e
            reserved15: [1]u8,
            /// Debug Control
            /// offset: 0x0f
            DBGCTRL: mmio.Mmio(packed struct(u8) {
                /// Debug Run Mode
                DBGRUN: u1,
                padding: u7 = 0,
            }),
            /// Synchronization Status
            /// offset: 0x10
            SYNCBUSY: mmio.Mmio(packed struct(u32) {
                /// Software Reset Synchronization Busy
                SWRST: u1,
                /// Enable Synchronization Busy
                ENABLE: u1,
                /// Control B Synchronization Busy
                CTRLB: u1,
                /// Status Synchronization Busy
                STATUS: u1,
                /// Prescaler Synchronization Busy
                PRESC: u1,
                /// Filter Synchronization Busy
                FILTER: u1,
                /// Count Synchronization Busy
                COUNT: u1,
                /// Compare Channel 0 Synchronization Busy
                CC0: u1,
                /// Compare Channel 1 Synchronization Busy
                CC1: u1,
                padding: u23 = 0,
            }),
            /// Prescaler Value
            /// offset: 0x14
            PRESC: mmio.Mmio(packed struct(u8) {
                /// Prescaler Value
                PRESC: PDEC_PRESC__PRESC,
                padding: u4 = 0,
            }),
            /// Filter Value
            /// offset: 0x15
            FILTER: mmio.Mmio(packed struct(u8) {
                /// Filter Value
                FILTER: u8,
            }),
            /// offset: 0x16
            reserved24: [2]u8,
            /// Prescaler Buffer Value
            /// offset: 0x18
            PRESCBUF: mmio.Mmio(packed struct(u8) {
                /// Prescaler Buffer Value
                PRESCBUF: PDEC_PRESCBUF__PRESCBUF,
                padding: u4 = 0,
            }),
            /// Filter Buffer Value
            /// offset: 0x19
            FILTERBUF: mmio.Mmio(packed struct(u8) {
                /// Filter Buffer Value
                FILTERBUF: u8,
            }),
            /// offset: 0x1a
            reserved28: [2]u8,
            /// Counter Value
            /// offset: 0x1c
            COUNT: mmio.Mmio(packed struct(u32) {
                /// Counter Value
                COUNT: u16,
                padding: u16 = 0,
            }),
            /// Channel n Compare Value
            /// offset: 0x20
            CC: [2]mmio.Mmio(packed struct(u32) {
                /// Channel Compare Value
                CC: u16,
                padding: u16 = 0,
            }),
            /// offset: 0x28
            reserved48: [8]u8,
            /// Channel Compare Buffer Value
            /// offset: 0x30
            CCBUF: [2]mmio.Mmio(packed struct(u32) {
                /// Channel Compare Buffer Value
                CCBUF: u16,
                padding: u16 = 0,
            }),
        };

        pub const PM = extern struct {
            pub const PM_BKUPCFG__BRAMCFG = enum(u2) {
                /// All the backup RAM is retained
                RET = 0x0,
                /// Only the first 4Kbytes of the backup RAM is retained
                PARTIAL = 0x1,
                /// All the backup RAM is turned OFF
                OFF = 0x2,
                _,
            };

            pub const PM_HIBCFG__BRAMCFG = enum(u2) {
                /// All the backup RAM is retained
                RET = 0x0,
                /// Only the first 4Kbytes of the backup RAM is retained
                PARTIAL = 0x1,
                /// All the backup RAM is turned OFF
                OFF = 0x2,
                _,
            };

            pub const PM_HIBCFG__RAMCFG = enum(u2) {
                /// All the system RAM is retained
                RET = 0x0,
                /// Only the first 32Kbytes of the system RAM is retained
                PARTIAL = 0x1,
                /// All the system RAM is turned OFF
                OFF = 0x2,
                _,
            };

            pub const PM_SLEEPCFG__SLEEPMODE = enum(u3) {
                /// CPU, AHBx, and APBx clocks are OFF
                IDLE = 0x2,
                /// All Clocks are OFF
                STANDBY = 0x4,
                /// Backup domain is ON as well as some PDRAMs
                HIBERNATE = 0x5,
                /// Only Backup domain is powered ON
                BACKUP = 0x6,
                /// All power domains are powered OFF
                OFF = 0x7,
                _,
            };

            pub const PM_STDBYCFG__FASTWKUP = enum(u2) {
                /// Fast Wakeup is disabled
                NO = 0x0,
                /// Fast Wakeup is enabled on NVM
                NVM = 0x1,
                /// Fast Wakeup is enabled on the main voltage regulator (MAINVREG)
                MAINVREG = 0x2,
                /// Fast Wakeup is enabled on both NVM and MAINVREG
                BOTH = 0x3,
            };

            pub const PM_STDBYCFG__RAMCFG = enum(u2) {
                /// All the system RAM is retained
                RET = 0x0,
                /// Only the first 32Kbytes of the system RAM is retained
                PARTIAL = 0x1,
                /// All the system RAM is turned OFF
                OFF = 0x2,
                _,
            };

            /// Control A
            /// offset: 0x00
            CTRLA: mmio.Mmio(packed struct(u8) {
                reserved2: u2 = 0,
                /// I/O Retention
                IORET: u1,
                padding: u5 = 0,
            }),
            /// Sleep Configuration
            /// offset: 0x01
            SLEEPCFG: mmio.Mmio(packed struct(u8) {
                /// Sleep Mode
                SLEEPMODE: PM_SLEEPCFG__SLEEPMODE,
                padding: u5 = 0,
            }),
            /// offset: 0x02
            reserved4: [2]u8,
            /// Interrupt Enable Clear
            /// offset: 0x04
            INTENCLR: mmio.Mmio(packed struct(u8) {
                /// Sleep Mode Entry Ready Enable
                SLEEPRDY: u1,
                padding: u7 = 0,
            }),
            /// Interrupt Enable Set
            /// offset: 0x05
            INTENSET: mmio.Mmio(packed struct(u8) {
                /// Sleep Mode Entry Ready Enable
                SLEEPRDY: u1,
                padding: u7 = 0,
            }),
            /// Interrupt Flag Status and Clear
            /// offset: 0x06
            INTFLAG: mmio.Mmio(packed struct(u8) {
                /// Sleep Mode Entry Ready
                SLEEPRDY: u1,
                padding: u7 = 0,
            }),
            /// offset: 0x07
            reserved8: [1]u8,
            /// Standby Configuration
            /// offset: 0x08
            STDBYCFG: mmio.Mmio(packed struct(u8) {
                /// Ram Configuration
                RAMCFG: PM_STDBYCFG__RAMCFG,
                reserved4: u2 = 0,
                /// Fast Wakeup
                FASTWKUP: PM_STDBYCFG__FASTWKUP,
                padding: u2 = 0,
            }),
            /// Hibernate Configuration
            /// offset: 0x09
            HIBCFG: mmio.Mmio(packed struct(u8) {
                /// Ram Configuration
                RAMCFG: PM_HIBCFG__RAMCFG,
                /// Backup Ram Configuration
                BRAMCFG: PM_HIBCFG__BRAMCFG,
                padding: u4 = 0,
            }),
            /// Backup Configuration
            /// offset: 0x0a
            BKUPCFG: mmio.Mmio(packed struct(u8) {
                /// Ram Configuration
                BRAMCFG: PM_BKUPCFG__BRAMCFG,
                padding: u6 = 0,
            }),
            /// offset: 0x0b
            reserved18: [7]u8,
            /// Power Switch Acknowledge Delay
            /// offset: 0x12
            PWSAKDLY: mmio.Mmio(packed struct(u8) {
                /// Delay Value
                DLYVAL: u7,
                /// Ignore Acknowledge
                IGNACK: u1,
            }),
        };

        pub const PORT = struct {
            pub const PORT_EVCTRL__EVACT0 = enum(u2) {
                /// Event output to pin
                OUT = 0x0,
                /// Set output register of pin on event
                SET = 0x1,
                /// Clear output register of pin on event
                CLR = 0x2,
                /// Toggle output register of pin on event
                TGL = 0x3,
            };

            pub const PORT_PMUX__PMUXE = enum(u4) {
                /// Peripheral function A selected
                A = 0x0,
                /// Peripheral function B selected
                B = 0x1,
                /// Peripheral function C selected
                C = 0x2,
                /// Peripheral function D selected
                D = 0x3,
                /// Peripheral function E selected
                E = 0x4,
                /// Peripheral function F selected
                F = 0x5,
                /// Peripheral function G selected
                G = 0x6,
                /// Peripheral function H selected
                H = 0x7,
                /// Peripheral function I selected
                I = 0x8,
                /// Peripheral function J selected
                J = 0x9,
                /// Peripheral function K selected
                K = 0xa,
                /// Peripheral function L selected
                L = 0xb,
                /// Peripheral function M selected
                M = 0xc,
                /// Peripheral function N selected
                N = 0xd,
                _,
            };

            pub const PORT_PMUX__PMUXO = enum(u4) {
                /// Peripheral function A selected
                A = 0x0,
                /// Peripheral function B selected
                B = 0x1,
                /// Peripheral function C selected
                C = 0x2,
                /// Peripheral function D selected
                D = 0x3,
                /// Peripheral function E selected
                E = 0x4,
                /// Peripheral function F selected
                F = 0x5,
                /// Peripheral function G selected
                G = 0x6,
                /// Peripheral function H selected
                H = 0x7,
                /// Peripheral function I selected
                I = 0x8,
                /// Peripheral function J selected
                J = 0x9,
                /// Peripheral function K selected
                K = 0xa,
                /// Peripheral function L selected
                L = 0xb,
                /// Peripheral function M selected
                M = 0xc,
                /// Peripheral function N selected
                N = 0xd,
                _,
            };

            pub const GROUP = extern struct {
                /// Data Direction
                /// offset: 0x00
                DIR: mmio.Mmio(packed struct(u32) {
                    /// Port Data Direction
                    DIR: u32,
                }),
                /// Data Direction Clear
                /// offset: 0x04
                DIRCLR: mmio.Mmio(packed struct(u32) {
                    /// Port Data Direction Clear
                    DIRCLR: u32,
                }),
                /// Data Direction Set
                /// offset: 0x08
                DIRSET: mmio.Mmio(packed struct(u32) {
                    /// Port Data Direction Set
                    DIRSET: u32,
                }),
                /// Data Direction Toggle
                /// offset: 0x0c
                DIRTGL: mmio.Mmio(packed struct(u32) {
                    /// Port Data Direction Toggle
                    DIRTGL: u32,
                }),
                /// Data Output Value
                /// offset: 0x10
                OUT: mmio.Mmio(packed struct(u32) {
                    /// PORT Data Output Value
                    OUT: u32,
                }),
                /// Data Output Value Clear
                /// offset: 0x14
                OUTCLR: mmio.Mmio(packed struct(u32) {
                    /// PORT Data Output Value Clear
                    OUTCLR: u32,
                }),
                /// Data Output Value Set
                /// offset: 0x18
                OUTSET: mmio.Mmio(packed struct(u32) {
                    /// PORT Data Output Value Set
                    OUTSET: u32,
                }),
                /// Data Output Value Toggle
                /// offset: 0x1c
                OUTTGL: mmio.Mmio(packed struct(u32) {
                    /// PORT Data Output Value Toggle
                    OUTTGL: u32,
                }),
                /// Data Input Value
                /// offset: 0x20
                IN: mmio.Mmio(packed struct(u32) {
                    /// PORT Data Input Value
                    IN: u32,
                }),
                /// Control
                /// offset: 0x24
                CTRL: mmio.Mmio(packed struct(u32) {
                    /// Input Sampling Mode
                    SAMPLING: u32,
                }),
                /// Write Configuration
                /// offset: 0x28
                WRCONFIG: mmio.Mmio(packed struct(u32) {
                    /// Pin Mask for Multiple Pin Configuration
                    PINMASK: u16,
                    /// Peripheral Multiplexer Enable
                    PMUXEN: u1,
                    /// Input Enable
                    INEN: u1,
                    /// Pull Enable
                    PULLEN: u1,
                    reserved22: u3 = 0,
                    /// Output Driver Strength Selection
                    DRVSTR: u1,
                    reserved24: u1 = 0,
                    /// Peripheral Multiplexing
                    PMUX: u4,
                    /// Write PMUX
                    WRPMUX: u1,
                    reserved30: u1 = 0,
                    /// Write PINCFG
                    WRPINCFG: u1,
                    /// Half-Word Select
                    HWSEL: u1,
                }),
                /// Event Input Control
                /// offset: 0x2c
                EVCTRL: mmio.Mmio(packed struct(u32) {
                    /// PORT Event Pin Identifier 0
                    PID0: u5,
                    /// PORT Event Action 0
                    EVACT0: PORT_EVCTRL__EVACT0,
                    /// PORT Event Input Enable 0
                    PORTEI0: u1,
                    /// PORT Event Pin Identifier 1
                    PID1: u5,
                    /// PORT Event Action 1
                    EVACT1: u2,
                    /// PORT Event Input Enable 1
                    PORTEI1: u1,
                    /// PORT Event Pin Identifier 2
                    PID2: u5,
                    /// PORT Event Action 2
                    EVACT2: u2,
                    /// PORT Event Input Enable 2
                    PORTEI2: u1,
                    /// PORT Event Pin Identifier 3
                    PID3: u5,
                    /// PORT Event Action 3
                    EVACT3: u2,
                    /// PORT Event Input Enable 3
                    PORTEI3: u1,
                }),
                /// Peripheral Multiplexing
                /// offset: 0x30
                PMUX: [16]mmio.Mmio(packed struct(u8) {
                    /// Peripheral Multiplexing for Even-Numbered Pin
                    PMUXE: PORT_PMUX__PMUXE,
                    /// Peripheral Multiplexing for Odd-Numbered Pin
                    PMUXO: PORT_PMUX__PMUXO,
                }),
                /// Pin Configuration
                /// offset: 0x40
                PINCFG: [32]mmio.Mmio(packed struct(u8) {
                    /// Peripheral Multiplexer Enable
                    PMUXEN: u1,
                    /// Input Enable
                    INEN: u1,
                    /// Pull Enable
                    PULLEN: u1,
                    reserved6: u3 = 0,
                    /// Output Driver Strength Selection
                    DRVSTR: u1,
                    padding: u1 = 0,
                }),
                padding: [32]u8,
            };

            /// Port Module
            pub const PORT = extern struct {
                /// offset: 0x00
                GROUP: [4]GROUP,
            };
        };

        pub const PUKCC = struct {};

        pub const QSPI = extern struct {
            pub const QSPI_CTRLB__CSMODE = enum(u2) {
                /// The chip select is deasserted if TD has not been reloaded before the end of the current transfer.
                NORELOAD = 0x0,
                /// The chip select is deasserted when the bit LASTXFER is written at 1 and the character written in TD has been transferred.
                LASTXFER = 0x1,
                /// The chip select is deasserted systematically after each transfer.
                SYSTEMATICALLY = 0x2,
                _,
            };

            pub const QSPI_CTRLB__DATALEN = enum(u4) {
                /// 8-bits transfer
                @"8BITS" = 0x0,
                /// 9 bits transfer
                @"9BITS" = 0x1,
                /// 10-bits transfer
                @"10BITS" = 0x2,
                /// 11-bits transfer
                @"11BITS" = 0x3,
                /// 12-bits transfer
                @"12BITS" = 0x4,
                /// 13-bits transfer
                @"13BITS" = 0x5,
                /// 14-bits transfer
                @"14BITS" = 0x6,
                /// 15-bits transfer
                @"15BITS" = 0x7,
                /// 16-bits transfer
                @"16BITS" = 0x8,
                _,
            };

            pub const QSPI_CTRLB__LOOPEN = enum(u1) {
                /// Local Loopback is disabled
                DISABLED = 0x0,
                /// Local Loopback is enabled
                ENABLED = 0x1,
            };

            pub const QSPI_CTRLB__MODE = enum(u1) {
                /// SPI operating mode
                SPI = 0x0,
                /// Serial Memory operating mode
                MEMORY = 0x1,
            };

            pub const QSPI_INSTRFRAME__ADDRLEN = enum(u1) {
                /// 24-bits address length
                @"24BITS" = 0x0,
                /// 32-bits address length
                @"32BITS" = 0x1,
            };

            pub const QSPI_INSTRFRAME__OPTCODELEN = enum(u2) {
                /// 1-bit length option code
                @"1BIT" = 0x0,
                /// 2-bits length option code
                @"2BITS" = 0x1,
                /// 4-bits length option code
                @"4BITS" = 0x2,
                /// 8-bits length option code
                @"8BITS" = 0x3,
            };

            pub const QSPI_INSTRFRAME__TFRTYPE = enum(u2) {
                /// Read transfer from the serial memory.Scrambling is not performed.Read at random location (fetch) in the serial flash memory is not possible.
                READ = 0x0,
                /// Read data transfer from the serial memory.If enabled, scrambling is performed.Read at random location (fetch) in the serial flash memory is possible.
                READMEMORY = 0x1,
                /// Write transfer into the serial memory.Scrambling is not performed.
                WRITE = 0x2,
                /// Write data transfer into the serial memory.If enabled, scrambling is performed.
                WRITEMEMORY = 0x3,
            };

            pub const QSPI_INSTRFRAME__WIDTH = enum(u3) {
                /// Instruction: Single-bit SPI / Address-Option: Single-bit SPI / Data: Single-bit SPI
                SINGLE_BIT_SPI = 0x0,
                /// Instruction: Single-bit SPI / Address-Option: Single-bit SPI / Data: Dual SPI
                DUAL_OUTPUT = 0x1,
                /// Instruction: Single-bit SPI / Address-Option: Single-bit SPI / Data: Quad SPI
                QUAD_OUTPUT = 0x2,
                /// Instruction: Single-bit SPI / Address-Option: Dual SPI / Data: Dual SPI
                DUAL_IO = 0x3,
                /// Instruction: Single-bit SPI / Address-Option: Quad SPI / Data: Quad SPI
                QUAD_IO = 0x4,
                /// Instruction: Dual SPI / Address-Option: Dual SPI / Data: Dual SPI
                DUAL_CMD = 0x5,
                /// Instruction: Quad SPI / Address-Option: Quad SPI / Data: Quad SPI
                QUAD_CMD = 0x6,
                _,
            };

            /// Control A
            /// offset: 0x00
            CTRLA: mmio.Mmio(packed struct(u32) {
                /// Software Reset
                SWRST: u1,
                /// Enable
                ENABLE: u1,
                reserved24: u22 = 0,
                /// Last Transfer
                LASTXFER: u1,
                padding: u7 = 0,
            }),
            /// Control B
            /// offset: 0x04
            CTRLB: mmio.Mmio(packed struct(u32) {
                /// Serial Memory Mode
                MODE: QSPI_CTRLB__MODE,
                /// Local Loopback Enable
                LOOPEN: QSPI_CTRLB__LOOPEN,
                /// Wait Data Read Before Transfer
                WDRBT: u1,
                /// Serial Memory reg
                SMEMREG: u1,
                /// Chip Select Mode
                CSMODE: QSPI_CTRLB__CSMODE,
                reserved8: u2 = 0,
                /// Data Length
                DATALEN: QSPI_CTRLB__DATALEN,
                reserved16: u4 = 0,
                /// Delay Between Consecutive Transfers
                DLYBCT: u8,
                /// Minimum Inactive CS Delay
                DLYCS: u8,
            }),
            /// Baud Rate
            /// offset: 0x08
            BAUD: mmio.Mmio(packed struct(u32) {
                /// Clock Polarity
                CPOL: u1,
                /// Clock Phase
                CPHA: u1,
                reserved8: u6 = 0,
                /// Serial Clock Baud Rate
                BAUD: u8,
                /// Delay Before SCK
                DLYBS: u8,
                padding: u8 = 0,
            }),
            /// Receive Data
            /// offset: 0x0c
            RXDATA: mmio.Mmio(packed struct(u32) {
                /// Receive Data
                DATA: u16,
                padding: u16 = 0,
            }),
            /// Transmit Data
            /// offset: 0x10
            TXDATA: mmio.Mmio(packed struct(u32) {
                /// Transmit Data
                DATA: u16,
                padding: u16 = 0,
            }),
            /// Interrupt Enable Clear
            /// offset: 0x14
            INTENCLR: mmio.Mmio(packed struct(u32) {
                /// Receive Data Register Full Interrupt Disable
                RXC: u1,
                /// Transmit Data Register Empty Interrupt Disable
                DRE: u1,
                /// Transmission Complete Interrupt Disable
                TXC: u1,
                /// Overrun Error Interrupt Disable
                ERROR: u1,
                reserved8: u4 = 0,
                /// Chip Select Rise Interrupt Disable
                CSRISE: u1,
                reserved10: u1 = 0,
                /// Instruction End Interrupt Disable
                INSTREND: u1,
                padding: u21 = 0,
            }),
            /// Interrupt Enable Set
            /// offset: 0x18
            INTENSET: mmio.Mmio(packed struct(u32) {
                /// Receive Data Register Full Interrupt Enable
                RXC: u1,
                /// Transmit Data Register Empty Interrupt Enable
                DRE: u1,
                /// Transmission Complete Interrupt Enable
                TXC: u1,
                /// Overrun Error Interrupt Enable
                ERROR: u1,
                reserved8: u4 = 0,
                /// Chip Select Rise Interrupt Enable
                CSRISE: u1,
                reserved10: u1 = 0,
                /// Instruction End Interrupt Enable
                INSTREND: u1,
                padding: u21 = 0,
            }),
            /// Interrupt Flag Status and Clear
            /// offset: 0x1c
            INTFLAG: mmio.Mmio(packed struct(u32) {
                /// Receive Data Register Full
                RXC: u1,
                /// Transmit Data Register Empty
                DRE: u1,
                /// Transmission Complete
                TXC: u1,
                /// Overrun Error
                ERROR: u1,
                reserved8: u4 = 0,
                /// Chip Select Rise
                CSRISE: u1,
                reserved10: u1 = 0,
                /// Instruction End
                INSTREND: u1,
                padding: u21 = 0,
            }),
            /// Status Register
            /// offset: 0x20
            STATUS: mmio.Mmio(packed struct(u32) {
                reserved1: u1 = 0,
                /// Enable
                ENABLE: u1,
                reserved9: u7 = 0,
                /// Chip Select
                CSSTATUS: u1,
                padding: u22 = 0,
            }),
            /// offset: 0x24
            reserved48: [12]u8,
            /// Instruction Address
            /// offset: 0x30
            INSTRADDR: mmio.Mmio(packed struct(u32) {
                /// Instruction Address
                ADDR: u32,
            }),
            /// Instruction Code
            /// offset: 0x34
            INSTRCTRL: mmio.Mmio(packed struct(u32) {
                /// Instruction Code
                INSTR: u8,
                reserved16: u8 = 0,
                /// Option Code
                OPTCODE: u8,
                padding: u8 = 0,
            }),
            /// Instruction Frame
            /// offset: 0x38
            INSTRFRAME: mmio.Mmio(packed struct(u32) {
                /// Instruction Code, Address, Option Code and Data Width
                WIDTH: QSPI_INSTRFRAME__WIDTH,
                reserved4: u1 = 0,
                /// Instruction Enable
                INSTREN: u1,
                /// Address Enable
                ADDREN: u1,
                /// Option Enable
                OPTCODEEN: u1,
                /// Data Enable
                DATAEN: u1,
                /// Option Code Length
                OPTCODELEN: QSPI_INSTRFRAME__OPTCODELEN,
                /// Address Length
                ADDRLEN: QSPI_INSTRFRAME__ADDRLEN,
                reserved12: u1 = 0,
                /// Data Transfer Type
                TFRTYPE: QSPI_INSTRFRAME__TFRTYPE,
                /// Continuous Read Mode
                CRMODE: u1,
                /// Double Data Rate Enable
                DDREN: u1,
                /// Dummy Cycles Length
                DUMMYLEN: u5,
                padding: u11 = 0,
            }),
            /// offset: 0x3c
            reserved64: [4]u8,
            /// Scrambling Mode
            /// offset: 0x40
            SCRAMBCTRL: mmio.Mmio(packed struct(u32) {
                /// Scrambling/Unscrambling Enable
                ENABLE: u1,
                /// Scrambling/Unscrambling Random Value Disable
                RANDOMDIS: u1,
                padding: u30 = 0,
            }),
            /// Scrambling Key
            /// offset: 0x44
            SCRAMBKEY: mmio.Mmio(packed struct(u32) {
                /// Scrambling User Key
                KEY: u32,
            }),
        };

        pub const RAMECC = extern struct {
            /// Interrupt Enable Clear
            /// offset: 0x00
            INTENCLR: mmio.Mmio(packed struct(u8) {
                /// Single Bit ECC Error Interrupt Enable Clear
                SINGLEE: u1,
                /// Dual Bit ECC Error Interrupt Enable Clear
                DUALE: u1,
                padding: u6 = 0,
            }),
            /// Interrupt Enable Set
            /// offset: 0x01
            INTENSET: mmio.Mmio(packed struct(u8) {
                /// Single Bit ECC Error Interrupt Enable Set
                SINGLEE: u1,
                /// Dual Bit ECC Error Interrupt Enable Set
                DUALE: u1,
                padding: u6 = 0,
            }),
            /// Interrupt Flag
            /// offset: 0x02
            INTFLAG: mmio.Mmio(packed struct(u8) {
                /// Single Bit ECC Error Interrupt
                SINGLEE: u1,
                /// Dual Bit ECC Error Interrupt
                DUALE: u1,
                padding: u6 = 0,
            }),
            /// Status
            /// offset: 0x03
            STATUS: mmio.Mmio(packed struct(u8) {
                /// ECC Disable
                ECCDIS: u1,
                padding: u7 = 0,
            }),
            /// Error Address
            /// offset: 0x04
            ERRADDR: mmio.Mmio(packed struct(u32) {
                /// Error Address
                ERRADDR: u17,
                padding: u15 = 0,
            }),
            /// offset: 0x08
            reserved15: [7]u8,
            /// Debug Control
            /// offset: 0x0f
            DBGCTRL: mmio.Mmio(packed struct(u8) {
                /// ECC Disable
                ECCDIS: u1,
                /// ECC Error Log
                ECCELOG: u1,
                padding: u6 = 0,
            }),
        };

        pub const RSTC = extern struct {
            /// Reset Cause
            /// offset: 0x00
            RCAUSE: mmio.Mmio(packed struct(u8) {
                /// Power On Reset
                POR: u1,
                /// Brown Out CORE Detector Reset
                BODCORE: u1,
                /// Brown Out VDD Detector Reset
                BODVDD: u1,
                /// NVM Reset
                NVM: u1,
                /// External Reset
                EXT: u1,
                /// Watchdog Reset
                WDT: u1,
                /// System Reset Request
                SYST: u1,
                /// Backup Reset
                BACKUP: u1,
            }),
            /// offset: 0x01
            reserved2: [1]u8,
            /// Backup Exit Source
            /// offset: 0x02
            BKUPEXIT: mmio.Mmio(packed struct(u8) {
                reserved1: u1 = 0,
                /// Real Timer Counter Interrupt
                RTC: u1,
                /// Battery Backup Power Switch
                BBPS: u1,
                reserved7: u4 = 0,
                /// Hibernate
                HIB: u1,
            }),
        };

        pub const RTC = extern union {
            pub const Mode = enum {
                MODE0,
                MODE1,
                MODE2,
            };

            pub fn get_mode(self: *volatile @This()) Mode {
                {
                    const value = self.MODE0.CTRLA.read().MODE;
                    switch (value) {
                        0,
                        => return .MODE0,
                        else => {},
                    }
                }
                {
                    const value = self.MODE1.CTRLA.read().MODE;
                    switch (value) {
                        1,
                        => return .MODE1,
                        else => {},
                    }
                }
                {
                    const value = self.MODE2.CTRLA.read().MODE;
                    switch (value) {
                        2,
                        => return .MODE2,
                        else => {},
                    }
                }

                unreachable;
            }

            pub const RTC_MODE0_CTRLA__MODE = enum(u2) {
                /// Mode 0: 32-bit Counter
                COUNT32 = 0x0,
                /// Mode 1: 16-bit Counter
                COUNT16 = 0x1,
                /// Mode 2: Clock/Calendar
                CLOCK = 0x2,
                _,
            };

            pub const RTC_MODE0_CTRLA__PRESCALER = enum(u4) {
                /// CLK_RTC_CNT = GCLK_RTC/1
                OFF = 0x0,
                /// CLK_RTC_CNT = GCLK_RTC/1
                DIV1 = 0x1,
                /// CLK_RTC_CNT = GCLK_RTC/2
                DIV2 = 0x2,
                /// CLK_RTC_CNT = GCLK_RTC/4
                DIV4 = 0x3,
                /// CLK_RTC_CNT = GCLK_RTC/8
                DIV8 = 0x4,
                /// CLK_RTC_CNT = GCLK_RTC/16
                DIV16 = 0x5,
                /// CLK_RTC_CNT = GCLK_RTC/32
                DIV32 = 0x6,
                /// CLK_RTC_CNT = GCLK_RTC/64
                DIV64 = 0x7,
                /// CLK_RTC_CNT = GCLK_RTC/128
                DIV128 = 0x8,
                /// CLK_RTC_CNT = GCLK_RTC/256
                DIV256 = 0x9,
                /// CLK_RTC_CNT = GCLK_RTC/512
                DIV512 = 0xa,
                /// CLK_RTC_CNT = GCLK_RTC/1024
                DIV1024 = 0xb,
                _,
            };

            pub const RTC_MODE0_CTRLB__ACTF = enum(u3) {
                /// CLK_RTC_OUT = CLK_RTC/2
                DIV2 = 0x0,
                /// CLK_RTC_OUT = CLK_RTC/4
                DIV4 = 0x1,
                /// CLK_RTC_OUT = CLK_RTC/8
                DIV8 = 0x2,
                /// CLK_RTC_OUT = CLK_RTC/16
                DIV16 = 0x3,
                /// CLK_RTC_OUT = CLK_RTC/32
                DIV32 = 0x4,
                /// CLK_RTC_OUT = CLK_RTC/64
                DIV64 = 0x5,
                /// CLK_RTC_OUT = CLK_RTC/128
                DIV128 = 0x6,
                /// CLK_RTC_OUT = CLK_RTC/256
                DIV256 = 0x7,
            };

            pub const RTC_MODE0_CTRLB__DEBF = enum(u3) {
                /// CLK_RTC_DEB = CLK_RTC/2
                DIV2 = 0x0,
                /// CLK_RTC_DEB = CLK_RTC/4
                DIV4 = 0x1,
                /// CLK_RTC_DEB = CLK_RTC/8
                DIV8 = 0x2,
                /// CLK_RTC_DEB = CLK_RTC/16
                DIV16 = 0x3,
                /// CLK_RTC_DEB = CLK_RTC/32
                DIV32 = 0x4,
                /// CLK_RTC_DEB = CLK_RTC/64
                DIV64 = 0x5,
                /// CLK_RTC_DEB = CLK_RTC/128
                DIV128 = 0x6,
                /// CLK_RTC_DEB = CLK_RTC/256
                DIV256 = 0x7,
            };

            pub const RTC_MODE1_CTRLA__MODE = enum(u2) {
                /// Mode 0: 32-bit Counter
                COUNT32 = 0x0,
                /// Mode 1: 16-bit Counter
                COUNT16 = 0x1,
                /// Mode 2: Clock/Calendar
                CLOCK = 0x2,
                _,
            };

            pub const RTC_MODE1_CTRLA__PRESCALER = enum(u4) {
                /// CLK_RTC_CNT = GCLK_RTC/1
                OFF = 0x0,
                /// CLK_RTC_CNT = GCLK_RTC/1
                DIV1 = 0x1,
                /// CLK_RTC_CNT = GCLK_RTC/2
                DIV2 = 0x2,
                /// CLK_RTC_CNT = GCLK_RTC/4
                DIV4 = 0x3,
                /// CLK_RTC_CNT = GCLK_RTC/8
                DIV8 = 0x4,
                /// CLK_RTC_CNT = GCLK_RTC/16
                DIV16 = 0x5,
                /// CLK_RTC_CNT = GCLK_RTC/32
                DIV32 = 0x6,
                /// CLK_RTC_CNT = GCLK_RTC/64
                DIV64 = 0x7,
                /// CLK_RTC_CNT = GCLK_RTC/128
                DIV128 = 0x8,
                /// CLK_RTC_CNT = GCLK_RTC/256
                DIV256 = 0x9,
                /// CLK_RTC_CNT = GCLK_RTC/512
                DIV512 = 0xa,
                /// CLK_RTC_CNT = GCLK_RTC/1024
                DIV1024 = 0xb,
                _,
            };

            pub const RTC_MODE1_CTRLB__ACTF = enum(u3) {
                /// CLK_RTC_OUT = CLK_RTC/2
                DIV2 = 0x0,
                /// CLK_RTC_OUT = CLK_RTC/4
                DIV4 = 0x1,
                /// CLK_RTC_OUT = CLK_RTC/8
                DIV8 = 0x2,
                /// CLK_RTC_OUT = CLK_RTC/16
                DIV16 = 0x3,
                /// CLK_RTC_OUT = CLK_RTC/32
                DIV32 = 0x4,
                /// CLK_RTC_OUT = CLK_RTC/64
                DIV64 = 0x5,
                /// CLK_RTC_OUT = CLK_RTC/128
                DIV128 = 0x6,
                /// CLK_RTC_OUT = CLK_RTC/256
                DIV256 = 0x7,
            };

            pub const RTC_MODE1_CTRLB__DEBF = enum(u3) {
                /// CLK_RTC_DEB = CLK_RTC/2
                DIV2 = 0x0,
                /// CLK_RTC_DEB = CLK_RTC/4
                DIV4 = 0x1,
                /// CLK_RTC_DEB = CLK_RTC/8
                DIV8 = 0x2,
                /// CLK_RTC_DEB = CLK_RTC/16
                DIV16 = 0x3,
                /// CLK_RTC_DEB = CLK_RTC/32
                DIV32 = 0x4,
                /// CLK_RTC_DEB = CLK_RTC/64
                DIV64 = 0x5,
                /// CLK_RTC_DEB = CLK_RTC/128
                DIV128 = 0x6,
                /// CLK_RTC_DEB = CLK_RTC/256
                DIV256 = 0x7,
            };

            pub const RTC_MODE2_ALARM_ALARM__HOUR = enum(u5) {
                /// Morning hour
                AM = 0x0,
                /// Afternoon hour
                PM = 0x10,
                _,
            };

            pub const RTC_MODE2_ALARM_MASK__SEL = enum(u3) {
                /// Alarm Disabled
                OFF = 0x0,
                /// Match seconds only
                SS = 0x1,
                /// Match seconds and minutes only
                MMSS = 0x2,
                /// Match seconds, minutes, and hours only
                HHMMSS = 0x3,
                /// Match seconds, minutes, hours, and days only
                DDHHMMSS = 0x4,
                /// Match seconds, minutes, hours, days, and months only
                MMDDHHMMSS = 0x5,
                /// Match seconds, minutes, hours, days, months, and years
                YYMMDDHHMMSS = 0x6,
                _,
            };

            pub const RTC_MODE2_CLOCK__HOUR = enum(u5) {
                /// AM when CLKREP in 12-hour
                AM = 0x0,
                /// PM when CLKREP in 12-hour
                PM = 0x10,
                _,
            };

            pub const RTC_MODE2_CTRLA__MODE = enum(u2) {
                /// Mode 0: 32-bit Counter
                COUNT32 = 0x0,
                /// Mode 1: 16-bit Counter
                COUNT16 = 0x1,
                /// Mode 2: Clock/Calendar
                CLOCK = 0x2,
                _,
            };

            pub const RTC_MODE2_CTRLA__PRESCALER = enum(u4) {
                /// CLK_RTC_CNT = GCLK_RTC/1
                OFF = 0x0,
                /// CLK_RTC_CNT = GCLK_RTC/1
                DIV1 = 0x1,
                /// CLK_RTC_CNT = GCLK_RTC/2
                DIV2 = 0x2,
                /// CLK_RTC_CNT = GCLK_RTC/4
                DIV4 = 0x3,
                /// CLK_RTC_CNT = GCLK_RTC/8
                DIV8 = 0x4,
                /// CLK_RTC_CNT = GCLK_RTC/16
                DIV16 = 0x5,
                /// CLK_RTC_CNT = GCLK_RTC/32
                DIV32 = 0x6,
                /// CLK_RTC_CNT = GCLK_RTC/64
                DIV64 = 0x7,
                /// CLK_RTC_CNT = GCLK_RTC/128
                DIV128 = 0x8,
                /// CLK_RTC_CNT = GCLK_RTC/256
                DIV256 = 0x9,
                /// CLK_RTC_CNT = GCLK_RTC/512
                DIV512 = 0xa,
                /// CLK_RTC_CNT = GCLK_RTC/1024
                DIV1024 = 0xb,
                _,
            };

            pub const RTC_MODE2_CTRLB__ACTF = enum(u3) {
                /// CLK_RTC_OUT = CLK_RTC/2
                DIV2 = 0x0,
                /// CLK_RTC_OUT = CLK_RTC/4
                DIV4 = 0x1,
                /// CLK_RTC_OUT = CLK_RTC/8
                DIV8 = 0x2,
                /// CLK_RTC_OUT = CLK_RTC/16
                DIV16 = 0x3,
                /// CLK_RTC_OUT = CLK_RTC/32
                DIV32 = 0x4,
                /// CLK_RTC_OUT = CLK_RTC/64
                DIV64 = 0x5,
                /// CLK_RTC_OUT = CLK_RTC/128
                DIV128 = 0x6,
                /// CLK_RTC_OUT = CLK_RTC/256
                DIV256 = 0x7,
            };

            pub const RTC_MODE2_CTRLB__DEBF = enum(u3) {
                /// CLK_RTC_DEB = CLK_RTC/2
                DIV2 = 0x0,
                /// CLK_RTC_DEB = CLK_RTC/4
                DIV4 = 0x1,
                /// CLK_RTC_DEB = CLK_RTC/8
                DIV8 = 0x2,
                /// CLK_RTC_DEB = CLK_RTC/16
                DIV16 = 0x3,
                /// CLK_RTC_DEB = CLK_RTC/32
                DIV32 = 0x4,
                /// CLK_RTC_DEB = CLK_RTC/64
                DIV64 = 0x5,
                /// CLK_RTC_DEB = CLK_RTC/128
                DIV128 = 0x6,
                /// CLK_RTC_DEB = CLK_RTC/256
                DIV256 = 0x7,
            };

            pub const RTC_MODE2_TIMESTAMP__HOUR = enum(u5) {
                /// AM when CLKREP in 12-hour
                AM = 0x0,
                /// PM when CLKREP in 12-hour
                PM = 0x10,
                _,
            };

            pub const RTC_TAMPCTRL__IN0ACT = enum(u2) {
                /// Off (Disabled)
                OFF = 0x0,
                /// Wake without timestamp
                WAKE = 0x1,
                /// Capture timestamp
                CAPTURE = 0x2,
                /// Compare IN0 to OUT
                ACTL = 0x3,
            };

            pub const RTC_TAMPCTRL__IN1ACT = enum(u2) {
                /// Off (Disabled)
                OFF = 0x0,
                /// Wake without timestamp
                WAKE = 0x1,
                /// Capture timestamp
                CAPTURE = 0x2,
                /// Compare IN1 to OUT
                ACTL = 0x3,
            };

            pub const RTC_TAMPCTRL__IN2ACT = enum(u2) {
                /// Off (Disabled)
                OFF = 0x0,
                /// Wake without timestamp
                WAKE = 0x1,
                /// Capture timestamp
                CAPTURE = 0x2,
                /// Compare IN2 to OUT
                ACTL = 0x3,
            };

            pub const RTC_TAMPCTRL__IN3ACT = enum(u2) {
                /// Off (Disabled)
                OFF = 0x0,
                /// Wake without timestamp
                WAKE = 0x1,
                /// Capture timestamp
                CAPTURE = 0x2,
                /// Compare IN3 to OUT
                ACTL = 0x3,
            };

            pub const RTC_TAMPCTRL__IN4ACT = enum(u2) {
                /// Off (Disabled)
                OFF = 0x0,
                /// Wake without timestamp
                WAKE = 0x1,
                /// Capture timestamp
                CAPTURE = 0x2,
                /// Compare IN4 to OUT
                ACTL = 0x3,
            };

            MODE0: extern struct {
                /// MODE0 Control A
                /// offset: 0x00
                CTRLA: mmio.Mmio(packed struct(u16) {
                    /// Software Reset
                    SWRST: u1,
                    /// Enable
                    ENABLE: u1,
                    /// Operating Mode
                    MODE: RTC_MODE0_CTRLA__MODE,
                    reserved7: u3 = 0,
                    /// Clear on Match
                    MATCHCLR: u1,
                    /// Prescaler
                    PRESCALER: RTC_MODE0_CTRLA__PRESCALER,
                    reserved13: u1 = 0,
                    /// BKUP Registers Reset On Tamper Enable
                    BKTRST: u1,
                    /// GP Registers Reset On Tamper Enable
                    GPTRST: u1,
                    /// Count Read Synchronization Enable
                    COUNTSYNC: u1,
                }),
                /// MODE0 Control B
                /// offset: 0x02
                CTRLB: mmio.Mmio(packed struct(u16) {
                    /// General Purpose 0 Enable
                    GP0EN: u1,
                    /// General Purpose 2 Enable
                    GP2EN: u1,
                    reserved4: u2 = 0,
                    /// Debouncer Majority Enable
                    DEBMAJ: u1,
                    /// Debouncer Asynchronous Enable
                    DEBASYNC: u1,
                    /// RTC Output Enable
                    RTCOUT: u1,
                    /// DMA Enable
                    DMAEN: u1,
                    /// Debounce Freqnuency
                    DEBF: RTC_MODE0_CTRLB__DEBF,
                    reserved12: u1 = 0,
                    /// Active Layer Freqnuency
                    ACTF: RTC_MODE0_CTRLB__ACTF,
                    padding: u1 = 0,
                }),
                /// MODE0 Event Control
                /// offset: 0x04
                EVCTRL: mmio.Mmio(packed struct(u32) {
                    /// Periodic Interval 0 Event Output Enable
                    PEREO0: u1,
                    /// Periodic Interval 1 Event Output Enable
                    PEREO1: u1,
                    /// Periodic Interval 2 Event Output Enable
                    PEREO2: u1,
                    /// Periodic Interval 3 Event Output Enable
                    PEREO3: u1,
                    /// Periodic Interval 4 Event Output Enable
                    PEREO4: u1,
                    /// Periodic Interval 5 Event Output Enable
                    PEREO5: u1,
                    /// Periodic Interval 6 Event Output Enable
                    PEREO6: u1,
                    /// Periodic Interval 7 Event Output Enable
                    PEREO7: u1,
                    /// Compare 0 Event Output Enable
                    CMPEO0: u1,
                    /// Compare 1 Event Output Enable
                    CMPEO1: u1,
                    reserved14: u4 = 0,
                    /// Tamper Event Output Enable
                    TAMPEREO: u1,
                    /// Overflow Event Output Enable
                    OVFEO: u1,
                    /// Tamper Event Input Enable
                    TAMPEVEI: u1,
                    padding: u15 = 0,
                }),
                /// MODE0 Interrupt Enable Clear
                /// offset: 0x08
                INTENCLR: mmio.Mmio(packed struct(u16) {
                    /// Periodic Interval 0 Interrupt Enable
                    PER0: u1,
                    /// Periodic Interval 1 Interrupt Enable
                    PER1: u1,
                    /// Periodic Interval 2 Interrupt Enable
                    PER2: u1,
                    /// Periodic Interval 3 Interrupt Enable
                    PER3: u1,
                    /// Periodic Interval 4 Interrupt Enable
                    PER4: u1,
                    /// Periodic Interval 5 Interrupt Enable
                    PER5: u1,
                    /// Periodic Interval 6 Interrupt Enable
                    PER6: u1,
                    /// Periodic Interval 7 Interrupt Enable
                    PER7: u1,
                    /// Compare 0 Interrupt Enable
                    CMP0: u1,
                    /// Compare 1 Interrupt Enable
                    CMP1: u1,
                    reserved14: u4 = 0,
                    /// Tamper Enable
                    TAMPER: u1,
                    /// Overflow Interrupt Enable
                    OVF: u1,
                }),
                /// MODE0 Interrupt Enable Set
                /// offset: 0x0a
                INTENSET: mmio.Mmio(packed struct(u16) {
                    /// Periodic Interval 0 Interrupt Enable
                    PER0: u1,
                    /// Periodic Interval 1 Interrupt Enable
                    PER1: u1,
                    /// Periodic Interval 2 Interrupt Enable
                    PER2: u1,
                    /// Periodic Interval 3 Interrupt Enable
                    PER3: u1,
                    /// Periodic Interval 4 Interrupt Enable
                    PER4: u1,
                    /// Periodic Interval 5 Interrupt Enable
                    PER5: u1,
                    /// Periodic Interval 6 Interrupt Enable
                    PER6: u1,
                    /// Periodic Interval 7 Interrupt Enable
                    PER7: u1,
                    /// Compare 0 Interrupt Enable
                    CMP0: u1,
                    /// Compare 1 Interrupt Enable
                    CMP1: u1,
                    reserved14: u4 = 0,
                    /// Tamper Enable
                    TAMPER: u1,
                    /// Overflow Interrupt Enable
                    OVF: u1,
                }),
                /// MODE0 Interrupt Flag Status and Clear
                /// offset: 0x0c
                INTFLAG: mmio.Mmio(packed struct(u16) {
                    /// Periodic Interval 0
                    PER0: u1,
                    /// Periodic Interval 1
                    PER1: u1,
                    /// Periodic Interval 2
                    PER2: u1,
                    /// Periodic Interval 3
                    PER3: u1,
                    /// Periodic Interval 4
                    PER4: u1,
                    /// Periodic Interval 5
                    PER5: u1,
                    /// Periodic Interval 6
                    PER6: u1,
                    /// Periodic Interval 7
                    PER7: u1,
                    /// Compare 0
                    CMP0: u1,
                    /// Compare 1
                    CMP1: u1,
                    reserved14: u4 = 0,
                    /// Tamper
                    TAMPER: u1,
                    /// Overflow
                    OVF: u1,
                }),
                /// Debug Control
                /// offset: 0x0e
                DBGCTRL: mmio.Mmio(packed struct(u8) {
                    /// Run During Debug
                    DBGRUN: u1,
                    padding: u7 = 0,
                }),
                /// offset: 0x0f
                reserved16: [1]u8,
                /// MODE0 Synchronization Busy Status
                /// offset: 0x10
                SYNCBUSY: mmio.Mmio(packed struct(u32) {
                    /// Software Reset Busy
                    SWRST: u1,
                    /// Enable Bit Busy
                    ENABLE: u1,
                    /// FREQCORR Register Busy
                    FREQCORR: u1,
                    /// COUNT Register Busy
                    COUNT: u1,
                    reserved5: u1 = 0,
                    /// COMP 0 Register Busy
                    COMP0: u1,
                    /// COMP 1 Register Busy
                    COMP1: u1,
                    reserved15: u8 = 0,
                    /// Count Synchronization Enable Bit Busy
                    COUNTSYNC: u1,
                    /// General Purpose 0 Register Busy
                    GP0: u1,
                    /// General Purpose 1 Register Busy
                    GP1: u1,
                    /// General Purpose 2 Register Busy
                    GP2: u1,
                    /// General Purpose 3 Register Busy
                    GP3: u1,
                    padding: u12 = 0,
                }),
                /// Frequency Correction
                /// offset: 0x14
                FREQCORR: mmio.Mmio(packed struct(u8) {
                    /// Correction Value
                    VALUE: u7,
                    /// Correction Sign
                    SIGN: u1,
                }),
                /// offset: 0x15
                reserved24: [3]u8,
                /// MODE0 Counter Value
                /// offset: 0x18
                COUNT: mmio.Mmio(packed struct(u32) {
                    /// Counter Value
                    COUNT: u32,
                }),
                /// offset: 0x1c
                reserved32: [4]u8,
                /// MODE0 Compare n Value
                /// offset: 0x20
                COMP: [2]mmio.Mmio(packed struct(u32) {
                    /// Compare Value
                    COMP: u32,
                }),
                /// offset: 0x28
                reserved64: [24]u8,
                /// General Purpose
                /// offset: 0x40
                GP: [4]mmio.Mmio(packed struct(u32) {
                    /// General Purpose
                    GP: u32,
                }),
                /// offset: 0x50
                reserved96: [16]u8,
                /// Tamper Control
                /// offset: 0x60
                TAMPCTRL: mmio.Mmio(packed struct(u32) {
                    /// Tamper Input 0 Action
                    IN0ACT: RTC_TAMPCTRL__IN0ACT,
                    /// Tamper Input 1 Action
                    IN1ACT: RTC_TAMPCTRL__IN1ACT,
                    /// Tamper Input 2 Action
                    IN2ACT: RTC_TAMPCTRL__IN2ACT,
                    /// Tamper Input 3 Action
                    IN3ACT: RTC_TAMPCTRL__IN3ACT,
                    /// Tamper Input 4 Action
                    IN4ACT: RTC_TAMPCTRL__IN4ACT,
                    reserved16: u6 = 0,
                    /// Tamper Level Select 0
                    TAMLVL0: u1,
                    /// Tamper Level Select 1
                    TAMLVL1: u1,
                    /// Tamper Level Select 2
                    TAMLVL2: u1,
                    /// Tamper Level Select 3
                    TAMLVL3: u1,
                    /// Tamper Level Select 4
                    TAMLVL4: u1,
                    reserved24: u3 = 0,
                    /// Debouncer Enable 0
                    DEBNC0: u1,
                    /// Debouncer Enable 1
                    DEBNC1: u1,
                    /// Debouncer Enable 2
                    DEBNC2: u1,
                    /// Debouncer Enable 3
                    DEBNC3: u1,
                    /// Debouncer Enable 4
                    DEBNC4: u1,
                    padding: u3 = 0,
                }),
                /// MODE0 Timestamp
                /// offset: 0x64
                TIMESTAMP: mmio.Mmio(packed struct(u32) {
                    /// Count Timestamp Value
                    COUNT: u32,
                }),
                /// Tamper ID
                /// offset: 0x68
                TAMPID: mmio.Mmio(packed struct(u32) {
                    /// Tamper Input 0 Detected
                    TAMPID0: u1,
                    /// Tamper Input 1 Detected
                    TAMPID1: u1,
                    /// Tamper Input 2 Detected
                    TAMPID2: u1,
                    /// Tamper Input 3 Detected
                    TAMPID3: u1,
                    /// Tamper Input 4 Detected
                    TAMPID4: u1,
                    reserved31: u26 = 0,
                    /// Tamper Event Detected
                    TAMPEVT: u1,
                }),
                /// offset: 0x6c
                reserved128: [20]u8,
                /// Backup
                /// offset: 0x80
                BKUP: [8]mmio.Mmio(packed struct(u32) {
                    /// Backup
                    BKUP: u32,
                }),
            },
            MODE1: extern struct {
                /// MODE1 Control A
                /// offset: 0x00
                CTRLA: mmio.Mmio(packed struct(u16) {
                    /// Software Reset
                    SWRST: u1,
                    /// Enable
                    ENABLE: u1,
                    /// Operating Mode
                    MODE: RTC_MODE1_CTRLA__MODE,
                    reserved8: u4 = 0,
                    /// Prescaler
                    PRESCALER: RTC_MODE1_CTRLA__PRESCALER,
                    reserved13: u1 = 0,
                    /// BKUP Registers Reset On Tamper Enable
                    BKTRST: u1,
                    /// GP Registers Reset On Tamper Enable
                    GPTRST: u1,
                    /// Count Read Synchronization Enable
                    COUNTSYNC: u1,
                }),
                /// MODE1 Control B
                /// offset: 0x02
                CTRLB: mmio.Mmio(packed struct(u16) {
                    /// General Purpose 0 Enable
                    GP0EN: u1,
                    /// General Purpose 2 Enable
                    GP2EN: u1,
                    reserved4: u2 = 0,
                    /// Debouncer Majority Enable
                    DEBMAJ: u1,
                    /// Debouncer Asynchronous Enable
                    DEBASYNC: u1,
                    /// RTC Output Enable
                    RTCOUT: u1,
                    /// DMA Enable
                    DMAEN: u1,
                    /// Debounce Freqnuency
                    DEBF: RTC_MODE1_CTRLB__DEBF,
                    reserved12: u1 = 0,
                    /// Active Layer Freqnuency
                    ACTF: RTC_MODE1_CTRLB__ACTF,
                    padding: u1 = 0,
                }),
                /// MODE1 Event Control
                /// offset: 0x04
                EVCTRL: mmio.Mmio(packed struct(u32) {
                    /// Periodic Interval 0 Event Output Enable
                    PEREO0: u1,
                    /// Periodic Interval 1 Event Output Enable
                    PEREO1: u1,
                    /// Periodic Interval 2 Event Output Enable
                    PEREO2: u1,
                    /// Periodic Interval 3 Event Output Enable
                    PEREO3: u1,
                    /// Periodic Interval 4 Event Output Enable
                    PEREO4: u1,
                    /// Periodic Interval 5 Event Output Enable
                    PEREO5: u1,
                    /// Periodic Interval 6 Event Output Enable
                    PEREO6: u1,
                    /// Periodic Interval 7 Event Output Enable
                    PEREO7: u1,
                    /// Compare 0 Event Output Enable
                    CMPEO0: u1,
                    /// Compare 1 Event Output Enable
                    CMPEO1: u1,
                    /// Compare 2 Event Output Enable
                    CMPEO2: u1,
                    /// Compare 3 Event Output Enable
                    CMPEO3: u1,
                    reserved14: u2 = 0,
                    /// Tamper Event Output Enable
                    TAMPEREO: u1,
                    /// Overflow Event Output Enable
                    OVFEO: u1,
                    /// Tamper Event Input Enable
                    TAMPEVEI: u1,
                    padding: u15 = 0,
                }),
                /// MODE1 Interrupt Enable Clear
                /// offset: 0x08
                INTENCLR: mmio.Mmio(packed struct(u16) {
                    /// Periodic Interval 0 Interrupt Enable
                    PER0: u1,
                    /// Periodic Interval 1 Interrupt Enable
                    PER1: u1,
                    /// Periodic Interval 2 Interrupt Enable
                    PER2: u1,
                    /// Periodic Interval 3 Interrupt Enable
                    PER3: u1,
                    /// Periodic Interval 4 Interrupt Enable
                    PER4: u1,
                    /// Periodic Interval 5 Interrupt Enable
                    PER5: u1,
                    /// Periodic Interval 6 Interrupt Enable
                    PER6: u1,
                    /// Periodic Interval 7 Interrupt Enable
                    PER7: u1,
                    /// Compare 0 Interrupt Enable
                    CMP0: u1,
                    /// Compare 1 Interrupt Enable
                    CMP1: u1,
                    /// Compare 2 Interrupt Enable
                    CMP2: u1,
                    /// Compare 3 Interrupt Enable
                    CMP3: u1,
                    reserved14: u2 = 0,
                    /// Tamper Enable
                    TAMPER: u1,
                    /// Overflow Interrupt Enable
                    OVF: u1,
                }),
                /// MODE1 Interrupt Enable Set
                /// offset: 0x0a
                INTENSET: mmio.Mmio(packed struct(u16) {
                    /// Periodic Interval 0 Interrupt Enable
                    PER0: u1,
                    /// Periodic Interval 1 Interrupt Enable
                    PER1: u1,
                    /// Periodic Interval 2 Interrupt Enable
                    PER2: u1,
                    /// Periodic Interval 3 Interrupt Enable
                    PER3: u1,
                    /// Periodic Interval 4 Interrupt Enable
                    PER4: u1,
                    /// Periodic Interval 5 Interrupt Enable
                    PER5: u1,
                    /// Periodic Interval 6 Interrupt Enable
                    PER6: u1,
                    /// Periodic Interval 7 Interrupt Enable
                    PER7: u1,
                    /// Compare 0 Interrupt Enable
                    CMP0: u1,
                    /// Compare 1 Interrupt Enable
                    CMP1: u1,
                    /// Compare 2 Interrupt Enable
                    CMP2: u1,
                    /// Compare 3 Interrupt Enable
                    CMP3: u1,
                    reserved14: u2 = 0,
                    /// Tamper Enable
                    TAMPER: u1,
                    /// Overflow Interrupt Enable
                    OVF: u1,
                }),
                /// MODE1 Interrupt Flag Status and Clear
                /// offset: 0x0c
                INTFLAG: mmio.Mmio(packed struct(u16) {
                    /// Periodic Interval 0
                    PER0: u1,
                    /// Periodic Interval 1
                    PER1: u1,
                    /// Periodic Interval 2
                    PER2: u1,
                    /// Periodic Interval 3
                    PER3: u1,
                    /// Periodic Interval 4
                    PER4: u1,
                    /// Periodic Interval 5
                    PER5: u1,
                    /// Periodic Interval 6
                    PER6: u1,
                    /// Periodic Interval 7
                    PER7: u1,
                    /// Compare 0
                    CMP0: u1,
                    /// Compare 1
                    CMP1: u1,
                    /// Compare 2
                    CMP2: u1,
                    /// Compare 3
                    CMP3: u1,
                    reserved14: u2 = 0,
                    /// Tamper
                    TAMPER: u1,
                    /// Overflow
                    OVF: u1,
                }),
                /// Debug Control
                /// offset: 0x0e
                DBGCTRL: mmio.Mmio(packed struct(u8) {
                    /// Run During Debug
                    DBGRUN: u1,
                    padding: u7 = 0,
                }),
                /// offset: 0x0f
                reserved16: [1]u8,
                /// MODE1 Synchronization Busy Status
                /// offset: 0x10
                SYNCBUSY: mmio.Mmio(packed struct(u32) {
                    /// Software Reset Bit Busy
                    SWRST: u1,
                    /// Enable Bit Busy
                    ENABLE: u1,
                    /// FREQCORR Register Busy
                    FREQCORR: u1,
                    /// COUNT Register Busy
                    COUNT: u1,
                    /// PER Register Busy
                    PER: u1,
                    /// COMP 0 Register Busy
                    COMP0: u1,
                    /// COMP 1 Register Busy
                    COMP1: u1,
                    /// COMP 2 Register Busy
                    COMP2: u1,
                    /// COMP 3 Register Busy
                    COMP3: u1,
                    reserved15: u6 = 0,
                    /// Count Synchronization Enable Bit Busy
                    COUNTSYNC: u1,
                    /// General Purpose 0 Register Busy
                    GP0: u1,
                    /// General Purpose 1 Register Busy
                    GP1: u1,
                    /// General Purpose 2 Register Busy
                    GP2: u1,
                    /// General Purpose 3 Register Busy
                    GP3: u1,
                    padding: u12 = 0,
                }),
                /// Frequency Correction
                /// offset: 0x14
                FREQCORR: mmio.Mmio(packed struct(u8) {
                    /// Correction Value
                    VALUE: u7,
                    /// Correction Sign
                    SIGN: u1,
                }),
                /// offset: 0x15
                reserved24: [3]u8,
                /// MODE1 Counter Value
                /// offset: 0x18
                COUNT: mmio.Mmio(packed struct(u16) {
                    /// Counter Value
                    COUNT: u16,
                }),
                /// offset: 0x1a
                reserved28: [2]u8,
                /// MODE1 Counter Period
                /// offset: 0x1c
                PER: mmio.Mmio(packed struct(u16) {
                    /// Counter Period
                    PER: u16,
                }),
                /// offset: 0x1e
                reserved32: [2]u8,
                /// MODE1 Compare n Value
                /// offset: 0x20
                COMP: [4]mmio.Mmio(packed struct(u16) {
                    /// Compare Value
                    COMP: u16,
                }),
                /// offset: 0x28
                reserved64: [24]u8,
                /// General Purpose
                /// offset: 0x40
                GP: [4]mmio.Mmio(packed struct(u32) {
                    /// General Purpose
                    GP: u32,
                }),
                /// offset: 0x50
                reserved96: [16]u8,
                /// Tamper Control
                /// offset: 0x60
                TAMPCTRL: mmio.Mmio(packed struct(u32) {
                    /// Tamper Input 0 Action
                    IN0ACT: RTC_TAMPCTRL__IN0ACT,
                    /// Tamper Input 1 Action
                    IN1ACT: RTC_TAMPCTRL__IN1ACT,
                    /// Tamper Input 2 Action
                    IN2ACT: RTC_TAMPCTRL__IN2ACT,
                    /// Tamper Input 3 Action
                    IN3ACT: RTC_TAMPCTRL__IN3ACT,
                    /// Tamper Input 4 Action
                    IN4ACT: RTC_TAMPCTRL__IN4ACT,
                    reserved16: u6 = 0,
                    /// Tamper Level Select 0
                    TAMLVL0: u1,
                    /// Tamper Level Select 1
                    TAMLVL1: u1,
                    /// Tamper Level Select 2
                    TAMLVL2: u1,
                    /// Tamper Level Select 3
                    TAMLVL3: u1,
                    /// Tamper Level Select 4
                    TAMLVL4: u1,
                    reserved24: u3 = 0,
                    /// Debouncer Enable 0
                    DEBNC0: u1,
                    /// Debouncer Enable 1
                    DEBNC1: u1,
                    /// Debouncer Enable 2
                    DEBNC2: u1,
                    /// Debouncer Enable 3
                    DEBNC3: u1,
                    /// Debouncer Enable 4
                    DEBNC4: u1,
                    padding: u3 = 0,
                }),
                /// MODE1 Timestamp
                /// offset: 0x64
                TIMESTAMP: mmio.Mmio(packed struct(u32) {
                    /// Count Timestamp Value
                    COUNT: u16,
                    padding: u16 = 0,
                }),
                /// Tamper ID
                /// offset: 0x68
                TAMPID: mmio.Mmio(packed struct(u32) {
                    /// Tamper Input 0 Detected
                    TAMPID0: u1,
                    /// Tamper Input 1 Detected
                    TAMPID1: u1,
                    /// Tamper Input 2 Detected
                    TAMPID2: u1,
                    /// Tamper Input 3 Detected
                    TAMPID3: u1,
                    /// Tamper Input 4 Detected
                    TAMPID4: u1,
                    reserved31: u26 = 0,
                    /// Tamper Event Detected
                    TAMPEVT: u1,
                }),
                /// offset: 0x6c
                reserved128: [20]u8,
                /// Backup
                /// offset: 0x80
                BKUP: [8]mmio.Mmio(packed struct(u32) {
                    /// Backup
                    BKUP: u32,
                }),
            },
            MODE2: extern struct {
                /// MODE2 Control A
                /// offset: 0x00
                CTRLA: mmio.Mmio(packed struct(u16) {
                    /// Software Reset
                    SWRST: u1,
                    /// Enable
                    ENABLE: u1,
                    /// Operating Mode
                    MODE: RTC_MODE2_CTRLA__MODE,
                    reserved6: u2 = 0,
                    /// Clock Representation
                    CLKREP: u1,
                    /// Clear on Match
                    MATCHCLR: u1,
                    /// Prescaler
                    PRESCALER: RTC_MODE2_CTRLA__PRESCALER,
                    reserved13: u1 = 0,
                    /// BKUP Registers Reset On Tamper Enable
                    BKTRST: u1,
                    /// GP Registers Reset On Tamper Enable
                    GPTRST: u1,
                    /// Clock Read Synchronization Enable
                    CLOCKSYNC: u1,
                }),
                /// MODE2 Control B
                /// offset: 0x02
                CTRLB: mmio.Mmio(packed struct(u16) {
                    /// General Purpose 0 Enable
                    GP0EN: u1,
                    /// General Purpose 2 Enable
                    GP2EN: u1,
                    reserved4: u2 = 0,
                    /// Debouncer Majority Enable
                    DEBMAJ: u1,
                    /// Debouncer Asynchronous Enable
                    DEBASYNC: u1,
                    /// RTC Output Enable
                    RTCOUT: u1,
                    /// DMA Enable
                    DMAEN: u1,
                    /// Debounce Freqnuency
                    DEBF: RTC_MODE2_CTRLB__DEBF,
                    reserved12: u1 = 0,
                    /// Active Layer Freqnuency
                    ACTF: RTC_MODE2_CTRLB__ACTF,
                    padding: u1 = 0,
                }),
                /// MODE2 Event Control
                /// offset: 0x04
                EVCTRL: mmio.Mmio(packed struct(u32) {
                    /// Periodic Interval 0 Event Output Enable
                    PEREO0: u1,
                    /// Periodic Interval 1 Event Output Enable
                    PEREO1: u1,
                    /// Periodic Interval 2 Event Output Enable
                    PEREO2: u1,
                    /// Periodic Interval 3 Event Output Enable
                    PEREO3: u1,
                    /// Periodic Interval 4 Event Output Enable
                    PEREO4: u1,
                    /// Periodic Interval 5 Event Output Enable
                    PEREO5: u1,
                    /// Periodic Interval 6 Event Output Enable
                    PEREO6: u1,
                    /// Periodic Interval 7 Event Output Enable
                    PEREO7: u1,
                    /// Alarm 0 Event Output Enable
                    ALARMEO0: u1,
                    /// Alarm 1 Event Output Enable
                    ALARMEO1: u1,
                    reserved14: u4 = 0,
                    /// Tamper Event Output Enable
                    TAMPEREO: u1,
                    /// Overflow Event Output Enable
                    OVFEO: u1,
                    /// Tamper Event Input Enable
                    TAMPEVEI: u1,
                    padding: u15 = 0,
                }),
                /// MODE2 Interrupt Enable Clear
                /// offset: 0x08
                INTENCLR: mmio.Mmio(packed struct(u16) {
                    /// Periodic Interval 0 Interrupt Enable
                    PER0: u1,
                    /// Periodic Interval 1 Interrupt Enable
                    PER1: u1,
                    /// Periodic Interval 2 Interrupt Enable
                    PER2: u1,
                    /// Periodic Interval 3 Interrupt Enable
                    PER3: u1,
                    /// Periodic Interval 4 Interrupt Enable
                    PER4: u1,
                    /// Periodic Interval 5 Interrupt Enable
                    PER5: u1,
                    /// Periodic Interval 6 Interrupt Enable
                    PER6: u1,
                    /// Periodic Interval 7 Interrupt Enable
                    PER7: u1,
                    /// Alarm 0 Interrupt Enable
                    ALARM0: u1,
                    /// Alarm 1 Interrupt Enable
                    ALARM1: u1,
                    reserved14: u4 = 0,
                    /// Tamper Enable
                    TAMPER: u1,
                    /// Overflow Interrupt Enable
                    OVF: u1,
                }),
                /// MODE2 Interrupt Enable Set
                /// offset: 0x0a
                INTENSET: mmio.Mmio(packed struct(u16) {
                    /// Periodic Interval 0 Enable
                    PER0: u1,
                    /// Periodic Interval 1 Enable
                    PER1: u1,
                    /// Periodic Interval 2 Enable
                    PER2: u1,
                    /// Periodic Interval 3 Enable
                    PER3: u1,
                    /// Periodic Interval 4 Enable
                    PER4: u1,
                    /// Periodic Interval 5 Enable
                    PER5: u1,
                    /// Periodic Interval 6 Enable
                    PER6: u1,
                    /// Periodic Interval 7 Enable
                    PER7: u1,
                    /// Alarm 0 Interrupt Enable
                    ALARM0: u1,
                    /// Alarm 1 Interrupt Enable
                    ALARM1: u1,
                    reserved14: u4 = 0,
                    /// Tamper Enable
                    TAMPER: u1,
                    /// Overflow Interrupt Enable
                    OVF: u1,
                }),
                /// MODE2 Interrupt Flag Status and Clear
                /// offset: 0x0c
                INTFLAG: mmio.Mmio(packed struct(u16) {
                    /// Periodic Interval 0
                    PER0: u1,
                    /// Periodic Interval 1
                    PER1: u1,
                    /// Periodic Interval 2
                    PER2: u1,
                    /// Periodic Interval 3
                    PER3: u1,
                    /// Periodic Interval 4
                    PER4: u1,
                    /// Periodic Interval 5
                    PER5: u1,
                    /// Periodic Interval 6
                    PER6: u1,
                    /// Periodic Interval 7
                    PER7: u1,
                    /// Alarm 0
                    ALARM0: u1,
                    /// Alarm 1
                    ALARM1: u1,
                    reserved14: u4 = 0,
                    /// Tamper
                    TAMPER: u1,
                    /// Overflow
                    OVF: u1,
                }),
                /// Debug Control
                /// offset: 0x0e
                DBGCTRL: mmio.Mmio(packed struct(u8) {
                    /// Run During Debug
                    DBGRUN: u1,
                    padding: u7 = 0,
                }),
                /// offset: 0x0f
                reserved16: [1]u8,
                /// MODE2 Synchronization Busy Status
                /// offset: 0x10
                SYNCBUSY: mmio.Mmio(packed struct(u32) {
                    /// Software Reset Bit Busy
                    SWRST: u1,
                    /// Enable Bit Busy
                    ENABLE: u1,
                    /// FREQCORR Register Busy
                    FREQCORR: u1,
                    /// CLOCK Register Busy
                    CLOCK: u1,
                    reserved5: u1 = 0,
                    /// ALARM 0 Register Busy
                    ALARM0: u1,
                    /// ALARM 1 Register Busy
                    ALARM1: u1,
                    reserved11: u4 = 0,
                    /// MASK 0 Register Busy
                    MASK0: u1,
                    /// MASK 1 Register Busy
                    MASK1: u1,
                    reserved15: u2 = 0,
                    /// Clock Synchronization Enable Bit Busy
                    CLOCKSYNC: u1,
                    /// General Purpose 0 Register Busy
                    GP0: u1,
                    /// General Purpose 1 Register Busy
                    GP1: u1,
                    /// General Purpose 2 Register Busy
                    GP2: u1,
                    /// General Purpose 3 Register Busy
                    GP3: u1,
                    padding: u12 = 0,
                }),
                /// Frequency Correction
                /// offset: 0x14
                FREQCORR: mmio.Mmio(packed struct(u8) {
                    /// Correction Value
                    VALUE: u7,
                    /// Correction Sign
                    SIGN: u1,
                }),
                /// offset: 0x15
                reserved24: [3]u8,
                /// MODE2 Clock Value
                /// offset: 0x18
                CLOCK: mmio.Mmio(packed struct(u32) {
                    /// Second
                    SECOND: u6,
                    /// Minute
                    MINUTE: u6,
                    /// Hour
                    HOUR: RTC_MODE2_CLOCK__HOUR,
                    /// Day
                    DAY: u5,
                    /// Month
                    MONTH: u4,
                    /// Year
                    YEAR: u6,
                }),
                /// offset: 0x1c
                reserved64: [36]u8,
                /// General Purpose
                /// offset: 0x40
                GP: [4]mmio.Mmio(packed struct(u32) {
                    /// General Purpose
                    GP: u32,
                }),
                /// offset: 0x50
                reserved96: [16]u8,
                /// Tamper Control
                /// offset: 0x60
                TAMPCTRL: mmio.Mmio(packed struct(u32) {
                    /// Tamper Input 0 Action
                    IN0ACT: RTC_TAMPCTRL__IN0ACT,
                    /// Tamper Input 1 Action
                    IN1ACT: RTC_TAMPCTRL__IN1ACT,
                    /// Tamper Input 2 Action
                    IN2ACT: RTC_TAMPCTRL__IN2ACT,
                    /// Tamper Input 3 Action
                    IN3ACT: RTC_TAMPCTRL__IN3ACT,
                    /// Tamper Input 4 Action
                    IN4ACT: RTC_TAMPCTRL__IN4ACT,
                    reserved16: u6 = 0,
                    /// Tamper Level Select 0
                    TAMLVL0: u1,
                    /// Tamper Level Select 1
                    TAMLVL1: u1,
                    /// Tamper Level Select 2
                    TAMLVL2: u1,
                    /// Tamper Level Select 3
                    TAMLVL3: u1,
                    /// Tamper Level Select 4
                    TAMLVL4: u1,
                    reserved24: u3 = 0,
                    /// Debouncer Enable 0
                    DEBNC0: u1,
                    /// Debouncer Enable 1
                    DEBNC1: u1,
                    /// Debouncer Enable 2
                    DEBNC2: u1,
                    /// Debouncer Enable 3
                    DEBNC3: u1,
                    /// Debouncer Enable 4
                    DEBNC4: u1,
                    padding: u3 = 0,
                }),
                /// MODE2 Timestamp
                /// offset: 0x64
                TIMESTAMP: mmio.Mmio(packed struct(u32) {
                    /// Second Timestamp Value
                    SECOND: u6,
                    /// Minute Timestamp Value
                    MINUTE: u6,
                    /// Hour Timestamp Value
                    HOUR: RTC_MODE2_TIMESTAMP__HOUR,
                    /// Day Timestamp Value
                    DAY: u5,
                    /// Month Timestamp Value
                    MONTH: u4,
                    /// Year Timestamp Value
                    YEAR: u6,
                }),
                /// Tamper ID
                /// offset: 0x68
                TAMPID: mmio.Mmio(packed struct(u32) {
                    /// Tamper Input 0 Detected
                    TAMPID0: u1,
                    /// Tamper Input 1 Detected
                    TAMPID1: u1,
                    /// Tamper Input 2 Detected
                    TAMPID2: u1,
                    /// Tamper Input 3 Detected
                    TAMPID3: u1,
                    /// Tamper Input 4 Detected
                    TAMPID4: u1,
                    reserved31: u26 = 0,
                    /// Tamper Event Detected
                    TAMPEVT: u1,
                }),
                /// offset: 0x6c
                reserved128: [20]u8,
                /// Backup
                /// offset: 0x80
                BKUP: [8]mmio.Mmio(packed struct(u32) {
                    /// Backup
                    BKUP: u32,
                }),
            },
        };

        pub const SDHC = extern struct {
            pub const SDHC_ACESR__ACMD12NE = enum(u1) {
                /// Executed
                EXEC = 0x0,
                /// Not executed
                NOT_EXEC = 0x1,
            };

            pub const SDHC_ACESR__ACMDCRC = enum(u1) {
                /// No error
                NO = 0x0,
                /// CRC Error Generated
                YES = 0x1,
            };

            pub const SDHC_ACESR__ACMDEND = enum(u1) {
                /// No error
                NO = 0x0,
                /// End Bit Error Generated
                YES = 0x1,
            };

            pub const SDHC_ACESR__ACMDIDX = enum(u1) {
                /// No error
                NO = 0x0,
                /// Error
                YES = 0x1,
            };

            pub const SDHC_ACESR__ACMDTEO = enum(u1) {
                /// No error
                NO = 0x0,
                /// Timeout
                YES = 0x1,
            };

            pub const SDHC_ACESR__CMDNI = enum(u1) {
                /// No error
                OK = 0x0,
                /// Not Issued
                NOT_ISSUED = 0x1,
            };

            pub const SDHC_ACR__BMAX = enum(u2) {
                INCR16 = 0x0,
                INCR8 = 0x1,
                INCR4 = 0x2,
                SINGLE = 0x3,
            };

            pub const SDHC_AESR__ERRST = enum(u2) {
                /// ST_STOP (Stop DMA)
                STOP = 0x0,
                /// ST_FDS (Fetch Descriptor)
                FDS = 0x1,
                /// ST_TFR (Transfer Data)
                TFR = 0x3,
                _,
            };

            pub const SDHC_AESR__LMIS = enum(u1) {
                /// No Error
                NO = 0x0,
                /// Error
                YES = 0x1,
            };

            pub const SDHC_BGCR__CONTR = enum(u1) {
                /// Not affected
                GO_ON = 0x0,
                /// Restart
                RESTART = 0x1,
            };

            pub const SDHC_BGCR__INTBG = enum(u1) {
                /// Disabled
                DISABLED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_BGCR__RWCTRL = enum(u1) {
                /// Disable Read Wait Control
                DISABLE = 0x0,
                /// Enable Read Wait Control
                ENABLE = 0x1,
            };

            pub const SDHC_BGCR__STPBGR = enum(u1) {
                /// Transfer
                TRANSFER = 0x0,
                /// Stop
                STOP = 0x1,
            };

            pub const SDHC_BSR__BOUNDARY = enum(u3) {
                /// 4k bytes
                @"4K" = 0x0,
                /// 8k bytes
                @"8K" = 0x1,
                /// 16k bytes
                @"16K" = 0x2,
                /// 32k bytes
                @"32K" = 0x3,
                /// 64k bytes
                @"64K" = 0x4,
                /// 128k bytes
                @"128K" = 0x5,
                /// 256k bytes
                @"256K" = 0x6,
                /// 512k bytes
                @"512K" = 0x7,
            };

            pub const SDHC_CA0R__ADMA2SUP = enum(u1) {
                /// ADMA2 not Supported
                NO = 0x0,
                /// ADMA2 Supported
                YES = 0x1,
            };

            pub const SDHC_CA0R__ASINTSUP = enum(u1) {
                /// Asynchronous Interrupt not Supported
                NO = 0x0,
                /// Asynchronous Interrupt supported
                YES = 0x1,
            };

            pub const SDHC_CA0R__BASECLKF = enum(u1) {
                /// Get information via another method
                OTHER = 0x0,
                _,
            };

            pub const SDHC_CA0R__ED8SUP = enum(u1) {
                /// 8-bit Bus Width not Supported
                NO = 0x0,
                /// 8-bit Bus Width Supported
                YES = 0x1,
            };

            pub const SDHC_CA0R__HSSUP = enum(u1) {
                /// High Speed not Supported
                NO = 0x0,
                /// High Speed Supported
                YES = 0x1,
            };

            pub const SDHC_CA0R__MAXBLKL = enum(u1) {
                /// 512 bytes
                @"512" = 0x0,
                _,
            };

            pub const SDHC_CA0R__SB64SUP = enum(u1) {
                /// 32-bit Address Descriptors and System Bus
                NO = 0x0,
                /// 64-bit Address Descriptors and System Bus
                YES = 0x1,
            };

            pub const SDHC_CA0R__SDMASUP = enum(u1) {
                /// SDMA not Supported
                NO = 0x0,
                /// SDMA Supported
                YES = 0x1,
            };

            pub const SDHC_CA0R__SLTYPE = enum(u1) {
                /// Removable Card Slot
                REMOVABLE = 0x0,
                /// Embedded Slot for One Device
                EMBEDDED = 0x1,
            };

            pub const SDHC_CA0R__SRSUP = enum(u1) {
                /// Suspend/Resume not Supported
                NO = 0x0,
                /// Suspend/Resume Supported
                YES = 0x1,
            };

            pub const SDHC_CA0R__TEOCLKF = enum(u1) {
                /// Get information via another method
                OTHER = 0x0,
                _,
            };

            pub const SDHC_CA0R__TEOCLKU = enum(u1) {
                /// KHz
                KHZ = 0x0,
                /// MHz
                MHZ = 0x1,
            };

            pub const SDHC_CA0R__V18VSUP = enum(u1) {
                /// 1.8V Not Supported
                NO = 0x0,
                /// 1.8V Supported
                YES = 0x1,
            };

            pub const SDHC_CA0R__V30VSUP = enum(u1) {
                /// 3.0V Not Supported
                NO = 0x0,
                /// 3.0V Supported
                YES = 0x1,
            };

            pub const SDHC_CA0R__V33VSUP = enum(u1) {
                /// 3.3V Not Supported
                NO = 0x0,
                /// 3.3V Supported
                YES = 0x1,
            };

            pub const SDHC_CA1R__CLKMULT = enum(u1) {
                /// Clock Multiplier is Not Supported
                NO = 0x0,
                _,
            };

            pub const SDHC_CA1R__DDR50SUP = enum(u1) {
                /// DDR50 is Not Supported
                NO = 0x0,
                /// DDR50 is Supported
                YES = 0x1,
            };

            pub const SDHC_CA1R__DRVASUP = enum(u1) {
                /// Driver Type A is Not Supported
                NO = 0x0,
                /// Driver Type A is Supported
                YES = 0x1,
            };

            pub const SDHC_CA1R__DRVCSUP = enum(u1) {
                /// Driver Type C is Not Supported
                NO = 0x0,
                /// Driver Type C is Supported
                YES = 0x1,
            };

            pub const SDHC_CA1R__DRVDSUP = enum(u1) {
                /// Driver Type D is Not Supported
                NO = 0x0,
                /// Driver Type D is Supported
                YES = 0x1,
            };

            pub const SDHC_CA1R__SDR104SUP = enum(u1) {
                /// SDR104 is Not Supported
                NO = 0x0,
                /// SDR104 is Supported
                YES = 0x1,
            };

            pub const SDHC_CA1R__SDR50SUP = enum(u1) {
                /// SDR50 is Not Supported
                NO = 0x0,
                /// SDR50 is Supported
                YES = 0x1,
            };

            pub const SDHC_CA1R__TCNTRT = enum(u4) {
                /// Re-Tuning Timer disabled
                DISABLED = 0x0,
                /// 1 second
                @"1S" = 0x1,
                /// 2 seconds
                @"2S" = 0x2,
                /// 4 seconds
                @"4S" = 0x3,
                /// 8 seconds
                @"8S" = 0x4,
                /// 16 seconds
                @"16S" = 0x5,
                /// 32 seconds
                @"32S" = 0x6,
                /// 64 seconds
                @"64S" = 0x7,
                /// 128 seconds
                @"128S" = 0x8,
                /// 256 seconds
                @"256S" = 0x9,
                /// 512 seconds
                @"512S" = 0xa,
                /// 1024 seconds
                @"1024S" = 0xb,
                /// Get information from other source
                OTHER = 0xf,
                _,
            };

            pub const SDHC_CA1R__TSDR50 = enum(u1) {
                /// SDR50 does not require tuning
                NO = 0x0,
                /// SDR50 requires tuning
                YES = 0x1,
            };

            pub const SDHC_CACR__KEY = enum(u7) {
                /// Key
                KEY = 0x46,
                _,
            };

            pub const SDHC_CC2R__FSDCLKD = enum(u1) {
                /// No effect
                NOEFFECT = 0x0,
                /// SDCLK can be stopped at any time after DATA transfer.SDCLK enable forcing for 8 SDCLK cycles is disabled
                DISABLE = 0x1,
            };

            pub const SDHC_CCR__CLKGSEL = enum(u1) {
                /// Divided Clock Mode
                DIV = 0x0,
                /// Programmable Clock Mode
                PROG = 0x1,
            };

            pub const SDHC_CCR__INTCLKEN = enum(u1) {
                /// Stop
                OFF = 0x0,
                /// Oscillate
                ON = 0x1,
            };

            pub const SDHC_CCR__INTCLKS = enum(u1) {
                /// Not Ready
                NOT_READY = 0x0,
                /// Ready
                READY = 0x1,
            };

            pub const SDHC_CCR__SDCLKEN = enum(u1) {
                /// Disable
                DISABLE = 0x0,
                /// Enable
                ENABLE = 0x1,
            };

            pub const SDHC_CR__CMDCCEN = enum(u1) {
                /// Disable
                DISABLE = 0x0,
                /// Enable
                ENABLE = 0x1,
            };

            pub const SDHC_CR__CMDICEN = enum(u1) {
                /// Disable
                DISABLE = 0x0,
                /// Enable
                ENABLE = 0x1,
            };

            pub const SDHC_CR__CMDTYP = enum(u2) {
                /// Other commands
                NORMAL = 0x0,
                /// CMD52 for writing Bus Suspend in CCCR
                SUSPEND = 0x1,
                /// CMD52 for writing Function Select in CCCR
                RESUME = 0x2,
                /// CMD12, CMD52 for writing I/O Abort in CCCR
                ABORT = 0x3,
            };

            pub const SDHC_CR__DPSEL = enum(u1) {
                /// No Data Present
                NO_DATA = 0x0,
                /// Data Present
                DATA = 0x1,
            };

            pub const SDHC_CR__RESPTYP = enum(u2) {
                /// No response
                NONE = 0x0,
                /// 136-bit response
                @"136_BIT" = 0x1,
                /// 48-bit response
                @"48_BIT" = 0x2,
                /// 48-bit response check busy after response
                @"48_BIT_BUSY" = 0x3,
            };

            pub const SDHC_DBGR__NIDBG = enum(u1) {
                /// Debugging is intrusive (reads of BDPR from debugger are considered and increment the internal buffer pointer)
                IDBG = 0x0,
                /// Debugging is not intrusive (reads of BDPR from debugger are discarded and do not increment the internal buffer pointer)
                NIDBG = 0x1,
            };

            pub const SDHC_EISIER__ACMD = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_EISIER__ADMA = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_EISIER__CMDCRC = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_EISIER__CMDEND = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_EISIER__CMDIDX = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_EISIER__CMDTEO = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_EISIER__CURLIM = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_EISIER__DATCRC = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_EISIER__DATEND = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_EISIER__DATTEO = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_EISTER__ACMD = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_EISTER__ADMA = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_EISTER__CMDCRC = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_EISTER__CMDEND = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_EISTER__CMDIDX = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_EISTER__CMDTEO = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_EISTER__CURLIM = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_EISTER__DATCRC = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_EISTER__DATEND = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_EISTER__DATTEO = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_EISTR__ACMD = enum(u1) {
                /// No Error
                NO = 0x0,
                /// Error
                YES = 0x1,
            };

            pub const SDHC_EISTR__ADMA = enum(u1) {
                /// No Error
                NO = 0x0,
                /// Error
                YES = 0x1,
            };

            pub const SDHC_EISTR__BOOTAE = enum(u1) {
                /// FIFO contains at least one byte
                FIFONOTEMPTY = 0x0,
                /// FIFO is empty
                FIFOEMPTY = 0x1,
            };

            pub const SDHC_EISTR__CMDCRC = enum(u1) {
                /// No Error
                NO = 0x0,
                /// CRC Error Generated
                YES = 0x1,
            };

            pub const SDHC_EISTR__CMDEND = enum(u1) {
                /// No error
                NO = 0x0,
                /// End Bit Error Generated
                YES = 0x1,
            };

            pub const SDHC_EISTR__CMDIDX = enum(u1) {
                /// No Error
                NO = 0x0,
                /// Error
                YES = 0x1,
            };

            pub const SDHC_EISTR__CMDTEO = enum(u1) {
                /// No Error
                NO = 0x0,
                /// Timeout
                YES = 0x1,
            };

            pub const SDHC_EISTR__CURLIM = enum(u1) {
                /// No Error
                NO = 0x0,
                /// Power Fail
                YES = 0x1,
            };

            pub const SDHC_EISTR__DATCRC = enum(u1) {
                /// No Error
                NO = 0x0,
                /// Error
                YES = 0x1,
            };

            pub const SDHC_EISTR__DATEND = enum(u1) {
                /// No Error
                NO = 0x0,
                /// Error
                YES = 0x1,
            };

            pub const SDHC_EISTR__DATTEO = enum(u1) {
                /// No Error
                NO = 0x0,
                /// Timeout
                YES = 0x1,
            };

            pub const SDHC_FERACES__ACMD12NE = enum(u1) {
                /// No Interrupt
                NO = 0x0,
                /// Interrupt is generated
                YES = 0x1,
            };

            pub const SDHC_FERACES__ACMDCRC = enum(u1) {
                /// No Interrupt
                NO = 0x0,
                /// Interrupt is generated
                YES = 0x1,
            };

            pub const SDHC_FERACES__ACMDEND = enum(u1) {
                /// No Interrupt
                NO = 0x0,
                /// Interrupt is generated
                YES = 0x1,
            };

            pub const SDHC_FERACES__ACMDIDX = enum(u1) {
                /// No Interrupt
                NO = 0x0,
                /// Interrupt is generated
                YES = 0x1,
            };

            pub const SDHC_FERACES__ACMDTEO = enum(u1) {
                /// No Interrupt
                NO = 0x0,
                /// Interrupt is generated
                YES = 0x1,
            };

            pub const SDHC_FERACES__CMDNI = enum(u1) {
                /// No Interrupt
                NO = 0x0,
                /// Interrupt is generated
                YES = 0x1,
            };

            pub const SDHC_FEREIS__ACMD = enum(u1) {
                /// No Interrupt
                NO = 0x0,
                /// Interrupt is generated
                YES = 0x1,
            };

            pub const SDHC_FEREIS__ADMA = enum(u1) {
                /// No Interrupt
                NO = 0x0,
                /// Interrupt is generated
                YES = 0x1,
            };

            pub const SDHC_FEREIS__BOOTAE = enum(u1) {
                /// No Interrupt
                NO = 0x0,
                /// Interrupt is generated
                YES = 0x1,
            };

            pub const SDHC_FEREIS__CMDCRC = enum(u1) {
                /// No Interrupt
                NO = 0x0,
                /// Interrupt is generated
                YES = 0x1,
            };

            pub const SDHC_FEREIS__CMDEND = enum(u1) {
                /// No Interrupt
                NO = 0x0,
                /// Interrupt is generated
                YES = 0x1,
            };

            pub const SDHC_FEREIS__CMDIDX = enum(u1) {
                /// No Interrupt
                NO = 0x0,
                /// Interrupt is generated
                YES = 0x1,
            };

            pub const SDHC_FEREIS__CMDTEO = enum(u1) {
                /// No Interrupt
                NO = 0x0,
                /// Interrupt is generated
                YES = 0x1,
            };

            pub const SDHC_FEREIS__CURLIM = enum(u1) {
                /// No Interrupt
                NO = 0x0,
                /// Interrupt is generated
                YES = 0x1,
            };

            pub const SDHC_FEREIS__DATCRC = enum(u1) {
                /// No Interrupt
                NO = 0x0,
                /// Interrupt is generated
                YES = 0x1,
            };

            pub const SDHC_FEREIS__DATEND = enum(u1) {
                /// No Interrupt
                NO = 0x0,
                /// Interrupt is generated
                YES = 0x1,
            };

            pub const SDHC_FEREIS__DATTEO = enum(u1) {
                /// No Interrupt
                NO = 0x0,
                /// Interrupt is generated
                YES = 0x1,
            };

            pub const SDHC_HC1R__CARDDSEL = enum(u1) {
                /// SDCD# is selected (for normal use)
                NORMAL = 0x0,
                /// The Card Select Test Level is selected (for test purpose)
                TEST = 0x1,
            };

            pub const SDHC_HC1R__CARDDTL = enum(u1) {
                /// No Card
                NO = 0x0,
                /// Card Inserted
                YES = 0x1,
            };

            pub const SDHC_HC1R__DMASEL = enum(u2) {
                /// SDMA is selected
                SDMA = 0x0,
                /// 32-bit Address ADMA2 is selected
                @"32BIT" = 0x2,
                _,
            };

            pub const SDHC_HC1R__DW = enum(u1) {
                /// 1-bit mode
                @"1BIT" = 0x0,
                /// 4-bit mode
                @"4BIT" = 0x1,
            };

            pub const SDHC_HC1R__HSEN = enum(u1) {
                /// Normal Speed mode
                NORMAL = 0x0,
                /// High Speed mode
                HIGH = 0x1,
            };

            pub const SDHC_HC1R__LEDCTRL = enum(u1) {
                /// LED off
                OFF = 0x0,
                /// LED on
                ON = 0x1,
            };

            pub const SDHC_HC2R__ASINTEN = enum(u1) {
                /// Disabled
                DISABLED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_HC2R__DRVSEL = enum(u2) {
                /// Driver Type B is Selected (Default)
                B = 0x0,
                /// Driver Type A is Selected
                A = 0x1,
                /// Driver Type C is Selected
                C = 0x2,
                /// Driver Type D is Selected
                D = 0x3,
            };

            pub const SDHC_HC2R__EXTUN = enum(u1) {
                /// Not Tuned or Tuning Completed
                NO = 0x0,
                /// Execute Tuning
                REQUESTED = 0x1,
            };

            pub const SDHC_HC2R__HS200EN = enum(u3) {
                /// SDR12
                SDR12 = 0x0,
                /// SDR25
                SDR25 = 0x1,
                /// SDR50
                SDR50 = 0x2,
                /// SDR104
                SDR104 = 0x3,
                /// DDR50
                DDR50 = 0x4,
                _,
            };

            pub const SDHC_HC2R__PVALEN = enum(u1) {
                /// SDCLK and Driver Strength are controlled by Host Controller
                HOST = 0x0,
                /// Automatic Selection by Preset Value is Enabled
                AUTO = 0x1,
            };

            pub const SDHC_HC2R__SLCKSEL = enum(u1) {
                /// Fixed clock is used to sample data
                FIXED = 0x0,
                /// Tuned clock is used to sample data
                TUNED = 0x1,
            };

            pub const SDHC_HC2R__UHSMS = enum(u3) {
                /// SDR12
                SDR12 = 0x0,
                /// SDR25
                SDR25 = 0x1,
                /// SDR50
                SDR50 = 0x2,
                /// SDR104
                SDR104 = 0x3,
                /// DDR50
                DDR50 = 0x4,
                _,
            };

            pub const SDHC_HC2R__VS18EN = enum(u1) {
                /// 3.3V Signaling
                S33V = 0x0,
                /// 1.8V Signaling
                S18V = 0x1,
            };

            pub const SDHC_MC1R__CMDTYP = enum(u2) {
                /// Not a MMC specific command
                NORMAL = 0x0,
                /// Wait IRQ Command
                WAITIRQ = 0x1,
                /// Stream Command
                STREAM = 0x2,
                /// Boot Command
                BOOT = 0x3,
            };

            pub const SDHC_MCCAR__MAXCUR18V = enum(u2) {
                /// Get information via another method
                OTHER = 0x0,
                /// 4mA
                @"4MA" = 0x1,
                /// 8mA
                @"8MA" = 0x2,
                /// 12mA
                @"12MA" = 0x3,
            };

            pub const SDHC_MCCAR__MAXCUR30V = enum(u2) {
                /// Get information via another method
                OTHER = 0x0,
                /// 4mA
                @"4MA" = 0x1,
                /// 8mA
                @"8MA" = 0x2,
                /// 12mA
                @"12MA" = 0x3,
            };

            pub const SDHC_MCCAR__MAXCUR33V = enum(u2) {
                /// Get information via another method
                OTHER = 0x0,
                /// 4mA
                @"4MA" = 0x1,
                /// 8mA
                @"8MA" = 0x2,
                /// 12mA
                @"12MA" = 0x3,
            };

            pub const SDHC_NISIER__BLKGE = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_NISIER__BRDRDY = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_NISIER__BWRRDY = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_NISIER__CINS = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_NISIER__CINT = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_NISIER__CMDC = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_NISIER__CREM = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_NISIER__DMAINT = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_NISIER__TRFC = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_NISTER__BLKGE = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_NISTER__BRDRDY = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_NISTER__BWRRDY = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_NISTER__CINS = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_NISTER__CINT = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_NISTER__CMDC = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_NISTER__CREM = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_NISTER__DMAINT = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_NISTER__TRFC = enum(u1) {
                /// Masked
                MASKED = 0x0,
                /// Enabled
                ENABLED = 0x1,
            };

            pub const SDHC_NISTR__BLKGE = enum(u1) {
                /// No Block Gap Event
                NO = 0x0,
                /// Transaction stopped at block gap
                STOP = 0x1,
            };

            pub const SDHC_NISTR__BRDRDY = enum(u1) {
                /// Not ready to read buffer
                NO = 0x0,
                /// Ready to read buffer
                YES = 0x1,
            };

            pub const SDHC_NISTR__BWRRDY = enum(u1) {
                /// Not ready to write buffer
                NO = 0x0,
                /// Ready to write buffer
                YES = 0x1,
            };

            pub const SDHC_NISTR__CINS = enum(u1) {
                /// Card state stable or Debouncing
                NO = 0x0,
                /// Card inserted
                YES = 0x1,
            };

            pub const SDHC_NISTR__CINT = enum(u1) {
                /// No Card Interrupt
                NO = 0x0,
                /// Generate Card Interrupt
                YES = 0x1,
            };

            pub const SDHC_NISTR__CMDC = enum(u1) {
                /// No command complete
                NO = 0x0,
                /// Command complete
                YES = 0x1,
            };

            pub const SDHC_NISTR__CREM = enum(u1) {
                /// Card state stable or Debouncing
                NO = 0x0,
                /// Card Removed
                YES = 0x1,
            };

            pub const SDHC_NISTR__DMAINT = enum(u1) {
                /// No DMA Interrupt
                NO = 0x0,
                /// DMA Interrupt is generated
                YES = 0x1,
            };

            pub const SDHC_NISTR__ERRINT = enum(u1) {
                /// No Error
                NO = 0x0,
                /// Error
                YES = 0x1,
            };

            pub const SDHC_NISTR__TRFC = enum(u1) {
                /// Not complete
                NO = 0x0,
                /// Command execution is completed
                YES = 0x1,
            };

            pub const SDHC_PCR__SDBPWR = enum(u1) {
                /// Power off
                OFF = 0x0,
                /// Power on
                ON = 0x1,
            };

            pub const SDHC_PCR__SDBVSEL = enum(u3) {
                /// 1.8V (Typ.)
                @"1V8" = 0x5,
                /// 3.0V (Typ.)
                @"3V0" = 0x6,
                /// 3.3V (Typ.)
                @"3V3" = 0x7,
                _,
            };

            pub const SDHC_PSR__BUFRDEN = enum(u1) {
                /// Read disable
                DISABLE = 0x0,
                /// Read enable
                ENABLE = 0x1,
            };

            pub const SDHC_PSR__BUFWREN = enum(u1) {
                /// Write disable
                DISABLE = 0x0,
                /// Write enable
                ENABLE = 0x1,
            };

            pub const SDHC_PSR__CARDDPL = enum(u1) {
                /// No card present (SDCD#=1)
                NO = 0x0,
                /// Card present (SDCD#=0)
                YES = 0x1,
            };

            pub const SDHC_PSR__CARDINS = enum(u1) {
                /// Reset or Debouncing or No Card
                NO = 0x0,
                /// Card inserted
                YES = 0x1,
            };

            pub const SDHC_PSR__CARDSS = enum(u1) {
                /// Reset or Debouncing
                NO = 0x0,
                /// No Card or Insered
                YES = 0x1,
            };

            pub const SDHC_PSR__CMDINHC = enum(u1) {
                /// Can issue command using only CMD line
                CAN = 0x0,
                /// Cannot issue command
                CANNOT = 0x1,
            };

            pub const SDHC_PSR__CMDINHD = enum(u1) {
                /// Can issue command which uses the DAT line
                CAN = 0x0,
                /// Cannot issue command which uses the DAT line
                CANNOT = 0x1,
            };

            pub const SDHC_PSR__DLACT = enum(u1) {
                /// DAT Line Inactive
                INACTIVE = 0x0,
                /// DAT Line Active
                ACTIVE = 0x1,
            };

            pub const SDHC_PSR__RTACT = enum(u1) {
                /// No valid data
                NO = 0x0,
                /// Transferring data
                YES = 0x1,
            };

            pub const SDHC_PSR__RTREQ = enum(u1) {
                /// Fixed or well-tuned sampling clock
                OK = 0x0,
                /// Sampling clock needs re-tuning
                REQUIRED = 0x1,
            };

            pub const SDHC_PSR__WRPPL = enum(u1) {
                /// Write protected (SDWP#=0)
                PROTECTED = 0x0,
                /// Write enabled (SDWP#=1)
                ENABLED = 0x1,
            };

            pub const SDHC_PSR__WTACT = enum(u1) {
                /// No valid data
                NO = 0x0,
                /// Transferring data
                YES = 0x1,
            };

            pub const SDHC_PVR__CLKGSEL = enum(u1) {
                /// Host Controller Ver2.00 Compatible Clock Generator (Divider)
                DIV = 0x0,
                /// Programmable Clock Generator
                PROG = 0x1,
            };

            pub const SDHC_PVR__DRVSEL = enum(u2) {
                /// Driver Type B is Selected
                B = 0x0,
                /// Driver Type A is Selected
                A = 0x1,
                /// Driver Type C is Selected
                C = 0x2,
                /// Driver Type D is Selected
                D = 0x3,
            };

            pub const SDHC_SRR__SWRSTALL = enum(u1) {
                /// Work
                WORK = 0x0,
                /// Reset
                RESET = 0x1,
            };

            pub const SDHC_SRR__SWRSTCMD = enum(u1) {
                /// Work
                WORK = 0x0,
                /// Reset
                RESET = 0x1,
            };

            pub const SDHC_SRR__SWRSTDAT = enum(u1) {
                /// Work
                WORK = 0x0,
                /// Reset
                RESET = 0x1,
            };

            pub const SDHC_TMR__ACMDEN = enum(u2) {
                /// Auto Command Disabled
                DISABLED = 0x0,
                /// Auto CMD12 Enable
                CMD12 = 0x1,
                /// Auto CMD23 Enable
                CMD23 = 0x2,
                _,
            };

            pub const SDHC_TMR__BCEN = enum(u1) {
                /// Disable
                DISABLE = 0x0,
                /// Enable
                ENABLE = 0x1,
            };

            pub const SDHC_TMR__DMAEN = enum(u1) {
                /// No data transfer or Non DMA data transfer
                DISABLE = 0x0,
                /// DMA data transfer
                ENABLE = 0x1,
            };

            pub const SDHC_TMR__DTDSEL = enum(u1) {
                /// Write (Host to Card)
                WRITE = 0x0,
                /// Read (Card to Host)
                READ = 0x1,
            };

            pub const SDHC_TMR__MSBSEL = enum(u1) {
                /// Single Block
                SINGLE = 0x0,
                /// Multiple Block
                MULTIPLE = 0x1,
            };

            pub const SDHC_WCR__WKENCINS = enum(u1) {
                /// Disable
                DISABLE = 0x0,
                /// Enable
                ENABLE = 0x1,
            };

            pub const SDHC_WCR__WKENCINT = enum(u1) {
                /// Disable
                DISABLE = 0x0,
                /// Enable
                ENABLE = 0x1,
            };

            pub const SDHC_WCR__WKENCREM = enum(u1) {
                /// Disable
                DISABLE = 0x0,
                /// Enable
                ENABLE = 0x1,
            };

            /// SDMA System Address / Argument 2
            /// offset: 0x00
            SSAR: mmio.Mmio(packed struct(u32) {
                /// SDMA System Address
                ADDR: u32,
            }),
            /// Block Size
            /// offset: 0x04
            BSR: mmio.Mmio(packed struct(u16) {
                /// Transfer Block Size
                BLOCKSIZE: u10,
                reserved12: u2 = 0,
                /// SDMA Buffer Boundary
                BOUNDARY: SDHC_BSR__BOUNDARY,
                padding: u1 = 0,
            }),
            /// Block Count
            /// offset: 0x06
            BCR: mmio.Mmio(packed struct(u16) {
                /// Blocks Count for Current Transfer
                BCNT: u16,
            }),
            /// Argument 1
            /// offset: 0x08
            ARG1R: mmio.Mmio(packed struct(u32) {
                /// Argument 1
                ARG: u32,
            }),
            /// Transfer Mode
            /// offset: 0x0c
            TMR: mmio.Mmio(packed struct(u16) {
                /// DMA Enable
                DMAEN: SDHC_TMR__DMAEN,
                /// Block Count Enable
                BCEN: SDHC_TMR__BCEN,
                /// Auto Command Enable
                ACMDEN: SDHC_TMR__ACMDEN,
                /// Data Transfer Direction Selection
                DTDSEL: SDHC_TMR__DTDSEL,
                /// Multi/Single Block Selection
                MSBSEL: SDHC_TMR__MSBSEL,
                padding: u10 = 0,
            }),
            /// Command
            /// offset: 0x0e
            CR: mmio.Mmio(packed struct(u16) {
                /// Response Type
                RESPTYP: SDHC_CR__RESPTYP,
                reserved3: u1 = 0,
                /// Command CRC Check Enable
                CMDCCEN: SDHC_CR__CMDCCEN,
                /// Command Index Check Enable
                CMDICEN: SDHC_CR__CMDICEN,
                /// Data Present Select
                DPSEL: SDHC_CR__DPSEL,
                /// Command Type
                CMDTYP: SDHC_CR__CMDTYP,
                /// Command Index
                CMDIDX: u6,
                padding: u2 = 0,
            }),
            /// Response
            /// offset: 0x10
            RR: [4]mmio.Mmio(packed struct(u32) {
                /// Command Response
                CMDRESP: u32,
            }),
            /// Buffer Data Port
            /// offset: 0x20
            BDPR: mmio.Mmio(packed struct(u32) {
                /// Buffer Data
                BUFDATA: u32,
            }),
            /// Present State
            /// offset: 0x24
            PSR: mmio.Mmio(packed struct(u32) {
                /// Command Inhibit (CMD)
                CMDINHC: SDHC_PSR__CMDINHC,
                /// Command Inhibit (DAT)
                CMDINHD: SDHC_PSR__CMDINHD,
                /// DAT Line Active
                DLACT: SDHC_PSR__DLACT,
                /// Re-Tuning Request
                RTREQ: SDHC_PSR__RTREQ,
                reserved8: u4 = 0,
                /// Write Transfer Active
                WTACT: SDHC_PSR__WTACT,
                /// Read Transfer Active
                RTACT: SDHC_PSR__RTACT,
                /// Buffer Write Enable
                BUFWREN: SDHC_PSR__BUFWREN,
                /// Buffer Read Enable
                BUFRDEN: SDHC_PSR__BUFRDEN,
                reserved16: u4 = 0,
                /// Card Inserted
                CARDINS: SDHC_PSR__CARDINS,
                /// Card State Stable
                CARDSS: SDHC_PSR__CARDSS,
                /// Card Detect Pin Level
                CARDDPL: SDHC_PSR__CARDDPL,
                /// Write Protect Pin Level
                WRPPL: SDHC_PSR__WRPPL,
                /// DAT[3:0] Line Level
                DATLL: u4,
                /// CMD Line Level
                CMDLL: u1,
                padding: u7 = 0,
            }),
            /// Host Control 1
            /// offset: 0x28
            HC1R: mmio.Mmio(packed struct(u8) {
                /// LED Control
                LEDCTRL: SDHC_HC1R__LEDCTRL,
                /// Data Width
                DW: SDHC_HC1R__DW,
                /// High Speed Enable
                HSEN: SDHC_HC1R__HSEN,
                /// DMA Select
                DMASEL: SDHC_HC1R__DMASEL,
                reserved6: u1 = 0,
                /// Card Detect Test Level
                CARDDTL: SDHC_HC1R__CARDDTL,
                /// Card Detect Signal Selection
                CARDDSEL: SDHC_HC1R__CARDDSEL,
            }),
            /// Power Control
            /// offset: 0x29
            PCR: mmio.Mmio(packed struct(u8) {
                /// SD Bus Power
                SDBPWR: SDHC_PCR__SDBPWR,
                /// SD Bus Voltage Select
                SDBVSEL: SDHC_PCR__SDBVSEL,
                padding: u4 = 0,
            }),
            /// Block Gap Control
            /// offset: 0x2a
            BGCR: mmio.Mmio(packed struct(u8) {
                /// Stop at Block Gap Request
                STPBGR: SDHC_BGCR__STPBGR,
                /// Continue Request
                CONTR: SDHC_BGCR__CONTR,
                /// Read Wait Control
                RWCTRL: SDHC_BGCR__RWCTRL,
                /// Interrupt at Block Gap
                INTBG: SDHC_BGCR__INTBG,
                padding: u4 = 0,
            }),
            /// Wakeup Control
            /// offset: 0x2b
            WCR: mmio.Mmio(packed struct(u8) {
                /// Wakeup Event Enable on Card Interrupt
                WKENCINT: SDHC_WCR__WKENCINT,
                /// Wakeup Event Enable on Card Insertion
                WKENCINS: SDHC_WCR__WKENCINS,
                /// Wakeup Event Enable on Card Removal
                WKENCREM: SDHC_WCR__WKENCREM,
                padding: u5 = 0,
            }),
            /// Clock Control
            /// offset: 0x2c
            CCR: mmio.Mmio(packed struct(u16) {
                /// Internal Clock Enable
                INTCLKEN: SDHC_CCR__INTCLKEN,
                /// Internal Clock Stable
                INTCLKS: SDHC_CCR__INTCLKS,
                /// SD Clock Enable
                SDCLKEN: SDHC_CCR__SDCLKEN,
                reserved5: u2 = 0,
                /// Clock Generator Select
                CLKGSEL: SDHC_CCR__CLKGSEL,
                /// Upper Bits of SDCLK Frequency Select
                USDCLKFSEL: u2,
                /// SDCLK Frequency Select
                SDCLKFSEL: u8,
            }),
            /// Timeout Control
            /// offset: 0x2e
            TCR: mmio.Mmio(packed struct(u8) {
                /// Data Timeout Counter Value
                DTCVAL: u4,
                padding: u4 = 0,
            }),
            /// Software Reset
            /// offset: 0x2f
            SRR: mmio.Mmio(packed struct(u8) {
                /// Software Reset For All
                SWRSTALL: SDHC_SRR__SWRSTALL,
                /// Software Reset For CMD Line
                SWRSTCMD: SDHC_SRR__SWRSTCMD,
                /// Software Reset For DAT Line
                SWRSTDAT: SDHC_SRR__SWRSTDAT,
                padding: u5 = 0,
            }),
            /// Normal Interrupt Status
            /// offset: 0x30
            NISTR: mmio.Mmio(packed struct(u16) {
                /// Command Complete
                CMDC: SDHC_NISTR__CMDC,
                /// Transfer Complete
                TRFC: SDHC_NISTR__TRFC,
                /// Block Gap Event
                BLKGE: SDHC_NISTR__BLKGE,
                /// DMA Interrupt
                DMAINT: SDHC_NISTR__DMAINT,
                /// Buffer Write Ready
                BWRRDY: SDHC_NISTR__BWRRDY,
                /// Buffer Read Ready
                BRDRDY: SDHC_NISTR__BRDRDY,
                /// Card Insertion
                CINS: SDHC_NISTR__CINS,
                /// Card Removal
                CREM: SDHC_NISTR__CREM,
                /// Card Interrupt
                CINT: SDHC_NISTR__CINT,
                reserved14: u5 = 0,
                /// Boot Acknowledge Received
                BOOTAR: u1,
                /// Error Interrupt
                ERRINT: SDHC_NISTR__ERRINT,
            }),
            /// Error Interrupt Status
            /// offset: 0x32
            EISTR: mmio.Mmio(packed struct(u16) {
                /// Command Timeout Error
                CMDTEO: SDHC_EISTR__CMDTEO,
                /// Command CRC Error
                CMDCRC: SDHC_EISTR__CMDCRC,
                /// Command End Bit Error
                CMDEND: SDHC_EISTR__CMDEND,
                /// Command Index Error
                CMDIDX: SDHC_EISTR__CMDIDX,
                /// Data Timeout Error
                DATTEO: SDHC_EISTR__DATTEO,
                /// Data CRC Error
                DATCRC: SDHC_EISTR__DATCRC,
                /// Data End Bit Error
                DATEND: SDHC_EISTR__DATEND,
                /// Current Limit Error
                CURLIM: SDHC_EISTR__CURLIM,
                /// Auto CMD Error
                ACMD: SDHC_EISTR__ACMD,
                /// ADMA Error
                ADMA: SDHC_EISTR__ADMA,
                reserved12: u2 = 0,
                /// Boot Acknowledge Error
                BOOTAE: SDHC_EISTR__BOOTAE,
                padding: u3 = 0,
            }),
            /// Normal Interrupt Status Enable
            /// offset: 0x34
            NISTER: mmio.Mmio(packed struct(u16) {
                /// Command Complete Status Enable
                CMDC: SDHC_NISTER__CMDC,
                /// Transfer Complete Status Enable
                TRFC: SDHC_NISTER__TRFC,
                /// Block Gap Event Status Enable
                BLKGE: SDHC_NISTER__BLKGE,
                /// DMA Interrupt Status Enable
                DMAINT: SDHC_NISTER__DMAINT,
                /// Buffer Write Ready Status Enable
                BWRRDY: SDHC_NISTER__BWRRDY,
                /// Buffer Read Ready Status Enable
                BRDRDY: SDHC_NISTER__BRDRDY,
                /// Card Insertion Status Enable
                CINS: SDHC_NISTER__CINS,
                /// Card Removal Status Enable
                CREM: SDHC_NISTER__CREM,
                /// Card Interrupt Status Enable
                CINT: SDHC_NISTER__CINT,
                reserved14: u5 = 0,
                /// Boot Acknowledge Received Status Enable
                BOOTAR: u1,
                padding: u1 = 0,
            }),
            /// Error Interrupt Status Enable
            /// offset: 0x36
            EISTER: mmio.Mmio(packed struct(u16) {
                /// Command Timeout Error Status Enable
                CMDTEO: SDHC_EISTER__CMDTEO,
                /// Command CRC Error Status Enable
                CMDCRC: SDHC_EISTER__CMDCRC,
                /// Command End Bit Error Status Enable
                CMDEND: SDHC_EISTER__CMDEND,
                /// Command Index Error Status Enable
                CMDIDX: SDHC_EISTER__CMDIDX,
                /// Data Timeout Error Status Enable
                DATTEO: SDHC_EISTER__DATTEO,
                /// Data CRC Error Status Enable
                DATCRC: SDHC_EISTER__DATCRC,
                /// Data End Bit Error Status Enable
                DATEND: SDHC_EISTER__DATEND,
                /// Current Limit Error Status Enable
                CURLIM: SDHC_EISTER__CURLIM,
                /// Auto CMD Error Status Enable
                ACMD: SDHC_EISTER__ACMD,
                /// ADMA Error Status Enable
                ADMA: SDHC_EISTER__ADMA,
                reserved12: u2 = 0,
                /// Boot Acknowledge Error Status Enable
                BOOTAE: u1,
                padding: u3 = 0,
            }),
            /// Normal Interrupt Signal Enable
            /// offset: 0x38
            NISIER: mmio.Mmio(packed struct(u16) {
                /// Command Complete Signal Enable
                CMDC: SDHC_NISIER__CMDC,
                /// Transfer Complete Signal Enable
                TRFC: SDHC_NISIER__TRFC,
                /// Block Gap Event Signal Enable
                BLKGE: SDHC_NISIER__BLKGE,
                /// DMA Interrupt Signal Enable
                DMAINT: SDHC_NISIER__DMAINT,
                /// Buffer Write Ready Signal Enable
                BWRRDY: SDHC_NISIER__BWRRDY,
                /// Buffer Read Ready Signal Enable
                BRDRDY: SDHC_NISIER__BRDRDY,
                /// Card Insertion Signal Enable
                CINS: SDHC_NISIER__CINS,
                /// Card Removal Signal Enable
                CREM: SDHC_NISIER__CREM,
                /// Card Interrupt Signal Enable
                CINT: SDHC_NISIER__CINT,
                reserved14: u5 = 0,
                /// Boot Acknowledge Received Signal Enable
                BOOTAR: u1,
                padding: u1 = 0,
            }),
            /// Error Interrupt Signal Enable
            /// offset: 0x3a
            EISIER: mmio.Mmio(packed struct(u16) {
                /// Command Timeout Error Signal Enable
                CMDTEO: SDHC_EISIER__CMDTEO,
                /// Command CRC Error Signal Enable
                CMDCRC: SDHC_EISIER__CMDCRC,
                /// Command End Bit Error Signal Enable
                CMDEND: SDHC_EISIER__CMDEND,
                /// Command Index Error Signal Enable
                CMDIDX: SDHC_EISIER__CMDIDX,
                /// Data Timeout Error Signal Enable
                DATTEO: SDHC_EISIER__DATTEO,
                /// Data CRC Error Signal Enable
                DATCRC: SDHC_EISIER__DATCRC,
                /// Data End Bit Error Signal Enable
                DATEND: SDHC_EISIER__DATEND,
                /// Current Limit Error Signal Enable
                CURLIM: SDHC_EISIER__CURLIM,
                /// Auto CMD Error Signal Enable
                ACMD: SDHC_EISIER__ACMD,
                /// ADMA Error Signal Enable
                ADMA: SDHC_EISIER__ADMA,
                reserved12: u2 = 0,
                /// Boot Acknowledge Error Signal Enable
                BOOTAE: u1,
                padding: u3 = 0,
            }),
            /// Auto CMD Error Status
            /// offset: 0x3c
            ACESR: mmio.Mmio(packed struct(u16) {
                /// Auto CMD12 Not Executed
                ACMD12NE: SDHC_ACESR__ACMD12NE,
                /// Auto CMD Timeout Error
                ACMDTEO: SDHC_ACESR__ACMDTEO,
                /// Auto CMD CRC Error
                ACMDCRC: SDHC_ACESR__ACMDCRC,
                /// Auto CMD End Bit Error
                ACMDEND: SDHC_ACESR__ACMDEND,
                /// Auto CMD Index Error
                ACMDIDX: SDHC_ACESR__ACMDIDX,
                reserved7: u2 = 0,
                /// Command not Issued By Auto CMD12 Error
                CMDNI: SDHC_ACESR__CMDNI,
                padding: u8 = 0,
            }),
            /// Host Control 2
            /// offset: 0x3e
            HC2R: mmio.Mmio(packed struct(u16) {
                /// UHS Mode Select
                UHSMS: SDHC_HC2R__UHSMS,
                /// 1.8V Signaling Enable
                VS18EN: SDHC_HC2R__VS18EN,
                /// Driver Strength Select
                DRVSEL: SDHC_HC2R__DRVSEL,
                /// Execute Tuning
                EXTUN: SDHC_HC2R__EXTUN,
                /// Sampling Clock Select
                SLCKSEL: SDHC_HC2R__SLCKSEL,
                reserved14: u6 = 0,
                /// Asynchronous Interrupt Enable
                ASINTEN: SDHC_HC2R__ASINTEN,
                /// Preset Value Enable
                PVALEN: SDHC_HC2R__PVALEN,
            }),
            /// Capabilities 0
            /// offset: 0x40
            CA0R: mmio.Mmio(packed struct(u32) {
                /// Timeout Clock Frequency
                TEOCLKF: SDHC_CA0R__TEOCLKF,
                reserved7: u1 = 0,
                /// Timeout Clock Unit
                TEOCLKU: SDHC_CA0R__TEOCLKU,
                /// Base Clock Frequency
                BASECLKF: SDHC_CA0R__BASECLKF,
                /// Max Block Length
                MAXBLKL: SDHC_CA0R__MAXBLKL,
                /// 8-bit Support for Embedded Device
                ED8SUP: SDHC_CA0R__ED8SUP,
                /// ADMA2 Support
                ADMA2SUP: SDHC_CA0R__ADMA2SUP,
                reserved21: u1 = 0,
                /// High Speed Support
                HSSUP: SDHC_CA0R__HSSUP,
                /// SDMA Support
                SDMASUP: SDHC_CA0R__SDMASUP,
                /// Suspend/Resume Support
                SRSUP: SDHC_CA0R__SRSUP,
                /// Voltage Support 3.3V
                V33VSUP: SDHC_CA0R__V33VSUP,
                /// Voltage Support 3.0V
                V30VSUP: SDHC_CA0R__V30VSUP,
                /// Voltage Support 1.8V
                V18VSUP: SDHC_CA0R__V18VSUP,
                reserved28: u1 = 0,
                /// 64-Bit System Bus Support
                SB64SUP: SDHC_CA0R__SB64SUP,
                /// Asynchronous Interrupt Support
                ASINTSUP: SDHC_CA0R__ASINTSUP,
                /// Slot Type
                SLTYPE: SDHC_CA0R__SLTYPE,
            }),
            /// Capabilities 1
            /// offset: 0x44
            CA1R: mmio.Mmio(packed struct(u32) {
                /// SDR50 Support
                SDR50SUP: SDHC_CA1R__SDR50SUP,
                /// SDR104 Support
                SDR104SUP: SDHC_CA1R__SDR104SUP,
                /// DDR50 Support
                DDR50SUP: SDHC_CA1R__DDR50SUP,
                reserved4: u1 = 0,
                /// Driver Type A Support
                DRVASUP: SDHC_CA1R__DRVASUP,
                /// Driver Type C Support
                DRVCSUP: SDHC_CA1R__DRVCSUP,
                /// Driver Type D Support
                DRVDSUP: SDHC_CA1R__DRVDSUP,
                reserved8: u1 = 0,
                /// Timer Count for Re-Tuning
                TCNTRT: SDHC_CA1R__TCNTRT,
                reserved13: u1 = 0,
                /// Use Tuning for SDR50
                TSDR50: SDHC_CA1R__TSDR50,
                reserved16: u2 = 0,
                /// Clock Multiplier
                CLKMULT: SDHC_CA1R__CLKMULT,
                padding: u8 = 0,
            }),
            /// Maximum Current Capabilities
            /// offset: 0x48
            MCCAR: mmio.Mmio(packed struct(u32) {
                /// Maximum Current for 3.3V
                MAXCUR33V: SDHC_MCCAR__MAXCUR33V,
                /// Maximum Current for 3.0V
                MAXCUR30V: SDHC_MCCAR__MAXCUR30V,
                /// Maximum Current for 1.8V
                MAXCUR18V: SDHC_MCCAR__MAXCUR18V,
                padding: u8 = 0,
            }),
            /// offset: 0x4c
            reserved80: [4]u8,
            /// Force Event for Auto CMD Error Status
            /// offset: 0x50
            FERACES: mmio.Mmio(packed struct(u16) {
                /// Force Event for Auto CMD12 Not Executed
                ACMD12NE: SDHC_FERACES__ACMD12NE,
                /// Force Event for Auto CMD Timeout Error
                ACMDTEO: SDHC_FERACES__ACMDTEO,
                /// Force Event for Auto CMD CRC Error
                ACMDCRC: SDHC_FERACES__ACMDCRC,
                /// Force Event for Auto CMD End Bit Error
                ACMDEND: SDHC_FERACES__ACMDEND,
                /// Force Event for Auto CMD Index Error
                ACMDIDX: SDHC_FERACES__ACMDIDX,
                reserved7: u2 = 0,
                /// Force Event for Command Not Issued By Auto CMD12 Error
                CMDNI: SDHC_FERACES__CMDNI,
                padding: u8 = 0,
            }),
            /// Force Event for Error Interrupt Status
            /// offset: 0x52
            FEREIS: mmio.Mmio(packed struct(u16) {
                /// Force Event for Command Timeout Error
                CMDTEO: SDHC_FEREIS__CMDTEO,
                /// Force Event for Command CRC Error
                CMDCRC: SDHC_FEREIS__CMDCRC,
                /// Force Event for Command End Bit Error
                CMDEND: SDHC_FEREIS__CMDEND,
                /// Force Event for Command Index Error
                CMDIDX: SDHC_FEREIS__CMDIDX,
                /// Force Event for Data Timeout Error
                DATTEO: SDHC_FEREIS__DATTEO,
                /// Force Event for Data CRC Error
                DATCRC: SDHC_FEREIS__DATCRC,
                /// Force Event for Data End Bit Error
                DATEND: SDHC_FEREIS__DATEND,
                /// Force Event for Current Limit Error
                CURLIM: SDHC_FEREIS__CURLIM,
                /// Force Event for Auto CMD Error
                ACMD: SDHC_FEREIS__ACMD,
                /// Force Event for ADMA Error
                ADMA: SDHC_FEREIS__ADMA,
                reserved12: u2 = 0,
                /// Force Event for Boot Acknowledge Error
                BOOTAE: SDHC_FEREIS__BOOTAE,
                padding: u3 = 0,
            }),
            /// ADMA Error Status
            /// offset: 0x54
            AESR: mmio.Mmio(packed struct(u8) {
                /// ADMA Error State
                ERRST: SDHC_AESR__ERRST,
                /// ADMA Length Mismatch Error
                LMIS: SDHC_AESR__LMIS,
                padding: u5 = 0,
            }),
            /// offset: 0x55
            reserved88: [3]u8,
            /// ADMA System Address
            /// offset: 0x58
            ASAR: [1]mmio.Mmio(packed struct(u32) {
                /// ADMA System Address
                ADMASA: u32,
            }),
            /// offset: 0x5c
            reserved96: [4]u8,
            /// Preset Value n
            /// offset: 0x60
            PVR: [8]mmio.Mmio(packed struct(u16) {
                /// SDCLK Frequency Select Value for Initialization
                SDCLKFSEL: u10,
                /// Clock Generator Select Value for Initialization
                CLKGSEL: SDHC_PVR__CLKGSEL,
                reserved14: u3 = 0,
                /// Driver Strength Select Value for Initialization
                DRVSEL: SDHC_PVR__DRVSEL,
            }),
            /// offset: 0x70
            reserved252: [140]u8,
            /// Slot Interrupt Status
            /// offset: 0xfc
            SISR: mmio.Mmio(packed struct(u16) {
                /// Interrupt Signal for Each SDHC Slot
                INTSSL: u2,
                padding: u14 = 0,
            }),
            /// Host Controller Version
            /// offset: 0xfe
            HCVR: mmio.Mmio(packed struct(u16) {
                /// Spec Version
                SVER: u8,
                /// Vendor Version
                VVER: u8,
            }),
            /// offset: 0x100
            reserved512: [256]u8,
            /// Additional Present State Register
            /// offset: 0x200
            APSR: mmio.Mmio(packed struct(u32) {
                /// High Line Level
                HDATLL: u4,
                padding: u28 = 0,
            }),
            /// MMC Control 1
            /// offset: 0x204
            MC1R: mmio.Mmio(packed struct(u8) {
                /// e.MMC Command Type
                CMDTYP: SDHC_MC1R__CMDTYP,
                reserved3: u1 = 0,
                /// e.MMC HSDDR Mode
                DDR: u1,
                /// e.MMC Open Drain Mode
                OPD: u1,
                /// e.MMC Boot Acknowledge Enable
                BOOTA: u1,
                /// e.MMC Reset Signal
                RSTN: u1,
                /// e.MMC Force Card Detect
                FCD: u1,
            }),
            /// MMC Control 2
            /// offset: 0x205
            MC2R: mmio.Mmio(packed struct(u8) {
                /// e.MMC Abort Wait IRQ
                SRESP: u1,
                /// e.MMC Abort Boot
                ABOOT: u1,
                padding: u6 = 0,
            }),
            /// offset: 0x206
            reserved520: [2]u8,
            /// AHB Control
            /// offset: 0x208
            ACR: mmio.Mmio(packed struct(u32) {
                /// AHB Maximum Burst
                BMAX: SDHC_ACR__BMAX,
                padding: u30 = 0,
            }),
            /// Clock Control 2
            /// offset: 0x20c
            CC2R: mmio.Mmio(packed struct(u32) {
                /// Force SDCK Disabled
                FSDCLKD: SDHC_CC2R__FSDCLKD,
                padding: u31 = 0,
            }),
            /// offset: 0x210
            reserved560: [32]u8,
            /// Capabilities Control
            /// offset: 0x230
            CACR: mmio.Mmio(packed struct(u32) {
                /// Capabilities Registers Write Enable (Required to write the correct frequencies in the Capabilities Registers)
                CAPWREN: u1,
                reserved8: u7 = 0,
                /// Key (0x46)
                KEY: SDHC_CACR__KEY,
                padding: u16 = 0,
            }),
            /// Debug
            /// offset: 0x234
            DBGR: mmio.Mmio(packed struct(u8) {
                /// Non-intrusive debug enable
                NIDBG: SDHC_DBGR__NIDBG,
                padding: u7 = 0,
            }),
        };

        pub const SERCOM = extern union {
            pub const Mode = enum {
                I2CM,
                I2CS,
                SPIS,
                SPIM,
                USART_EXT,
                USART_INT,
            };

            pub fn get_mode(self: *volatile @This()) Mode {
                {
                    const value = self.I2CM_CTRLA.read().MODE;
                    switch (value) {
                        5,
                        => return .I2CM,
                        else => {},
                    }
                }
                {
                    const value = self.I2CS_CTRLA.read().MODE;
                    switch (value) {
                        4,
                        => return .I2CS,
                        else => {},
                    }
                }
                {
                    const value = self.SPIS_CTRLA.read().MODE;
                    switch (value) {
                        2,
                        => return .SPIS,
                        else => {},
                    }
                }
                {
                    const value = self.SPIM_CTRLA.read().MODE;
                    switch (value) {
                        3,
                        => return .SPIM,
                        else => {},
                    }
                }
                {
                    const value = self.USART_CTRLA.read().MODE;
                    switch (value) {
                        0,
                        => return .USART_EXT,
                        else => {},
                    }
                }
                {
                    const value = self.USART_CTRLA.read().MODE;
                    switch (value) {
                        1,
                        => return .USART_INT,
                        else => {},
                    }
                }

                unreachable;
            }

            pub const SERCOM_I2CM_CTRLA__INACTOUT = enum(u2) {
                /// Disabled
                DISABLE = 0x0,
                /// 5-6 SCL Time-Out(50-60us)
                @"55US" = 0x1,
                /// 10-11 SCL Time-Out(100-110us)
                @"105US" = 0x2,
                /// 20-21 SCL Time-Out(200-210us)
                @"205US" = 0x3,
            };

            pub const SERCOM_I2CM_CTRLA__MODE = enum(u3) {
                /// USART with external clock
                USART_EXT_CLK = 0x0,
                /// USART with internal clock
                USART_INT_CLK = 0x1,
                /// SPI in slave operation
                SPI_SLAVE = 0x2,
                /// SPI in master operation
                SPI_MASTER = 0x3,
                /// I2C slave operation
                I2C_SLAVE = 0x4,
                /// I2C master operation
                I2C_MASTER = 0x5,
                _,
            };

            pub const SERCOM_I2CM_CTRLA__SDAHOLD = enum(u2) {
                /// Disabled
                DISABLE = 0x0,
                /// 50-100ns hold time
                @"75NS" = 0x1,
                /// 300-600ns hold time
                @"450NS" = 0x2,
                /// 400-800ns hold time
                @"600NS" = 0x3,
            };

            pub const SERCOM_I2CM_CTRLA__SPEED = enum(u2) {
                /// Standard Mode(Sm) Upto 100kHz and Fast Mode(Fm) Upto 400kHz
                STANDARD_AND_FAST_MODE = 0x0,
                /// Fast-mode Plus Upto 1MHz
                FASTPLUS_MODE = 0x1,
                /// High-speed mode Upto 3.4MHz
                HIGH_SPEED_MODE = 0x2,
                _,
            };

            pub const SERCOM_I2CM_CTRLC__DATA32B = enum(u1) {
                /// Data transaction from/to DATA register are 8-bit
                DATA_TRANS_8BIT = 0x0,
                /// Data transaction from/to DATA register are 32-bit
                DATA_TRANS_32BIT = 0x1,
            };

            pub const SERCOM_I2CM_STATUS__BUSSTATE = enum(u2) {
                /// The Bus state is unknown to the I2C Host
                UNKNOWN = 0x0,
                /// The Bus state is waiting for a transaction to be initialized
                IDLE = 0x1,
                /// The I2C Host is the current owner of the bus
                OWNER = 0x2,
                /// Some other I2C Host owns the bus
                BUSY = 0x3,
            };

            pub const SERCOM_I2CS_CTRLB__AMODE = enum(u2) {
                /// I2C Address mask
                MASK = 0x0,
                /// Two unique Addressess
                @"2_ADDRESSES" = 0x1,
                /// Address Range
                RANGE = 0x2,
                _,
            };

            pub const SERCOM_SPIM_CTRLA__CPHA = enum(u1) {
                /// The data is sampled on a leading SCK edge and changed on a trailing SCK edge
                LEADING_EDGE = 0x0,
                /// The data is sampled on a trailing SCK edge and changed on a leading SCK edge
                TRAILING_EDGE = 0x1,
            };

            pub const SERCOM_SPIM_CTRLA__CPOL = enum(u1) {
                /// SCK is low when idle
                IDLE_LOW = 0x0,
                /// SCK is high when idle
                IDLE_HIGH = 0x1,
            };

            pub const SERCOM_SPIM_CTRLA__DIPO = enum(u2) {
                /// SERCOM PAD[0] is used as data input
                PAD0 = 0x0,
                /// SERCOM PAD[1] is used as data input
                PAD1 = 0x1,
                /// SERCOM PAD[2] is used as data input
                PAD2 = 0x2,
                /// SERCOM PAD[3] is used as data input
                PAD3 = 0x3,
            };

            pub const SERCOM_SPIM_CTRLA__DOPO = enum(u2) {
                /// DO on PAD[0], SCK on PAD[1] and SS on PAD[2]
                PAD0 = 0x0,
                /// DO on PAD[3], SCK on PAD[1] and SS on PAD[2]
                PAD2 = 0x2,
                _,
            };

            pub const SERCOM_SPIM_CTRLA__DORD = enum(u1) {
                /// MSB is transferred first
                MSB = 0x0,
                /// LSB is transferred first
                LSB = 0x1,
            };

            pub const SERCOM_SPIM_CTRLA__FORM = enum(u4) {
                /// SPI Frame
                SPI_FRAME = 0x0,
                /// SPI Frame with Addr
                SPI_FRAME_WITH_ADDR = 0x2,
                _,
            };

            pub const SERCOM_SPIM_CTRLA__MODE = enum(u3) {
                /// USART with external clock
                USART_EXT_CLK = 0x0,
                /// USART with internal clock
                USART_INT_CLK = 0x1,
                /// SPI in slave operation
                SPI_SLAVE = 0x2,
                /// SPI in master operation
                SPI_MASTER = 0x3,
                /// I2C slave operation
                I2C_SLAVE = 0x4,
                /// I2C master operation
                I2C_MASTER = 0x5,
                _,
            };

            pub const SERCOM_SPIM_CTRLB__AMODE = enum(u2) {
                /// SPI Address mask
                MASK = 0x0,
                /// Two unique Addressess
                @"2_ADDRESSES" = 0x1,
                /// Address Range
                RANGE = 0x2,
                _,
            };

            pub const SERCOM_SPIM_CTRLB__CHSIZE = enum(u3) {
                /// 8 bits
                @"8_BIT" = 0x0,
                /// 9 bits
                @"9_BIT" = 0x1,
            };

            pub const SERCOM_SPIM_CTRLC__DATA32B = enum(u1) {
                /// Transaction from and to DATA register are 8-bit
                DATA_TRANS_8BIT = 0x0,
                /// Transaction from and to DATA register are 32-bit
                DATA_TRANS_32BIT = 0x1,
            };

            pub const SERCOM_USART_CTRLA__CMODE = enum(u1) {
                /// Asynchronous Communication
                ASYNC = 0x0,
                /// Synchronous Communication
                SYNC = 0x1,
            };

            pub const SERCOM_USART_CTRLA__CPOL = enum(u1) {
                /// TxD Change:- Rising XCK edge, RxD Sample:- Falling XCK edge
                IDLE_LOW = 0x0,
                /// TxD Change:- Falling XCK edge, RxD Sample:- Rising XCK edge
                IDLE_HIGH = 0x1,
            };

            pub const SERCOM_USART_CTRLA__DORD = enum(u1) {
                /// MSB is transmitted first
                MSB = 0x0,
                /// LSB is transmitted first
                LSB = 0x1,
            };

            pub const SERCOM_USART_CTRLA__FORM = enum(u4) {
                /// USART frame
                USART_FRAME_NO_PARITY = 0x0,
                /// USART frame with parity
                USART_FRAME_WITH_PARITY = 0x1,
                /// LIN Master - Break and sync generation
                USART_FRAME_LIN_MASTER_MODE = 0x2,
                /// Auto-baud (LIN Slave) - break detection and auto-baud
                USART_FRAME_AUTO_BAUD_NO_PARITY = 0x4,
                /// Auto-baud - break detection and auto-baud with parity
                USART_FRAME_AUTO_BAUD_WITH_PARITY = 0x5,
                /// ISO 7816
                USART_FRAME_ISO_7816 = 0x7,
                _,
            };

            pub const SERCOM_USART_CTRLA__MODE = enum(u3) {
                /// USART with external clock
                USART_EXT_CLK = 0x0,
                /// USART with internal clock
                USART_INT_CLK = 0x1,
                /// SPI in slave operation
                SPI_SLAVE = 0x2,
                /// SPI in master operation
                SPI_MASTER = 0x3,
                /// I2C slave operation
                I2C_SLAVE = 0x4,
                /// I2C master operation
                I2C_MASTER = 0x5,
                _,
            };

            pub const SERCOM_USART_CTRLA__RXPO = enum(u2) {
                /// SERCOM PAD[0] is used for data reception
                PAD0 = 0x0,
                /// SERCOM PAD[1] is used for data reception
                PAD1 = 0x1,
                /// SERCOM PAD[2] is used for data reception
                PAD2 = 0x2,
                /// SERCOM PAD[3] is used for data reception
                PAD3 = 0x3,
            };

            pub const SERCOM_USART_CTRLA__SAMPA = enum(u2) {
                /// 16x Over-sampling = 7-8-9; 8x Over-sampling = 3-4-5
                ADJ0 = 0x0,
                /// 16x Over-sampling = 9-10-11; 8x Over-sampling = 4-5-6
                ADJ1 = 0x1,
                /// 16x Over-sampling = 11-12-13; 8x Over-sampling = 5-6-7
                ADJ2 = 0x2,
                /// 16x Over-sampling = 13-14-15; 8x Over-sampling = 6-7-8
                ADJ3 = 0x3,
            };

            pub const SERCOM_USART_CTRLA__SAMPR = enum(u3) {
                /// 16x over-sampling using arithmetic baudrate generation
                @"16X_ARITHMETIC" = 0x0,
                /// 16x over-sampling using fractional baudrate generation
                @"16X_FRACTIONAL" = 0x1,
                /// 8x over-sampling using arithmetic baudrate generation
                @"8X_ARITHMETIC" = 0x2,
                /// 8x over-sampling using fractional baudrate generation
                @"8X_FRACTIONAL" = 0x3,
                /// 3x over-sampling using arithmetic baudrate generation
                @"3X_ARITHMETIC" = 0x4,
                _,
            };

            pub const SERCOM_USART_CTRLA__TXPO = enum(u2) {
                /// PAD[0] = TxD; PAD[1] = XCK
                PAD0 = 0x0,
                /// PAD[0] = TxD; PAD[2] = RTS; PAD[3] = CTS
                PAD2 = 0x2,
                /// PAD[0] = TxD; PAD[1] = XCK; PAD[2] = TE
                PAD3 = 0x3,
                _,
            };

            pub const SERCOM_USART_CTRLB__CHSIZE = enum(u3) {
                /// 8 Bits
                @"8_BIT" = 0x0,
                /// 9 Bits
                @"9_BIT" = 0x1,
                /// 5 Bits
                @"5_BIT" = 0x5,
                /// 6 Bits
                @"6_BIT" = 0x6,
                /// 7 Bits
                @"7_BIT" = 0x7,
                _,
            };

            pub const SERCOM_USART_CTRLB__LINCMD = enum(u2) {
                /// Normal USART transmission
                NONE = 0x0,
                /// Break field is transmitted when DATA is written
                SOFTWARE_CONTROL_TRANSMIT_CMD = 0x1,
                /// Break, sync and identifier are automatically transmitted when DATA is written with the identifier
                AUTO_TRANSMIT_CMD = 0x2,
                _,
            };

            pub const SERCOM_USART_CTRLB__PMODE = enum(u1) {
                /// Even Parity
                EVEN = 0x0,
                /// Odd Parity
                ODD = 0x1,
            };

            pub const SERCOM_USART_CTRLB__SBMODE = enum(u1) {
                /// One Stop Bit
                @"1_BIT" = 0x0,
                /// Two Stop Bits
                @"2_BIT" = 0x1,
            };

            pub const SERCOM_USART_CTRLC__BRKLEN = enum(u2) {
                /// Break field transmission is 13 bit times
                @"13_BIT" = 0x0,
                /// Break field transmission is 17 bit times
                @"17_BIT" = 0x1,
                /// Break field transmission is 21 bit times
                @"21_BIT" = 0x2,
                /// Break field transmission is 26 bit times
                @"26_BIT" = 0x3,
            };

            pub const SERCOM_USART_CTRLC__DATA32B = enum(u2) {
                /// Data reads and writes according CTRLB.CHSIZE
                DATA_READ_WRITE_CHSIZE = 0x0,
                /// Data reads according CTRLB.CHSIZE and writes according 32-bit extension
                DATA_READ_CHSIZE_WRITE_32BIT = 0x1,
                /// Data reads according 32-bit extension and writes according CTRLB.CHSIZE
                DATA_READ_32BIT_WRITE_CHSIZE = 0x2,
                /// Data reads and writes according 32-bit extension
                DATA_READ_WRITE_32BIT = 0x3,
            };

            pub const SERCOM_USART_CTRLC__HDRDLY = enum(u2) {
                /// Delay between break and sync transmission is 1 bit time; Delay between sync and ID transmission is 1 bit time
                DELAY0 = 0x0,
                /// Delay between break and sync transmission is 4 bit time; Delay between sync and ID transmission is 4 bit time
                DELAY1 = 0x1,
                /// Delay between break and sync transmission is 8 bit time; Delay between sync and ID transmission is 4 bit time
                DELAY2 = 0x2,
                /// Delay between break and sync transmission is 14 bit time; Delay between sync and ID transmission is 4 bit time
                DELAY3 = 0x3,
            };

            I2CM: extern struct {
                /// I2CM Control A
                /// offset: 0x00
                CTRLA: mmio.Mmio(packed struct(u32) {
                    /// Software Reset
                    SWRST: u1,
                    /// Enable
                    ENABLE: u1,
                    /// Operating Mode
                    MODE: SERCOM_I2CM_CTRLA__MODE,
                    reserved7: u2 = 0,
                    /// Run in Standby
                    RUNSTDBY: u1,
                    reserved16: u8 = 0,
                    /// Pin Usage
                    PINOUT: u1,
                    reserved20: u3 = 0,
                    /// SDA Hold Time
                    SDAHOLD: SERCOM_I2CM_CTRLA__SDAHOLD,
                    /// Master SCL Low Extend Timeout
                    MEXTTOEN: u1,
                    /// Slave SCL Low Extend Timeout
                    SEXTTOEN: u1,
                    /// Transfer Speed
                    SPEED: SERCOM_I2CM_CTRLA__SPEED,
                    reserved27: u1 = 0,
                    /// SCL Clock Stretch Mode
                    SCLSM: u1,
                    /// Inactive Time-Out
                    INACTOUT: SERCOM_I2CM_CTRLA__INACTOUT,
                    /// SCL Low Timeout Enable
                    LOWTOUTEN: u1,
                    padding: u1 = 0,
                }),
                /// I2CM Control B
                /// offset: 0x04
                CTRLB: mmio.Mmio(packed struct(u32) {
                    reserved8: u8 = 0,
                    /// Smart Mode Enable
                    SMEN: u1,
                    /// Quick Command Enable
                    QCEN: u1,
                    reserved16: u6 = 0,
                    /// Command
                    CMD: u2,
                    /// Acknowledge Action
                    ACKACT: u1,
                    padding: u13 = 0,
                }),
                /// I2CM Control C
                /// offset: 0x08
                CTRLC: mmio.Mmio(packed struct(u32) {
                    reserved24: u24 = 0,
                    /// Data 32 Bit
                    DATA32B: SERCOM_I2CM_CTRLC__DATA32B,
                    padding: u7 = 0,
                }),
                /// I2CM Baud Rate
                /// offset: 0x0c
                BAUD: mmio.Mmio(packed struct(u32) {
                    /// Baud Rate Value
                    BAUD: u8,
                    /// Baud Rate Value Low
                    BAUDLOW: u8,
                    /// High Speed Baud Rate Value
                    HSBAUD: u8,
                    /// High Speed Baud Rate Value Low
                    HSBAUDLOW: u8,
                }),
                /// offset: 0x10
                reserved20: [4]u8,
                /// I2CM Interrupt Enable Clear
                /// offset: 0x14
                INTENCLR: mmio.Mmio(packed struct(u8) {
                    /// Master On Bus Interrupt Disable
                    MB: u1,
                    /// Slave On Bus Interrupt Disable
                    SB: u1,
                    reserved7: u5 = 0,
                    /// Combined Error Interrupt Disable
                    ERROR: u1,
                }),
                /// offset: 0x15
                reserved22: [1]u8,
                /// I2CM Interrupt Enable Set
                /// offset: 0x16
                INTENSET: mmio.Mmio(packed struct(u8) {
                    /// Master On Bus Interrupt Enable
                    MB: u1,
                    /// Slave On Bus Interrupt Enable
                    SB: u1,
                    reserved7: u5 = 0,
                    /// Combined Error Interrupt Enable
                    ERROR: u1,
                }),
                /// offset: 0x17
                reserved24: [1]u8,
                /// I2CM Interrupt Flag Status and Clear
                /// offset: 0x18
                INTFLAG: mmio.Mmio(packed struct(u8) {
                    /// Master On Bus Interrupt
                    MB: u1,
                    /// Slave On Bus Interrupt
                    SB: u1,
                    reserved7: u5 = 0,
                    /// Combined Error Interrupt
                    ERROR: u1,
                }),
                /// offset: 0x19
                reserved26: [1]u8,
                /// I2CM Status
                /// offset: 0x1a
                STATUS: mmio.Mmio(packed struct(u16) {
                    /// Bus Error
                    BUSERR: u1,
                    /// Arbitration Lost
                    ARBLOST: u1,
                    /// Received Not Acknowledge
                    RXNACK: u1,
                    reserved4: u1 = 0,
                    /// Bus State
                    BUSSTATE: SERCOM_I2CM_STATUS__BUSSTATE,
                    /// SCL Low Timeout
                    LOWTOUT: u1,
                    /// Clock Hold
                    CLKHOLD: u1,
                    /// Master SCL Low Extend Timeout
                    MEXTTOUT: u1,
                    /// Slave SCL Low Extend Timeout
                    SEXTTOUT: u1,
                    /// Length Error
                    LENERR: u1,
                    padding: u5 = 0,
                }),
                /// I2CM Synchronization Busy
                /// offset: 0x1c
                SYNCBUSY: mmio.Mmio(packed struct(u32) {
                    /// Software Reset Synchronization Busy
                    SWRST: u1,
                    /// SERCOM Enable Synchronization Busy
                    ENABLE: u1,
                    /// System Operation Synchronization Busy
                    SYSOP: u1,
                    padding: u29 = 0,
                }),
                /// offset: 0x20
                reserved36: [4]u8,
                /// I2CM Address
                /// offset: 0x24
                ADDR: mmio.Mmio(packed struct(u32) {
                    /// Address Value
                    ADDR: u11,
                    reserved13: u2 = 0,
                    /// Length Enable
                    LENEN: u1,
                    /// High Speed Mode
                    HS: u1,
                    /// Ten Bit Addressing Enable
                    TENBITEN: u1,
                    /// Length
                    LEN: u8,
                    padding: u8 = 0,
                }),
                /// I2CM Data
                /// offset: 0x28
                DATA: mmio.Mmio(packed struct(u32) {
                    /// Data Value
                    DATA: u32,
                }),
                /// offset: 0x2c
                reserved48: [4]u8,
                /// I2CM Debug Control
                /// offset: 0x30
                DBGCTRL: mmio.Mmio(packed struct(u8) {
                    /// Debug Mode
                    DBGSTOP: u1,
                    padding: u7 = 0,
                }),
            },
            I2CS: extern struct {
                /// I2CS Control A
                /// offset: 0x00
                CTRLA: mmio.Mmio(packed struct(u32) {
                    /// Software Reset
                    SWRST: u1,
                    /// Enable
                    ENABLE: u1,
                    /// Operating Mode
                    MODE: SERCOM_I2CM_CTRLA__MODE,
                    reserved7: u2 = 0,
                    /// Run during Standby
                    RUNSTDBY: u1,
                    reserved16: u8 = 0,
                    /// Pin Usage
                    PINOUT: u1,
                    reserved20: u3 = 0,
                    /// SDA Hold Time
                    SDAHOLD: SERCOM_I2CM_CTRLA__SDAHOLD,
                    reserved23: u1 = 0,
                    /// Slave SCL Low Extend Timeout
                    SEXTTOEN: u1,
                    /// Transfer Speed
                    SPEED: SERCOM_I2CM_CTRLA__SPEED,
                    reserved27: u1 = 0,
                    /// SCL Clock Stretch Mode
                    SCLSM: u1,
                    reserved30: u2 = 0,
                    /// SCL Low Timeout Enable
                    LOWTOUTEN: u1,
                    padding: u1 = 0,
                }),
                /// I2CS Control B
                /// offset: 0x04
                CTRLB: mmio.Mmio(packed struct(u32) {
                    reserved8: u8 = 0,
                    /// Smart Mode Enable
                    SMEN: u1,
                    /// PMBus Group Command
                    GCMD: u1,
                    /// Automatic Address Acknowledge
                    AACKEN: u1,
                    reserved14: u3 = 0,
                    /// Address Mode
                    AMODE: SERCOM_I2CS_CTRLB__AMODE,
                    /// Command
                    CMD: u2,
                    /// Acknowledge Action
                    ACKACT: u1,
                    padding: u13 = 0,
                }),
                /// I2CS Control C
                /// offset: 0x08
                CTRLC: mmio.Mmio(packed struct(u32) {
                    /// SDA Setup Time
                    SDASETUP: u4,
                    reserved24: u20 = 0,
                    /// Data 32 Bit
                    DATA32B: SERCOM_I2CM_CTRLC__DATA32B,
                    padding: u7 = 0,
                }),
                /// offset: 0x0c
                reserved20: [8]u8,
                /// I2CS Interrupt Enable Clear
                /// offset: 0x14
                INTENCLR: mmio.Mmio(packed struct(u8) {
                    /// Stop Received Interrupt Disable
                    PREC: u1,
                    /// Address Match Interrupt Disable
                    AMATCH: u1,
                    /// Data Interrupt Disable
                    DRDY: u1,
                    reserved7: u4 = 0,
                    /// Combined Error Interrupt Disable
                    ERROR: u1,
                }),
                /// offset: 0x15
                reserved22: [1]u8,
                /// I2CS Interrupt Enable Set
                /// offset: 0x16
                INTENSET: mmio.Mmio(packed struct(u8) {
                    /// Stop Received Interrupt Enable
                    PREC: u1,
                    /// Address Match Interrupt Enable
                    AMATCH: u1,
                    /// Data Interrupt Enable
                    DRDY: u1,
                    reserved7: u4 = 0,
                    /// Combined Error Interrupt Enable
                    ERROR: u1,
                }),
                /// offset: 0x17
                reserved24: [1]u8,
                /// I2CS Interrupt Flag Status and Clear
                /// offset: 0x18
                INTFLAG: mmio.Mmio(packed struct(u8) {
                    /// Stop Received Interrupt
                    PREC: u1,
                    /// Address Match Interrupt
                    AMATCH: u1,
                    /// Data Interrupt
                    DRDY: u1,
                    reserved7: u4 = 0,
                    /// Combined Error Interrupt
                    ERROR: u1,
                }),
                /// offset: 0x19
                reserved26: [1]u8,
                /// I2CS Status
                /// offset: 0x1a
                STATUS: mmio.Mmio(packed struct(u16) {
                    /// Bus Error
                    BUSERR: u1,
                    /// Transmit Collision
                    COLL: u1,
                    /// Received Not Acknowledge
                    RXNACK: u1,
                    /// Read/Write Direction
                    DIR: u1,
                    /// Repeated Start
                    SR: u1,
                    reserved6: u1 = 0,
                    /// SCL Low Timeout
                    LOWTOUT: u1,
                    /// Clock Hold
                    CLKHOLD: u1,
                    reserved9: u1 = 0,
                    /// Slave SCL Low Extend Timeout
                    SEXTTOUT: u1,
                    /// High Speed
                    HS: u1,
                    /// Transaction Length Error
                    LENERR: u1,
                    padding: u4 = 0,
                }),
                /// I2CS Synchronization Busy
                /// offset: 0x1c
                SYNCBUSY: mmio.Mmio(packed struct(u32) {
                    /// Software Reset Synchronization Busy
                    SWRST: u1,
                    /// SERCOM Enable Synchronization Busy
                    ENABLE: u1,
                    reserved4: u2 = 0,
                    /// Length Synchronization Busy
                    LENGTH: u1,
                    padding: u27 = 0,
                }),
                /// offset: 0x20
                reserved34: [2]u8,
                /// I2CS Length
                /// offset: 0x22
                LENGTH: mmio.Mmio(packed struct(u16) {
                    /// Data Length
                    LEN: u8,
                    /// Data Length Enable
                    LENEN: u1,
                    padding: u7 = 0,
                }),
                /// I2CS Address
                /// offset: 0x24
                ADDR: mmio.Mmio(packed struct(u32) {
                    /// General Call Address Enable
                    GENCEN: u1,
                    /// Address Value
                    ADDR: u10,
                    reserved15: u4 = 0,
                    /// Ten Bit Addressing Enable
                    TENBITEN: u1,
                    reserved17: u1 = 0,
                    /// Address Mask
                    ADDRMASK: u10,
                    padding: u5 = 0,
                }),
                /// I2CS Data
                /// offset: 0x28
                DATA: mmio.Mmio(packed struct(u32) {
                    /// Data Value
                    DATA: u32,
                }),
            },
            SPIS: extern struct {
                /// SPIS Control A
                /// offset: 0x00
                CTRLA: mmio.Mmio(packed struct(u32) {
                    /// Software Reset
                    SWRST: u1,
                    /// Enable
                    ENABLE: u1,
                    /// Operating Mode
                    MODE: SERCOM_SPIM_CTRLA__MODE,
                    reserved7: u2 = 0,
                    /// Run during Standby
                    RUNSTDBY: u1,
                    /// Immediate Buffer Overflow Notification
                    IBON: u1,
                    reserved16: u7 = 0,
                    /// Data Out Pinout
                    DOPO: SERCOM_SPIM_CTRLA__DOPO,
                    reserved20: u2 = 0,
                    /// Data In Pinout
                    DIPO: SERCOM_SPIM_CTRLA__DIPO,
                    reserved24: u2 = 0,
                    /// Frame Format
                    FORM: SERCOM_SPIM_CTRLA__FORM,
                    /// Clock Phase
                    CPHA: SERCOM_SPIM_CTRLA__CPHA,
                    /// Clock Polarity
                    CPOL: SERCOM_SPIM_CTRLA__CPOL,
                    /// Data Order
                    DORD: SERCOM_SPIM_CTRLA__DORD,
                    padding: u1 = 0,
                }),
                /// SPIS Control B
                /// offset: 0x04
                CTRLB: mmio.Mmio(packed struct(u32) {
                    /// Character Size
                    CHSIZE: SERCOM_SPIM_CTRLB__CHSIZE,
                    reserved6: u3 = 0,
                    /// Data Preload Enable
                    PLOADEN: u1,
                    reserved9: u2 = 0,
                    /// Slave Select Low Detect Enable
                    SSDE: u1,
                    reserved13: u3 = 0,
                    /// Master Slave Select Enable
                    MSSEN: u1,
                    /// Address Mode
                    AMODE: SERCOM_SPIM_CTRLB__AMODE,
                    reserved17: u1 = 0,
                    /// Receiver Enable
                    RXEN: u1,
                    padding: u14 = 0,
                }),
                /// SPIS Control C
                /// offset: 0x08
                CTRLC: mmio.Mmio(packed struct(u32) {
                    /// Inter-Character Spacing
                    ICSPACE: u6,
                    reserved24: u18 = 0,
                    /// Data 32 Bit
                    DATA32B: SERCOM_SPIM_CTRLC__DATA32B,
                    padding: u7 = 0,
                }),
                /// SPIS Baud Rate
                /// offset: 0x0c
                BAUD: mmio.Mmio(packed struct(u8) {
                    /// Baud Rate Value
                    BAUD: u8,
                }),
                /// offset: 0x0d
                reserved20: [7]u8,
                /// SPIS Interrupt Enable Clear
                /// offset: 0x14
                INTENCLR: mmio.Mmio(packed struct(u8) {
                    /// Data Register Empty Interrupt Disable
                    DRE: u1,
                    /// Transmit Complete Interrupt Disable
                    TXC: u1,
                    /// Receive Complete Interrupt Disable
                    RXC: u1,
                    /// Slave Select Low Interrupt Disable
                    SSL: u1,
                    reserved7: u3 = 0,
                    /// Combined Error Interrupt Disable
                    ERROR: u1,
                }),
                /// offset: 0x15
                reserved22: [1]u8,
                /// SPIS Interrupt Enable Set
                /// offset: 0x16
                INTENSET: mmio.Mmio(packed struct(u8) {
                    /// Data Register Empty Interrupt Enable
                    DRE: u1,
                    /// Transmit Complete Interrupt Enable
                    TXC: u1,
                    /// Receive Complete Interrupt Enable
                    RXC: u1,
                    /// Slave Select Low Interrupt Enable
                    SSL: u1,
                    reserved7: u3 = 0,
                    /// Combined Error Interrupt Enable
                    ERROR: u1,
                }),
                /// offset: 0x17
                reserved24: [1]u8,
                /// SPIS Interrupt Flag Status and Clear
                /// offset: 0x18
                INTFLAG: mmio.Mmio(packed struct(u8) {
                    /// Data Register Empty Interrupt
                    DRE: u1,
                    /// Transmit Complete Interrupt
                    TXC: u1,
                    /// Receive Complete Interrupt
                    RXC: u1,
                    /// Slave Select Low Interrupt Flag
                    SSL: u1,
                    reserved7: u3 = 0,
                    /// Combined Error Interrupt
                    ERROR: u1,
                }),
                /// offset: 0x19
                reserved26: [1]u8,
                /// SPIS Status
                /// offset: 0x1a
                STATUS: mmio.Mmio(packed struct(u16) {
                    reserved2: u2 = 0,
                    /// Buffer Overflow
                    BUFOVF: u1,
                    reserved11: u8 = 0,
                    /// Transaction Length Error
                    LENERR: u1,
                    padding: u4 = 0,
                }),
                /// SPIS Synchronization Busy
                /// offset: 0x1c
                SYNCBUSY: mmio.Mmio(packed struct(u32) {
                    /// Software Reset Synchronization Busy
                    SWRST: u1,
                    /// SERCOM Enable Synchronization Busy
                    ENABLE: u1,
                    /// CTRLB Synchronization Busy
                    CTRLB: u1,
                    reserved4: u1 = 0,
                    /// LENGTH Synchronization Busy
                    LENGTH: u1,
                    padding: u27 = 0,
                }),
                /// offset: 0x20
                reserved34: [2]u8,
                /// SPIS Length
                /// offset: 0x22
                LENGTH: mmio.Mmio(packed struct(u16) {
                    /// Data Length
                    LEN: u8,
                    /// Data Length Enable
                    LENEN: u1,
                    padding: u7 = 0,
                }),
                /// SPIS Address
                /// offset: 0x24
                ADDR: mmio.Mmio(packed struct(u32) {
                    /// Address Value
                    ADDR: u8,
                    reserved16: u8 = 0,
                    /// Address Mask
                    ADDRMASK: u8,
                    padding: u8 = 0,
                }),
                /// SPIS Data
                /// offset: 0x28
                DATA: mmio.Mmio(packed struct(u32) {
                    /// Data Value
                    DATA: u32,
                }),
                /// offset: 0x2c
                reserved48: [4]u8,
                /// SPIS Debug Control
                /// offset: 0x30
                DBGCTRL: mmio.Mmio(packed struct(u8) {
                    /// Debug Mode
                    DBGSTOP: u1,
                    padding: u7 = 0,
                }),
            },
            SPIM: extern struct {
                /// SPIM Control A
                /// offset: 0x00
                CTRLA: mmio.Mmio(packed struct(u32) {
                    /// Software Reset
                    SWRST: u1,
                    /// Enable
                    ENABLE: u1,
                    /// Operating Mode
                    MODE: SERCOM_SPIM_CTRLA__MODE,
                    reserved7: u2 = 0,
                    /// Run during Standby
                    RUNSTDBY: u1,
                    /// Immediate Buffer Overflow Notification
                    IBON: u1,
                    reserved16: u7 = 0,
                    /// Data Out Pinout
                    DOPO: SERCOM_SPIM_CTRLA__DOPO,
                    reserved20: u2 = 0,
                    /// Data In Pinout
                    DIPO: SERCOM_SPIM_CTRLA__DIPO,
                    reserved24: u2 = 0,
                    /// Frame Format
                    FORM: SERCOM_SPIM_CTRLA__FORM,
                    /// Clock Phase
                    CPHA: SERCOM_SPIM_CTRLA__CPHA,
                    /// Clock Polarity
                    CPOL: SERCOM_SPIM_CTRLA__CPOL,
                    /// Data Order
                    DORD: SERCOM_SPIM_CTRLA__DORD,
                    padding: u1 = 0,
                }),
                /// SPIM Control B
                /// offset: 0x04
                CTRLB: mmio.Mmio(packed struct(u32) {
                    /// Character Size
                    CHSIZE: SERCOM_SPIM_CTRLB__CHSIZE,
                    reserved6: u3 = 0,
                    /// Data Preload Enable
                    PLOADEN: u1,
                    reserved9: u2 = 0,
                    /// Slave Select Low Detect Enable
                    SSDE: u1,
                    reserved13: u3 = 0,
                    /// Master Slave Select Enable
                    MSSEN: u1,
                    /// Address Mode
                    AMODE: SERCOM_SPIM_CTRLB__AMODE,
                    reserved17: u1 = 0,
                    /// Receiver Enable
                    RXEN: u1,
                    padding: u14 = 0,
                }),
                /// SPIM Control C
                /// offset: 0x08
                CTRLC: mmio.Mmio(packed struct(u32) {
                    /// Inter-Character Spacing
                    ICSPACE: u6,
                    reserved24: u18 = 0,
                    /// Data 32 Bit
                    DATA32B: SERCOM_SPIM_CTRLC__DATA32B,
                    padding: u7 = 0,
                }),
                /// SPIM Baud Rate
                /// offset: 0x0c
                BAUD: mmio.Mmio(packed struct(u8) {
                    /// Baud Rate Value
                    BAUD: u8,
                }),
                /// offset: 0x0d
                reserved20: [7]u8,
                /// SPIM Interrupt Enable Clear
                /// offset: 0x14
                INTENCLR: mmio.Mmio(packed struct(u8) {
                    /// Data Register Empty Interrupt Disable
                    DRE: u1,
                    /// Transmit Complete Interrupt Disable
                    TXC: u1,
                    /// Receive Complete Interrupt Disable
                    RXC: u1,
                    /// Slave Select Low Interrupt Disable
                    SSL: u1,
                    reserved7: u3 = 0,
                    /// Combined Error Interrupt Disable
                    ERROR: u1,
                }),
                /// offset: 0x15
                reserved22: [1]u8,
                /// SPIM Interrupt Enable Set
                /// offset: 0x16
                INTENSET: mmio.Mmio(packed struct(u8) {
                    /// Data Register Empty Interrupt Enable
                    DRE: u1,
                    /// Transmit Complete Interrupt Enable
                    TXC: u1,
                    /// Receive Complete Interrupt Enable
                    RXC: u1,
                    /// Slave Select Low Interrupt Enable
                    SSL: u1,
                    reserved7: u3 = 0,
                    /// Combined Error Interrupt Enable
                    ERROR: u1,
                }),
                /// offset: 0x17
                reserved24: [1]u8,
                /// SPIM Interrupt Flag Status and Clear
                /// offset: 0x18
                INTFLAG: mmio.Mmio(packed struct(u8) {
                    /// Data Register Empty Interrupt
                    DRE: u1,
                    /// Transmit Complete Interrupt
                    TXC: u1,
                    /// Receive Complete Interrupt
                    RXC: u1,
                    /// Slave Select Low Interrupt Flag
                    SSL: u1,
                    reserved7: u3 = 0,
                    /// Combined Error Interrupt
                    ERROR: u1,
                }),
                /// offset: 0x19
                reserved26: [1]u8,
                /// SPIM Status
                /// offset: 0x1a
                STATUS: mmio.Mmio(packed struct(u16) {
                    reserved2: u2 = 0,
                    /// Buffer Overflow
                    BUFOVF: u1,
                    reserved11: u8 = 0,
                    /// Transaction Length Error
                    LENERR: u1,
                    padding: u4 = 0,
                }),
                /// SPIM Synchronization Busy
                /// offset: 0x1c
                SYNCBUSY: mmio.Mmio(packed struct(u32) {
                    /// Software Reset Synchronization Busy
                    SWRST: u1,
                    /// SERCOM Enable Synchronization Busy
                    ENABLE: u1,
                    /// CTRLB Synchronization Busy
                    CTRLB: u1,
                    reserved4: u1 = 0,
                    /// LENGTH Synchronization Busy
                    LENGTH: u1,
                    padding: u27 = 0,
                }),
                /// offset: 0x20
                reserved34: [2]u8,
                /// SPIM Length
                /// offset: 0x22
                LENGTH: mmio.Mmio(packed struct(u16) {
                    /// Data Length
                    LEN: u8,
                    /// Data Length Enable
                    LENEN: u1,
                    padding: u7 = 0,
                }),
                /// SPIM Address
                /// offset: 0x24
                ADDR: mmio.Mmio(packed struct(u32) {
                    /// Address Value
                    ADDR: u8,
                    reserved16: u8 = 0,
                    /// Address Mask
                    ADDRMASK: u8,
                    padding: u8 = 0,
                }),
                /// SPIM Data
                /// offset: 0x28
                DATA: mmio.Mmio(packed struct(u32) {
                    /// Data Value
                    DATA: u32,
                }),
                /// offset: 0x2c
                reserved48: [4]u8,
                /// SPIM Debug Control
                /// offset: 0x30
                DBGCTRL: mmio.Mmio(packed struct(u8) {
                    /// Debug Mode
                    DBGSTOP: u1,
                    padding: u7 = 0,
                }),
            },
            USART_EXT: extern struct {
                /// USART_EXT Control A
                /// offset: 0x00
                CTRLA: mmio.Mmio(packed struct(u32) {
                    /// Software Reset
                    SWRST: u1,
                    /// Enable
                    ENABLE: u1,
                    /// Operating Mode
                    MODE: SERCOM_USART_CTRLA__MODE,
                    reserved7: u2 = 0,
                    /// Run during Standby
                    RUNSTDBY: u1,
                    /// Immediate Buffer Overflow Notification
                    IBON: u1,
                    /// Transmit Data Invert
                    TXINV: u1,
                    /// Receive Data Invert
                    RXINV: u1,
                    reserved13: u2 = 0,
                    /// Sample
                    SAMPR: SERCOM_USART_CTRLA__SAMPR,
                    /// Transmit Data Pinout
                    TXPO: SERCOM_USART_CTRLA__TXPO,
                    reserved20: u2 = 0,
                    /// Receive Data Pinout
                    RXPO: SERCOM_USART_CTRLA__RXPO,
                    /// Sample Adjustment
                    SAMPA: SERCOM_USART_CTRLA__SAMPA,
                    /// Frame Format
                    FORM: SERCOM_USART_CTRLA__FORM,
                    /// Communication Mode
                    CMODE: SERCOM_USART_CTRLA__CMODE,
                    /// Clock Polarity
                    CPOL: SERCOM_USART_CTRLA__CPOL,
                    /// Data Order
                    DORD: SERCOM_USART_CTRLA__DORD,
                    padding: u1 = 0,
                }),
                /// USART_EXT Control B
                /// offset: 0x04
                CTRLB: mmio.Mmio(packed struct(u32) {
                    /// Character Size
                    CHSIZE: SERCOM_USART_CTRLB__CHSIZE,
                    reserved6: u3 = 0,
                    /// Stop Bit Mode
                    SBMODE: SERCOM_USART_CTRLB__SBMODE,
                    reserved8: u1 = 0,
                    /// Collision Detection Enable
                    COLDEN: u1,
                    /// Start of Frame Detection Enable
                    SFDE: u1,
                    /// Encoding Format
                    ENC: u1,
                    reserved13: u2 = 0,
                    /// Parity Mode
                    PMODE: SERCOM_USART_CTRLB__PMODE,
                    reserved16: u2 = 0,
                    /// Transmitter Enable
                    TXEN: u1,
                    /// Receiver Enable
                    RXEN: u1,
                    reserved24: u6 = 0,
                    /// LIN Command
                    LINCMD: SERCOM_USART_CTRLB__LINCMD,
                    padding: u6 = 0,
                }),
                /// USART_EXT Control C
                /// offset: 0x08
                CTRLC: mmio.Mmio(packed struct(u32) {
                    /// Guard Time
                    GTIME: u3,
                    reserved8: u5 = 0,
                    /// LIN Master Break Length
                    BRKLEN: SERCOM_USART_CTRLC__BRKLEN,
                    /// LIN Master Header Delay
                    HDRDLY: SERCOM_USART_CTRLC__HDRDLY,
                    reserved16: u4 = 0,
                    /// Inhibit Not Acknowledge
                    INACK: u1,
                    /// Disable Successive NACK
                    DSNACK: u1,
                    reserved20: u2 = 0,
                    /// Maximum Iterations
                    MAXITER: u3,
                    reserved24: u1 = 0,
                    /// Data 32 Bit
                    DATA32B: SERCOM_USART_CTRLC__DATA32B,
                    padding: u6 = 0,
                }),
                /// USART_EXT Baud Rate
                /// offset: 0x0c
                BAUD: mmio.Mmio(packed struct(u16) {
                    /// Baud Rate Value
                    BAUD: u13,
                    /// Fractional Part
                    FP: u3,
                }),
                /// USART_EXT Receive Pulse Length
                /// offset: 0x0e
                RXPL: mmio.Mmio(packed struct(u8) {
                    /// Receive Pulse Length
                    RXPL: u8,
                }),
                /// offset: 0x0f
                reserved20: [5]u8,
                /// USART_EXT Interrupt Enable Clear
                /// offset: 0x14
                INTENCLR: mmio.Mmio(packed struct(u8) {
                    /// Data Register Empty Interrupt Disable
                    DRE: u1,
                    /// Transmit Complete Interrupt Disable
                    TXC: u1,
                    /// Receive Complete Interrupt Disable
                    RXC: u1,
                    /// Receive Start Interrupt Disable
                    RXS: u1,
                    /// Clear To Send Input Change Interrupt Disable
                    CTSIC: u1,
                    /// Break Received Interrupt Disable
                    RXBRK: u1,
                    reserved7: u1 = 0,
                    /// Combined Error Interrupt Disable
                    ERROR: u1,
                }),
                /// offset: 0x15
                reserved22: [1]u8,
                /// USART_EXT Interrupt Enable Set
                /// offset: 0x16
                INTENSET: mmio.Mmio(packed struct(u8) {
                    /// Data Register Empty Interrupt Enable
                    DRE: u1,
                    /// Transmit Complete Interrupt Enable
                    TXC: u1,
                    /// Receive Complete Interrupt Enable
                    RXC: u1,
                    /// Receive Start Interrupt Enable
                    RXS: u1,
                    /// Clear To Send Input Change Interrupt Enable
                    CTSIC: u1,
                    /// Break Received Interrupt Enable
                    RXBRK: u1,
                    reserved7: u1 = 0,
                    /// Combined Error Interrupt Enable
                    ERROR: u1,
                }),
                /// offset: 0x17
                reserved24: [1]u8,
                /// USART_EXT Interrupt Flag Status and Clear
                /// offset: 0x18
                INTFLAG: mmio.Mmio(packed struct(u8) {
                    /// Data Register Empty Interrupt
                    DRE: u1,
                    /// Transmit Complete Interrupt
                    TXC: u1,
                    /// Receive Complete Interrupt
                    RXC: u1,
                    /// Receive Start Interrupt
                    RXS: u1,
                    /// Clear To Send Input Change Interrupt
                    CTSIC: u1,
                    /// Break Received Interrupt
                    RXBRK: u1,
                    reserved7: u1 = 0,
                    /// Combined Error Interrupt
                    ERROR: u1,
                }),
                /// offset: 0x19
                reserved26: [1]u8,
                /// USART_EXT Status
                /// offset: 0x1a
                STATUS: mmio.Mmio(packed struct(u16) {
                    /// Parity Error
                    PERR: u1,
                    /// Frame Error
                    FERR: u1,
                    /// Buffer Overflow
                    BUFOVF: u1,
                    /// Clear To Send
                    CTS: u1,
                    /// Inconsistent Sync Field
                    ISF: u1,
                    /// Collision Detected
                    COLL: u1,
                    /// Transmitter Empty
                    TXE: u1,
                    /// Maximum Number of Repetitions Reached
                    ITER: u1,
                    padding: u8 = 0,
                }),
                /// USART_EXT Synchronization Busy
                /// offset: 0x1c
                SYNCBUSY: mmio.Mmio(packed struct(u32) {
                    /// Software Reset Synchronization Busy
                    SWRST: u1,
                    /// SERCOM Enable Synchronization Busy
                    ENABLE: u1,
                    /// CTRLB Synchronization Busy
                    CTRLB: u1,
                    /// RXERRCNT Synchronization Busy
                    RXERRCNT: u1,
                    /// LENGTH Synchronization Busy
                    LENGTH: u1,
                    padding: u27 = 0,
                }),
                /// USART_EXT Receive Error Count
                /// offset: 0x20
                RXERRCNT: mmio.Mmio(packed struct(u8) {
                    /// Receive Error Count
                    RXERRCNT: u8,
                }),
                /// offset: 0x21
                reserved34: [1]u8,
                /// USART_EXT Length
                /// offset: 0x22
                LENGTH: mmio.Mmio(packed struct(u16) {
                    /// Data Length
                    LEN: u8,
                    /// Data Length Enable
                    LENEN: u2,
                    padding: u6 = 0,
                }),
                /// offset: 0x24
                reserved40: [4]u8,
                /// USART_EXT Data
                /// offset: 0x28
                DATA: mmio.Mmio(packed struct(u32) {
                    /// Data Value
                    DATA: u32,
                }),
                /// offset: 0x2c
                reserved48: [4]u8,
                /// USART_EXT Debug Control
                /// offset: 0x30
                DBGCTRL: mmio.Mmio(packed struct(u8) {
                    /// Debug Mode
                    DBGSTOP: u1,
                    padding: u7 = 0,
                }),
            },
            USART_INT: extern struct {
                /// USART_INT Control A
                /// offset: 0x00
                CTRLA: mmio.Mmio(packed struct(u32) {
                    /// Software Reset
                    SWRST: u1,
                    /// Enable
                    ENABLE: u1,
                    /// Operating Mode
                    MODE: SERCOM_USART_CTRLA__MODE,
                    reserved7: u2 = 0,
                    /// Run during Standby
                    RUNSTDBY: u1,
                    /// Immediate Buffer Overflow Notification
                    IBON: u1,
                    /// Transmit Data Invert
                    TXINV: u1,
                    /// Receive Data Invert
                    RXINV: u1,
                    reserved13: u2 = 0,
                    /// Sample
                    SAMPR: SERCOM_USART_CTRLA__SAMPR,
                    /// Transmit Data Pinout
                    TXPO: SERCOM_USART_CTRLA__TXPO,
                    reserved20: u2 = 0,
                    /// Receive Data Pinout
                    RXPO: SERCOM_USART_CTRLA__RXPO,
                    /// Sample Adjustment
                    SAMPA: SERCOM_USART_CTRLA__SAMPA,
                    /// Frame Format
                    FORM: SERCOM_USART_CTRLA__FORM,
                    /// Communication Mode
                    CMODE: SERCOM_USART_CTRLA__CMODE,
                    /// Clock Polarity
                    CPOL: SERCOM_USART_CTRLA__CPOL,
                    /// Data Order
                    DORD: SERCOM_USART_CTRLA__DORD,
                    padding: u1 = 0,
                }),
                /// USART_INT Control B
                /// offset: 0x04
                CTRLB: mmio.Mmio(packed struct(u32) {
                    /// Character Size
                    CHSIZE: SERCOM_USART_CTRLB__CHSIZE,
                    reserved6: u3 = 0,
                    /// Stop Bit Mode
                    SBMODE: SERCOM_USART_CTRLB__SBMODE,
                    reserved8: u1 = 0,
                    /// Collision Detection Enable
                    COLDEN: u1,
                    /// Start of Frame Detection Enable
                    SFDE: u1,
                    /// Encoding Format
                    ENC: u1,
                    reserved13: u2 = 0,
                    /// Parity Mode
                    PMODE: SERCOM_USART_CTRLB__PMODE,
                    reserved16: u2 = 0,
                    /// Transmitter Enable
                    TXEN: u1,
                    /// Receiver Enable
                    RXEN: u1,
                    reserved24: u6 = 0,
                    /// LIN Command
                    LINCMD: SERCOM_USART_CTRLB__LINCMD,
                    padding: u6 = 0,
                }),
                /// USART_INT Control C
                /// offset: 0x08
                CTRLC: mmio.Mmio(packed struct(u32) {
                    /// Guard Time
                    GTIME: u3,
                    reserved8: u5 = 0,
                    /// LIN Master Break Length
                    BRKLEN: SERCOM_USART_CTRLC__BRKLEN,
                    /// LIN Master Header Delay
                    HDRDLY: SERCOM_USART_CTRLC__HDRDLY,
                    reserved16: u4 = 0,
                    /// Inhibit Not Acknowledge
                    INACK: u1,
                    /// Disable Successive NACK
                    DSNACK: u1,
                    reserved20: u2 = 0,
                    /// Maximum Iterations
                    MAXITER: u3,
                    reserved24: u1 = 0,
                    /// Data 32 Bit
                    DATA32B: SERCOM_USART_CTRLC__DATA32B,
                    padding: u6 = 0,
                }),
                /// USART_INT Baud Rate
                /// offset: 0x0c
                BAUD: mmio.Mmio(packed struct(u16) {
                    /// Baud Rate Value
                    BAUD: u13,
                    /// Fractional Part
                    FP: u3,
                }),
                /// USART_INT Receive Pulse Length
                /// offset: 0x0e
                RXPL: mmio.Mmio(packed struct(u8) {
                    /// Receive Pulse Length
                    RXPL: u8,
                }),
                /// offset: 0x0f
                reserved20: [5]u8,
                /// USART_INT Interrupt Enable Clear
                /// offset: 0x14
                INTENCLR: mmio.Mmio(packed struct(u8) {
                    /// Data Register Empty Interrupt Disable
                    DRE: u1,
                    /// Transmit Complete Interrupt Disable
                    TXC: u1,
                    /// Receive Complete Interrupt Disable
                    RXC: u1,
                    /// Receive Start Interrupt Disable
                    RXS: u1,
                    /// Clear To Send Input Change Interrupt Disable
                    CTSIC: u1,
                    /// Break Received Interrupt Disable
                    RXBRK: u1,
                    reserved7: u1 = 0,
                    /// Combined Error Interrupt Disable
                    ERROR: u1,
                }),
                /// offset: 0x15
                reserved22: [1]u8,
                /// USART_INT Interrupt Enable Set
                /// offset: 0x16
                INTENSET: mmio.Mmio(packed struct(u8) {
                    /// Data Register Empty Interrupt Enable
                    DRE: u1,
                    /// Transmit Complete Interrupt Enable
                    TXC: u1,
                    /// Receive Complete Interrupt Enable
                    RXC: u1,
                    /// Receive Start Interrupt Enable
                    RXS: u1,
                    /// Clear To Send Input Change Interrupt Enable
                    CTSIC: u1,
                    /// Break Received Interrupt Enable
                    RXBRK: u1,
                    reserved7: u1 = 0,
                    /// Combined Error Interrupt Enable
                    ERROR: u1,
                }),
                /// offset: 0x17
                reserved24: [1]u8,
                /// USART_INT Interrupt Flag Status and Clear
                /// offset: 0x18
                INTFLAG: mmio.Mmio(packed struct(u8) {
                    /// Data Register Empty Interrupt
                    DRE: u1,
                    /// Transmit Complete Interrupt
                    TXC: u1,
                    /// Receive Complete Interrupt
                    RXC: u1,
                    /// Receive Start Interrupt
                    RXS: u1,
                    /// Clear To Send Input Change Interrupt
                    CTSIC: u1,
                    /// Break Received Interrupt
                    RXBRK: u1,
                    reserved7: u1 = 0,
                    /// Combined Error Interrupt
                    ERROR: u1,
                }),
                /// offset: 0x19
                reserved26: [1]u8,
                /// USART_INT Status
                /// offset: 0x1a
                STATUS: mmio.Mmio(packed struct(u16) {
                    /// Parity Error
                    PERR: u1,
                    /// Frame Error
                    FERR: u1,
                    /// Buffer Overflow
                    BUFOVF: u1,
                    /// Clear To Send
                    CTS: u1,
                    /// Inconsistent Sync Field
                    ISF: u1,
                    /// Collision Detected
                    COLL: u1,
                    /// Transmitter Empty
                    TXE: u1,
                    /// Maximum Number of Repetitions Reached
                    ITER: u1,
                    padding: u8 = 0,
                }),
                /// USART_INT Synchronization Busy
                /// offset: 0x1c
                SYNCBUSY: mmio.Mmio(packed struct(u32) {
                    /// Software Reset Synchronization Busy
                    SWRST: u1,
                    /// SERCOM Enable Synchronization Busy
                    ENABLE: u1,
                    /// CTRLB Synchronization Busy
                    CTRLB: u1,
                    /// RXERRCNT Synchronization Busy
                    RXERRCNT: u1,
                    /// LENGTH Synchronization Busy
                    LENGTH: u1,
                    padding: u27 = 0,
                }),
                /// USART_INT Receive Error Count
                /// offset: 0x20
                RXERRCNT: mmio.Mmio(packed struct(u8) {
                    /// Receive Error Count
                    RXERRCNT: u8,
                }),
                /// offset: 0x21
                reserved34: [1]u8,
                /// USART_INT Length
                /// offset: 0x22
                LENGTH: mmio.Mmio(packed struct(u16) {
                    /// Data Length
                    LEN: u8,
                    /// Data Length Enable
                    LENEN: u2,
                    padding: u6 = 0,
                }),
                /// offset: 0x24
                reserved40: [4]u8,
                /// USART_INT Data
                /// offset: 0x28
                DATA: mmio.Mmio(packed struct(u32) {
                    /// Data Value
                    DATA: u32,
                }),
                /// offset: 0x2c
                reserved48: [4]u8,
                /// USART_INT Debug Control
                /// offset: 0x30
                DBGCTRL: mmio.Mmio(packed struct(u8) {
                    /// Debug Mode
                    DBGSTOP: u1,
                    padding: u7 = 0,
                }),
            },
        };

        pub const SUPC = extern struct {
            pub const SUPC_BBPS__CONF = enum(u1) {
                /// The power switch is handled by the BOD33
                BOD33 = 0x0,
                /// In Backup Domain, the backup domain is always supplied by battery backup power
                FORCED = 0x1,
            };

            pub const SUPC_BOD33__ACTION = enum(u2) {
                /// No action
                NONE = 0x0,
                /// The BOD33 generates a reset
                RESET = 0x1,
                /// The BOD33 generates an interrupt
                INT = 0x2,
                /// The BOD33 puts the device in backup sleep mode
                BKUP = 0x3,
            };

            pub const SUPC_BOD33__PSEL = enum(u3) {
                /// Not divided
                NODIV = 0x0,
                /// Divide clock by 4
                DIV4 = 0x1,
                /// Divide clock by 8
                DIV8 = 0x2,
                /// Divide clock by 16
                DIV16 = 0x3,
                /// Divide clock by 32
                DIV32 = 0x4,
                /// Divide clock by 64
                DIV64 = 0x5,
                /// Divide clock by 128
                DIV128 = 0x6,
                /// Divide clock by 256
                DIV256 = 0x7,
            };

            pub const SUPC_VREF__SEL = enum(u3) {
                /// 1.0V voltage reference typical value
                @"1V0" = 0x0,
                /// 1.1V voltage reference typical value
                @"1V1" = 0x1,
                /// 1.2V voltage reference typical value
                @"1V2" = 0x2,
                /// 1.25V voltage reference typical value
                @"1V25" = 0x3,
                /// 2.0V voltage reference typical value
                @"2V0" = 0x4,
                /// 2.2V voltage reference typical value
                @"2V2" = 0x5,
                /// 2.4V voltage reference typical value
                @"2V4" = 0x6,
                /// 2.5V voltage reference typical value
                @"2V5" = 0x7,
            };

            pub const SUPC_VREG__SEL = enum(u1) {
                /// LDO selection
                LDO = 0x0,
                /// Buck selection
                BUCK = 0x1,
            };

            /// Interrupt Enable Clear
            /// offset: 0x00
            INTENCLR: mmio.Mmio(packed struct(u32) {
                /// BOD33 Ready
                BOD33RDY: u1,
                /// BOD33 Detection
                BOD33DET: u1,
                /// BOD33 Synchronization Ready
                B33SRDY: u1,
                reserved8: u5 = 0,
                /// Voltage Regulator Ready
                VREGRDY: u1,
                reserved10: u1 = 0,
                /// VDDCORE Ready
                VCORERDY: u1,
                padding: u21 = 0,
            }),
            /// Interrupt Enable Set
            /// offset: 0x04
            INTENSET: mmio.Mmio(packed struct(u32) {
                /// BOD33 Ready
                BOD33RDY: u1,
                /// BOD33 Detection
                BOD33DET: u1,
                /// BOD33 Synchronization Ready
                B33SRDY: u1,
                reserved8: u5 = 0,
                /// Voltage Regulator Ready
                VREGRDY: u1,
                reserved10: u1 = 0,
                /// VDDCORE Ready
                VCORERDY: u1,
                padding: u21 = 0,
            }),
            /// Interrupt Flag Status and Clear
            /// offset: 0x08
            INTFLAG: mmio.Mmio(packed struct(u32) {
                /// BOD33 Ready
                BOD33RDY: u1,
                /// BOD33 Detection
                BOD33DET: u1,
                /// BOD33 Synchronization Ready
                B33SRDY: u1,
                reserved8: u5 = 0,
                /// Voltage Regulator Ready
                VREGRDY: u1,
                reserved10: u1 = 0,
                /// VDDCORE Ready
                VCORERDY: u1,
                padding: u21 = 0,
            }),
            /// Power and Clocks Status
            /// offset: 0x0c
            STATUS: mmio.Mmio(packed struct(u32) {
                /// BOD33 Ready
                BOD33RDY: u1,
                /// BOD33 Detection
                BOD33DET: u1,
                /// BOD33 Synchronization Ready
                B33SRDY: u1,
                reserved8: u5 = 0,
                /// Voltage Regulator Ready
                VREGRDY: u1,
                reserved10: u1 = 0,
                /// VDDCORE Ready
                VCORERDY: u1,
                padding: u21 = 0,
            }),
            /// BOD33 Control
            /// offset: 0x10
            BOD33: mmio.Mmio(packed struct(u32) {
                reserved1: u1 = 0,
                /// Enable
                ENABLE: u1,
                /// Action when Threshold Crossed
                ACTION: SUPC_BOD33__ACTION,
                /// Configuration in Standby mode
                STDBYCFG: u1,
                /// Run in Standby mode
                RUNSTDBY: u1,
                /// Run in Hibernate mode
                RUNHIB: u1,
                /// Run in Backup mode
                RUNBKUP: u1,
                /// Hysteresis value
                HYST: u4,
                /// Prescaler Select
                PSEL: SUPC_BOD33__PSEL,
                reserved16: u1 = 0,
                /// Threshold Level for VDD
                LEVEL: u8,
                /// Threshold Level in battery backup sleep mode for VBAT
                VBATLEVEL: u8,
            }),
            /// offset: 0x14
            reserved24: [4]u8,
            /// VREG Control
            /// offset: 0x18
            VREG: mmio.Mmio(packed struct(u32) {
                reserved1: u1 = 0,
                /// Enable
                ENABLE: u1,
                /// Voltage Regulator Selection
                SEL: SUPC_VREG__SEL,
                reserved7: u4 = 0,
                /// Run in Backup mode
                RUNBKUP: u1,
                reserved16: u8 = 0,
                /// Voltage Scaling Enable
                VSEN: u1,
                reserved24: u7 = 0,
                /// Voltage Scaling Period
                VSPER: u3,
                padding: u5 = 0,
            }),
            /// VREF Control
            /// offset: 0x1c
            VREF: mmio.Mmio(packed struct(u32) {
                reserved1: u1 = 0,
                /// Temperature Sensor Output Enable
                TSEN: u1,
                /// Voltage Reference Output Enable
                VREFOE: u1,
                /// Temperature Sensor Selection
                TSSEL: u1,
                reserved6: u2 = 0,
                /// Run during Standby
                RUNSTDBY: u1,
                /// On Demand Contrl
                ONDEMAND: u1,
                reserved16: u8 = 0,
                /// Voltage Reference Selection
                SEL: SUPC_VREF__SEL,
                padding: u12 = 0,
            }),
            /// Battery Backup Power Switch
            /// offset: 0x20
            BBPS: mmio.Mmio(packed struct(u32) {
                /// Battery Backup Configuration
                CONF: SUPC_BBPS__CONF,
                reserved2: u1 = 0,
                /// Wake Enable
                WAKEEN: u1,
                padding: u29 = 0,
            }),
            /// Backup Output Control
            /// offset: 0x24
            BKOUT: mmio.Mmio(packed struct(u32) {
                /// Enable OUT0
                ENOUT0: u1,
                /// Enable OUT1
                ENOUT1: u1,
                reserved8: u6 = 0,
                /// Clear OUT0
                CLROUT0: u1,
                /// Clear OUT1
                CLROUT1: u1,
                reserved16: u6 = 0,
                /// Set OUT0
                SETOUT0: u1,
                /// Set OUT1
                SETOUT1: u1,
                reserved24: u6 = 0,
                /// RTC Toggle OUT0
                RTCTGLOUT0: u1,
                /// RTC Toggle OUT1
                RTCTGLOUT1: u1,
                padding: u6 = 0,
            }),
            /// Backup Input Control
            /// offset: 0x28
            BKIN: mmio.Mmio(packed struct(u32) {
                /// Backup Input 0
                BKIN0: u1,
                /// Backup Input 1
                BKIN1: u1,
                padding: u30 = 0,
            }),
        };

        pub const SysTick = extern struct {
            pub const SysTick_CALIB__NOREF = enum(u1) {
                /// The reference clock is provided
                VALUE_0 = 0x0,
                /// The reference clock is not provided
                VALUE_1 = 0x1,
            };

            pub const SysTick_CALIB__SKEW = enum(u1) {
                /// 10ms calibration value is exact
                VALUE_0 = 0x0,
                /// 10ms calibration value is inexact, because of the clock frequency
                VALUE_1 = 0x1,
            };

            pub const SysTick_CSR__CLKSOURCE = enum(u1) {
                /// External clock
                VALUE_0 = 0x0,
                /// Processor clock
                VALUE_1 = 0x1,
            };

            pub const SysTick_CSR__ENABLE = enum(u1) {
                /// Counter disabled
                VALUE_0 = 0x0,
                /// Counter enabled
                VALUE_1 = 0x1,
            };

            pub const SysTick_CSR__TICKINT = enum(u1) {
                /// Counting down to 0 does not assert the SysTick exception request
                VALUE_0 = 0x0,
                /// Counting down to 0 asserts the SysTick exception request
                VALUE_1 = 0x1,
            };

            /// SysTick Control and Status Register
            /// offset: 0x00
            CSR: mmio.Mmio(packed struct(u32) {
                /// SysTick Counter Enable
                ENABLE: SysTick_CSR__ENABLE,
                /// SysTick Exception Request Enable
                TICKINT: SysTick_CSR__TICKINT,
                /// Clock Source 0=external, 1=processor
                CLKSOURCE: SysTick_CSR__CLKSOURCE,
                reserved16: u13 = 0,
                /// Timer counted to 0 since last read of register
                COUNTFLAG: u1,
                padding: u15 = 0,
            }),
            /// SysTick Reload Value Register
            /// offset: 0x04
            RVR: mmio.Mmio(packed struct(u32) {
                /// Value to load into the SysTick Current Value Register when the counter reaches 0
                RELOAD: u24,
                padding: u8 = 0,
            }),
            /// SysTick Current Value Register
            /// offset: 0x08
            CVR: mmio.Mmio(packed struct(u32) {
                /// Current value at the time the register is accessed
                CURRENT: u24,
                padding: u8 = 0,
            }),
            /// SysTick Calibration Value Register
            /// offset: 0x0c
            CALIB: mmio.Mmio(packed struct(u32) {
                /// Reload value to use for 10ms timing
                TENMS: u24,
                reserved30: u6 = 0,
                /// TENMS is rounded from non-integer ratio
                SKEW: SysTick_CALIB__SKEW,
                /// No Separate Reference Clock
                NOREF: SysTick_CALIB__NOREF,
            }),
        };

        pub const SystemControl = extern struct {
            pub const SystemControl_AIRCR__ENDIANNESS = enum(u1) {
                /// Little-endian
                VALUE_0 = 0x0,
                /// Big-endian
                VALUE_1 = 0x1,
            };

            pub const SystemControl_AIRCR__SYSRESETREQ = enum(u1) {
                /// No system reset request
                VALUE_0 = 0x0,
                /// Asserts a signal to the outer system that requests a reset
                VALUE_1 = 0x1,
            };

            pub const SystemControl_CCR__STKALIGN = enum(u1) {
                /// 4-byte aligned
                VALUE_0 = 0x0,
                /// 8-byte aligned
                VALUE_1 = 0x1,
            };

            pub const SystemControl_CCR__UNALIGN_TRP = enum(u1) {
                /// Do not trap unaligned halfword and word accesses
                VALUE_0 = 0x0,
                /// Trap unaligned halfword and word accesses
                VALUE_1 = 0x1,
            };

            pub const SystemControl_CPACR__CP10 = enum(u2) {
                /// Access denied
                DENIED = 0x0,
                /// Privileged access only
                PRIV = 0x1,
                /// Full access
                FULL = 0x3,
                _,
            };

            pub const SystemControl_CPACR__CP11 = enum(u2) {
                /// Access denied
                DENIED = 0x0,
                /// Privileged access only
                PRIV = 0x1,
                /// Full access
                FULL = 0x3,
                _,
            };

            pub const SystemControl_ICSR__NMIPENDSET = enum(u1) {
                /// Write: no effect; read: NMI exception is not pending
                VALUE_0 = 0x0,
                /// Write: changes NMI exception state to pending; read: NMI exception is pending
                VALUE_1 = 0x1,
            };

            pub const SystemControl_ICSR__PENDSTCLR = enum(u1) {
                /// No effect
                VALUE_0 = 0x0,
                /// Removes the pending state from the SysTick exception
                VALUE_1 = 0x1,
            };

            pub const SystemControl_ICSR__PENDSTSET = enum(u1) {
                /// Write: no effect; read: SysTick exception is not pending
                VALUE_0 = 0x0,
                /// Write: changes SysTick exception state to pending; read: SysTick exception is pending
                VALUE_1 = 0x1,
            };

            pub const SystemControl_ICSR__PENDSVCLR = enum(u1) {
                /// No effect
                VALUE_0 = 0x0,
                /// Removes the pending state from the PendSV exception
                VALUE_1 = 0x1,
            };

            pub const SystemControl_ICSR__PENDSVSET = enum(u1) {
                /// Write: no effect; read: PendSV exception is not pending
                VALUE_0 = 0x0,
                /// Write: changes PendSV exception state to pending; read: PendSV exception is pending
                VALUE_1 = 0x1,
            };

            pub const SystemControl_SCR__SEVONPEND = enum(u1) {
                /// Only enabled interrupts or events can wakeup the processor, disabled interrupts are excluded
                VALUE_0 = 0x0,
                /// Enabled events and all interrupts, including disabled interrupts, can wakeup the processor
                VALUE_1 = 0x1,
            };

            pub const SystemControl_SCR__SLEEPDEEP = enum(u1) {
                /// Sleep
                VALUE_0 = 0x0,
                /// Deep sleep
                VALUE_1 = 0x1,
            };

            pub const SystemControl_SCR__SLEEPONEXIT = enum(u1) {
                /// Do not sleep when returning to Thread mode
                VALUE_0 = 0x0,
                /// Enter sleep, or deep sleep, on return from an ISR
                VALUE_1 = 0x1,
            };

            /// offset: 0x00
            reserved4: [4]u8,
            /// Interrupt Controller Type Register
            /// offset: 0x04
            ICTR: mmio.Mmio(packed struct(u32) {
                INTLINESNUM: u4,
                padding: u28 = 0,
            }),
            /// Auxiliary Control Register
            /// offset: 0x08
            ACTLR: mmio.Mmio(packed struct(u32) {
                /// Disable interruption of LDM/STM instructions
                DISMCYCINT: u1,
                /// Disable wruite buffer use during default memory map accesses
                DISDEFWBUF: u1,
                /// Disable IT folding
                DISFOLD: u1,
                reserved8: u5 = 0,
                /// Disable automatic update of CONTROL.FPCA
                DISFPCA: u1,
                /// Disable out-of-order FP instructions
                DISOOFP: u1,
                padding: u22 = 0,
            }),
            /// offset: 0x0c
            reserved3328: [3316]u8,
            /// CPUID Base Register
            /// offset: 0xd00
            CPUID: mmio.Mmio(packed struct(u32) {
                /// Processor revision number
                REVISION: u4,
                /// Process Part Number, 0xC24=Cortex-M4
                PARTNO: u12,
                /// Constant
                CONSTANT: u4,
                /// Variant number
                VARIANT: u4,
                /// Implementer code, 0x41=ARM
                IMPLEMENTER: u8,
            }),
            /// Interrupt Control and State Register
            /// offset: 0xd04
            ICSR: mmio.Mmio(packed struct(u32) {
                /// Active exception number
                VECTACTIVE: u9,
                reserved11: u2 = 0,
                /// No preempted active exceptions to execute
                RETTOBASE: u1,
                /// Exception number of the highest priority pending enabled exception
                VECTPENDING: u6,
                reserved22: u4 = 0,
                /// Interrupt pending flag
                ISRPENDING: u1,
                /// Debug only
                ISRPREEMPT: u1,
                reserved25: u1 = 0,
                /// SysTick clear-pending bit
                PENDSTCLR: SystemControl_ICSR__PENDSTCLR,
                /// SysTick set-pending bit
                PENDSTSET: SystemControl_ICSR__PENDSTSET,
                /// PendSV clear-pending bit
                PENDSVCLR: SystemControl_ICSR__PENDSVCLR,
                /// PendSV set-pending bit
                PENDSVSET: SystemControl_ICSR__PENDSVSET,
                reserved31: u2 = 0,
                /// NMI set-pending bit
                NMIPENDSET: SystemControl_ICSR__NMIPENDSET,
            }),
            /// Vector Table Offset Register
            /// offset: 0xd08
            VTOR: mmio.Mmio(packed struct(u32) {
                reserved7: u7 = 0,
                /// Vector table base offset
                TBLOFF: u25,
            }),
            /// Application Interrupt and Reset Control Register
            /// offset: 0xd0c
            AIRCR: mmio.Mmio(packed struct(u32) {
                /// Must write 0
                VECTRESET: u1,
                /// Must write 0
                VECTCLRACTIVE: u1,
                /// System Reset Request
                SYSRESETREQ: SystemControl_AIRCR__SYSRESETREQ,
                reserved8: u5 = 0,
                /// Interrupt priority grouping
                PRIGROUP: u3,
                reserved15: u4 = 0,
                /// Data endianness, 0=little, 1=big
                ENDIANNESS: SystemControl_AIRCR__ENDIANNESS,
                /// Register key
                VECTKEY: u16,
            }),
            /// System Control Register
            /// offset: 0xd10
            SCR: mmio.Mmio(packed struct(u32) {
                reserved1: u1 = 0,
                /// Sleep-on-exit on handler return
                SLEEPONEXIT: SystemControl_SCR__SLEEPONEXIT,
                /// Deep Sleep used as low power mode
                SLEEPDEEP: SystemControl_SCR__SLEEPDEEP,
                reserved4: u1 = 0,
                /// Send Event on Pending bit
                SEVONPEND: SystemControl_SCR__SEVONPEND,
                padding: u27 = 0,
            }),
            /// Configuration and Control Register
            /// offset: 0xd14
            CCR: mmio.Mmio(packed struct(u32) {
                /// Indicates how processor enters Thread mode
                NONBASETHRDENA: u1,
                /// Enables unprivileged software access to STIR register
                USERSETMPEND: u1,
                reserved3: u1 = 0,
                /// Enables unaligned access traps
                UNALIGN_TRP: SystemControl_CCR__UNALIGN_TRP,
                /// Enables divide by 0 trap
                DIV_0_TRP: u1,
                reserved8: u3 = 0,
                /// Ignore LDM/STM BusFault for -1/-2 priority handlers
                BFHFNMIGN: u1,
                /// Indicates stack alignment on exception entry
                STKALIGN: SystemControl_CCR__STKALIGN,
                padding: u22 = 0,
            }),
            /// System Handler Priority Register 1
            /// offset: 0xd18
            SHPR1: mmio.Mmio(packed struct(u32) {
                /// Priority of system handler 4, MemManage
                PRI_4: u8,
                /// Priority of system handler 5, BusFault
                PRI_5: u8,
                /// Priority of system handler 6, UsageFault
                PRI_6: u8,
                padding: u8 = 0,
            }),
            /// System Handler Priority Register 2
            /// offset: 0xd1c
            SHPR2: mmio.Mmio(packed struct(u32) {
                reserved24: u24 = 0,
                /// Priority of system handler 11, SVCall
                PRI_11: u8,
            }),
            /// System Handler Priority Register 3
            /// offset: 0xd20
            SHPR3: mmio.Mmio(packed struct(u32) {
                reserved16: u16 = 0,
                /// Priority of system handler 14, PendSV
                PRI_14: u8,
                /// Priority of system handler 15, SysTick exception
                PRI_15: u8,
            }),
            /// System Handler Control and State Register
            /// offset: 0xd24
            SHCSR: mmio.Mmio(packed struct(u32) {
                /// MemManage exception active bit
                MEMFAULTACT: u1,
                /// BusFault exception active bit
                BUSFAULTACT: u1,
                reserved3: u1 = 0,
                /// UsageFault exception active bit
                USGFAULTACT: u1,
                reserved7: u3 = 0,
                /// SVCall active bit
                SVCALLACT: u1,
                /// DebugMonitor exception active bit
                MONITORACT: u1,
                reserved10: u1 = 0,
                /// PendSV exception active bit
                PENDSVACT: u1,
                /// SysTick exception active bit
                SYSTICKACT: u1,
                /// UsageFault exception pending bit
                USGFAULTPENDED: u1,
                /// MemManage exception pending bit
                MEMFAULTPENDED: u1,
                /// BusFault exception pending bit
                BUSFAULTPENDED: u1,
                /// SVCall pending bit
                SVCALLPENDED: u1,
                /// MemManage enable bit
                MEMFAULTENA: u1,
                /// BusFault enable bit
                BUSFAULTENA: u1,
                /// UsageFault enable bit
                USGFAULTENA: u1,
                padding: u13 = 0,
            }),
            /// Configurable Fault Status Register
            /// offset: 0xd28
            CFSR: mmio.Mmio(packed struct(u32) {
                /// Instruction access violation
                IACCVIOL: u1,
                /// Data access violation
                DACCVIOL: u1,
                reserved3: u1 = 0,
                /// MemManage Fault on unstacking for exception return
                MUNSTKERR: u1,
                /// MemManage Fault on stacking for exception entry
                MSTKERR: u1,
                /// MemManager Fault occured during FP lazy state preservation
                MLSPERR: u1,
                reserved7: u1 = 0,
                /// MemManage Fault Address Register valid
                MMARVALID: u1,
                /// Instruction bus error
                IBUSERR: u1,
                /// Precise data bus error
                PRECISERR: u1,
                /// Imprecise data bus error
                IMPRECISERR: u1,
                /// BusFault on unstacking for exception return
                UNSTKERR: u1,
                /// BusFault on stacking for exception entry
                STKERR: u1,
                /// BusFault occured during FP lazy state preservation
                LSPERR: u1,
                reserved15: u1 = 0,
                /// BusFault Address Register valid
                BFARVALID: u1,
                /// Undefined instruction UsageFault
                UNDEFINSTR: u1,
                /// Invalid state UsageFault
                INVSTATE: u1,
                /// Invalid PC load UsageFault
                INVPC: u1,
                /// No coprocessor UsageFault
                NOCP: u1,
                reserved24: u4 = 0,
                /// Unaligned access UsageFault
                UNALIGNED: u1,
                /// Divide by zero UsageFault
                DIVBYZERO: u1,
                padding: u6 = 0,
            }),
            /// HardFault Status Register
            /// offset: 0xd2c
            HFSR: mmio.Mmio(packed struct(u32) {
                reserved1: u1 = 0,
                /// BusFault on a Vector Table read during exception processing
                VECTTBL: u1,
                reserved30: u28 = 0,
                /// Forced Hard Fault
                FORCED: u1,
                /// Debug: always write 0
                DEBUGEVT: u1,
            }),
            /// Debug Fault Status Register
            /// offset: 0xd30
            DFSR: mmio.Mmio(packed struct(u32) {
                HALTED: u1,
                BKPT: u1,
                DWTTRAP: u1,
                VCATCH: u1,
                EXTERNAL: u1,
                padding: u27 = 0,
            }),
            /// MemManage Fault Address Register
            /// offset: 0xd34
            MMFAR: mmio.Mmio(packed struct(u32) {
                /// Address that generated the MemManage fault
                ADDRESS: u32,
            }),
            /// BusFault Address Register
            /// offset: 0xd38
            BFAR: mmio.Mmio(packed struct(u32) {
                /// Address that generated the BusFault
                ADDRESS: u32,
            }),
            /// Auxiliary Fault Status Register
            /// offset: 0xd3c
            AFSR: mmio.Mmio(packed struct(u32) {
                /// AUXFAULT input signals
                IMPDEF: u32,
            }),
            /// Processor Feature Register
            /// offset: 0xd40
            PFR: [2]u32,
            /// Debug Feature Register
            /// offset: 0xd48
            DFR: u32,
            /// Auxiliary Feature Register
            /// offset: 0xd4c
            ADR: u32,
            /// Memory Model Feature Register
            /// offset: 0xd50
            MMFR: [4]u32,
            /// Instruction Set Attributes Register
            /// offset: 0xd60
            ISAR: [5]u32,
            /// offset: 0xd74
            reserved3464: [20]u8,
            /// Coprocessor Access Control Register
            /// offset: 0xd88
            CPACR: mmio.Mmio(packed struct(u32) {
                reserved20: u20 = 0,
                /// Access privileges for coprocessor 10
                CP10: SystemControl_CPACR__CP10,
                /// Access privileges for coprocessor 11
                CP11: SystemControl_CPACR__CP11,
                padding: u8 = 0,
            }),
        };

        pub const TC = extern union {
            pub const Mode = enum {
                COUNT8,
                COUNT16,
                COUNT32,
            };

            pub fn get_mode(self: *volatile @This()) Mode {
                {
                    const value = self.CTRLA.read().MODE;
                    switch (value) {
                        1,
                        => return .COUNT8,
                        else => {},
                    }
                }
                {
                    const value = self.CTRLA.read().MODE;
                    switch (value) {
                        0,
                        => return .COUNT16,
                        else => {},
                    }
                }
                {
                    const value = self.CTRLA.read().MODE;
                    switch (value) {
                        2,
                        => return .COUNT32,
                        else => {},
                    }
                }

                unreachable;
            }

            pub const TC_CTRLA__CAPTMODE0 = enum(u2) {
                /// Default capture
                DEFAULT = 0x0,
                /// Minimum capture
                CAPTMIN = 0x1,
                /// Maximum capture
                CAPTMAX = 0x2,
                _,
            };

            pub const TC_CTRLA__CAPTMODE1 = enum(u2) {
                /// Default capture
                DEFAULT = 0x0,
                /// Minimum capture
                CAPTMIN = 0x1,
                /// Maximum capture
                CAPTMAX = 0x2,
                _,
            };

            pub const TC_CTRLA__MODE = enum(u2) {
                /// Counter in 16-bit mode
                COUNT16 = 0x0,
                /// Counter in 8-bit mode
                COUNT8 = 0x1,
                /// Counter in 32-bit mode
                COUNT32 = 0x2,
                _,
            };

            pub const TC_CTRLA__PRESCALER = enum(u3) {
                /// Prescaler: GCLK_TC
                DIV1 = 0x0,
                /// Prescaler: GCLK_TC/2
                DIV2 = 0x1,
                /// Prescaler: GCLK_TC/4
                DIV4 = 0x2,
                /// Prescaler: GCLK_TC/8
                DIV8 = 0x3,
                /// Prescaler: GCLK_TC/16
                DIV16 = 0x4,
                /// Prescaler: GCLK_TC/64
                DIV64 = 0x5,
                /// Prescaler: GCLK_TC/256
                DIV256 = 0x6,
                /// Prescaler: GCLK_TC/1024
                DIV1024 = 0x7,
            };

            pub const TC_CTRLA__PRESCSYNC = enum(u2) {
                /// Reload or reset the counter on next generic clock
                GCLK = 0x0,
                /// Reload or reset the counter on next prescaler clock
                PRESC = 0x1,
                /// Reload or reset the counter on next generic clock and reset the prescaler counter
                RESYNC = 0x2,
                _,
            };

            pub const TC_CTRLBCLR__CMD = enum(u3) {
                /// No action
                NONE = 0x0,
                /// Force a start, restart or retrigger
                RETRIGGER = 0x1,
                /// Force a stop
                STOP = 0x2,
                /// Force update of double-buffered register
                UPDATE = 0x3,
                /// Force a read synchronization of COUNT
                READSYNC = 0x4,
                _,
            };

            pub const TC_CTRLBSET__CMD = enum(u3) {
                /// No action
                NONE = 0x0,
                /// Force a start, restart or retrigger
                RETRIGGER = 0x1,
                /// Force a stop
                STOP = 0x2,
                /// Force update of double-buffered register
                UPDATE = 0x3,
                /// Force a read synchronization of COUNT
                READSYNC = 0x4,
                _,
            };

            pub const TC_EVCTRL__EVACT = enum(u3) {
                /// Event action disabled
                OFF = 0x0,
                /// Start, restart or retrigger TC on event
                RETRIGGER = 0x1,
                /// Count on event
                COUNT = 0x2,
                /// Start TC on event
                START = 0x3,
                /// Time stamp capture
                STAMP = 0x4,
                /// Period catured in CC0, pulse width in CC1
                PPW = 0x5,
                /// Period catured in CC1, pulse width in CC0
                PWP = 0x6,
                /// Pulse width capture
                PW = 0x7,
            };

            pub const TC_WAVE__WAVEGEN = enum(u2) {
                /// Normal frequency
                NFRQ = 0x0,
                /// Match frequency
                MFRQ = 0x1,
                /// Normal PWM
                NPWM = 0x2,
                /// Match PWM
                MPWM = 0x3,
            };

            COUNT8: extern struct {
                /// Control A
                /// offset: 0x00
                CTRLA: mmio.Mmio(packed struct(u32) {
                    /// Software Reset
                    SWRST: u1,
                    /// Enable
                    ENABLE: u1,
                    /// Timer Counter Mode
                    MODE: TC_CTRLA__MODE,
                    /// Prescaler and Counter Synchronization
                    PRESCSYNC: TC_CTRLA__PRESCSYNC,
                    /// Run during Standby
                    RUNSTDBY: u1,
                    /// Clock On Demand
                    ONDEMAND: u1,
                    /// Prescaler
                    PRESCALER: TC_CTRLA__PRESCALER,
                    /// Auto Lock
                    ALOCK: u1,
                    reserved16: u4 = 0,
                    /// Capture Channel 0 Enable
                    CAPTEN0: u1,
                    /// Capture Channel 1 Enable
                    CAPTEN1: u1,
                    reserved20: u2 = 0,
                    /// Capture On Pin 0 Enable
                    COPEN0: u1,
                    /// Capture On Pin 1 Enable
                    COPEN1: u1,
                    reserved24: u2 = 0,
                    /// Capture Mode Channel 0
                    CAPTMODE0: TC_CTRLA__CAPTMODE0,
                    reserved27: u1 = 0,
                    /// Capture mode Channel 1
                    CAPTMODE1: TC_CTRLA__CAPTMODE1,
                    padding: u3 = 0,
                }),
                /// Control B Clear
                /// offset: 0x04
                CTRLBCLR: mmio.Mmio(packed struct(u8) {
                    /// Counter Direction
                    DIR: u1,
                    /// Lock Update
                    LUPD: u1,
                    /// One-Shot on Counter
                    ONESHOT: u1,
                    reserved5: u2 = 0,
                    /// Command
                    CMD: TC_CTRLBCLR__CMD,
                }),
                /// Control B Set
                /// offset: 0x05
                CTRLBSET: mmio.Mmio(packed struct(u8) {
                    /// Counter Direction
                    DIR: u1,
                    /// Lock Update
                    LUPD: u1,
                    /// One-Shot on Counter
                    ONESHOT: u1,
                    reserved5: u2 = 0,
                    /// Command
                    CMD: TC_CTRLBSET__CMD,
                }),
                /// Event Control
                /// offset: 0x06
                EVCTRL: mmio.Mmio(packed struct(u16) {
                    /// Event Action
                    EVACT: TC_EVCTRL__EVACT,
                    reserved4: u1 = 0,
                    /// TC Event Input Polarity
                    TCINV: u1,
                    /// TC Event Enable
                    TCEI: u1,
                    reserved8: u2 = 0,
                    /// Event Output Enable
                    OVFEO: u1,
                    reserved12: u3 = 0,
                    /// MC Event Output Enable 0
                    MCEO0: u1,
                    /// MC Event Output Enable 1
                    MCEO1: u1,
                    padding: u2 = 0,
                }),
                /// Interrupt Enable Clear
                /// offset: 0x08
                INTENCLR: mmio.Mmio(packed struct(u8) {
                    /// OVF Interrupt Disable
                    OVF: u1,
                    /// ERR Interrupt Disable
                    ERR: u1,
                    reserved4: u2 = 0,
                    /// MC Interrupt Disable 0
                    MC0: u1,
                    /// MC Interrupt Disable 1
                    MC1: u1,
                    padding: u2 = 0,
                }),
                /// Interrupt Enable Set
                /// offset: 0x09
                INTENSET: mmio.Mmio(packed struct(u8) {
                    /// OVF Interrupt Enable
                    OVF: u1,
                    /// ERR Interrupt Enable
                    ERR: u1,
                    reserved4: u2 = 0,
                    /// MC Interrupt Enable 0
                    MC0: u1,
                    /// MC Interrupt Enable 1
                    MC1: u1,
                    padding: u2 = 0,
                }),
                /// Interrupt Flag Status and Clear
                /// offset: 0x0a
                INTFLAG: mmio.Mmio(packed struct(u8) {
                    /// OVF Interrupt Flag
                    OVF: u1,
                    /// ERR Interrupt Flag
                    ERR: u1,
                    reserved4: u2 = 0,
                    /// MC Interrupt Flag 0
                    MC0: u1,
                    /// MC Interrupt Flag 1
                    MC1: u1,
                    padding: u2 = 0,
                }),
                /// Status
                /// offset: 0x0b
                STATUS: mmio.Mmio(packed struct(u8) {
                    /// Stop Status Flag
                    STOP: u1,
                    /// Slave Status Flag
                    SLAVE: u1,
                    reserved3: u1 = 0,
                    /// Synchronization Busy Status
                    PERBUFV: u1,
                    /// Compare channel buffer 0 valid
                    CCBUFV0: u1,
                    /// Compare channel buffer 1 valid
                    CCBUFV1: u1,
                    padding: u2 = 0,
                }),
                /// Waveform Generation Control
                /// offset: 0x0c
                WAVE: mmio.Mmio(packed struct(u8) {
                    /// Waveform Generation Mode
                    WAVEGEN: TC_WAVE__WAVEGEN,
                    padding: u6 = 0,
                }),
                /// Control C
                /// offset: 0x0d
                DRVCTRL: mmio.Mmio(packed struct(u8) {
                    /// Output Waveform Invert Enable 0
                    INVEN0: u1,
                    /// Output Waveform Invert Enable 1
                    INVEN1: u1,
                    padding: u6 = 0,
                }),
                /// offset: 0x0e
                reserved15: [1]u8,
                /// Debug Control
                /// offset: 0x0f
                DBGCTRL: mmio.Mmio(packed struct(u8) {
                    /// Run During Debug
                    DBGRUN: u1,
                    padding: u7 = 0,
                }),
                /// Synchronization Status
                /// offset: 0x10
                SYNCBUSY: mmio.Mmio(packed struct(u32) {
                    /// swrst
                    SWRST: u1,
                    /// enable
                    ENABLE: u1,
                    /// CTRLB
                    CTRLB: u1,
                    /// STATUS
                    STATUS: u1,
                    /// Counter
                    COUNT: u1,
                    /// Period
                    PER: u1,
                    /// Compare Channel 0
                    CC0: u1,
                    /// Compare Channel 1
                    CC1: u1,
                    padding: u24 = 0,
                }),
                /// COUNT8 Count
                /// offset: 0x14
                COUNT: mmio.Mmio(packed struct(u8) {
                    /// Counter Value
                    COUNT: u8,
                }),
                /// offset: 0x15
                reserved27: [6]u8,
                /// COUNT8 Period
                /// offset: 0x1b
                PER: mmio.Mmio(packed struct(u8) {
                    /// Period Value
                    PER: u8,
                }),
                /// COUNT8 Compare and Capture
                /// offset: 0x1c
                CC: [2]mmio.Mmio(packed struct(u8) {
                    /// Counter/Compare Value
                    CC: u8,
                }),
                /// offset: 0x1e
                reserved47: [17]u8,
                /// COUNT8 Period Buffer
                /// offset: 0x2f
                PERBUF: mmio.Mmio(packed struct(u8) {
                    /// Period Buffer Value
                    PERBUF: u8,
                }),
                /// COUNT8 Compare and Capture Buffer
                /// offset: 0x30
                CCBUF: [2]mmio.Mmio(packed struct(u8) {
                    /// Counter/Compare Buffer Value
                    CCBUF: u8,
                }),
            },
            COUNT16: extern struct {
                /// Control A
                /// offset: 0x00
                CTRLA: mmio.Mmio(packed struct(u32) {
                    /// Software Reset
                    SWRST: u1,
                    /// Enable
                    ENABLE: u1,
                    /// Timer Counter Mode
                    MODE: TC_CTRLA__MODE,
                    /// Prescaler and Counter Synchronization
                    PRESCSYNC: TC_CTRLA__PRESCSYNC,
                    /// Run during Standby
                    RUNSTDBY: u1,
                    /// Clock On Demand
                    ONDEMAND: u1,
                    /// Prescaler
                    PRESCALER: TC_CTRLA__PRESCALER,
                    /// Auto Lock
                    ALOCK: u1,
                    reserved16: u4 = 0,
                    /// Capture Channel 0 Enable
                    CAPTEN0: u1,
                    /// Capture Channel 1 Enable
                    CAPTEN1: u1,
                    reserved20: u2 = 0,
                    /// Capture On Pin 0 Enable
                    COPEN0: u1,
                    /// Capture On Pin 1 Enable
                    COPEN1: u1,
                    reserved24: u2 = 0,
                    /// Capture Mode Channel 0
                    CAPTMODE0: TC_CTRLA__CAPTMODE0,
                    reserved27: u1 = 0,
                    /// Capture mode Channel 1
                    CAPTMODE1: TC_CTRLA__CAPTMODE1,
                    padding: u3 = 0,
                }),
                /// Control B Clear
                /// offset: 0x04
                CTRLBCLR: mmio.Mmio(packed struct(u8) {
                    /// Counter Direction
                    DIR: u1,
                    /// Lock Update
                    LUPD: u1,
                    /// One-Shot on Counter
                    ONESHOT: u1,
                    reserved5: u2 = 0,
                    /// Command
                    CMD: TC_CTRLBCLR__CMD,
                }),
                /// Control B Set
                /// offset: 0x05
                CTRLBSET: mmio.Mmio(packed struct(u8) {
                    /// Counter Direction
                    DIR: u1,
                    /// Lock Update
                    LUPD: u1,
                    /// One-Shot on Counter
                    ONESHOT: u1,
                    reserved5: u2 = 0,
                    /// Command
                    CMD: TC_CTRLBSET__CMD,
                }),
                /// Event Control
                /// offset: 0x06
                EVCTRL: mmio.Mmio(packed struct(u16) {
                    /// Event Action
                    EVACT: TC_EVCTRL__EVACT,
                    reserved4: u1 = 0,
                    /// TC Event Input Polarity
                    TCINV: u1,
                    /// TC Event Enable
                    TCEI: u1,
                    reserved8: u2 = 0,
                    /// Event Output Enable
                    OVFEO: u1,
                    reserved12: u3 = 0,
                    /// MC Event Output Enable 0
                    MCEO0: u1,
                    /// MC Event Output Enable 1
                    MCEO1: u1,
                    padding: u2 = 0,
                }),
                /// Interrupt Enable Clear
                /// offset: 0x08
                INTENCLR: mmio.Mmio(packed struct(u8) {
                    /// OVF Interrupt Disable
                    OVF: u1,
                    /// ERR Interrupt Disable
                    ERR: u1,
                    reserved4: u2 = 0,
                    /// MC Interrupt Disable 0
                    MC0: u1,
                    /// MC Interrupt Disable 1
                    MC1: u1,
                    padding: u2 = 0,
                }),
                /// Interrupt Enable Set
                /// offset: 0x09
                INTENSET: mmio.Mmio(packed struct(u8) {
                    /// OVF Interrupt Enable
                    OVF: u1,
                    /// ERR Interrupt Enable
                    ERR: u1,
                    reserved4: u2 = 0,
                    /// MC Interrupt Enable 0
                    MC0: u1,
                    /// MC Interrupt Enable 1
                    MC1: u1,
                    padding: u2 = 0,
                }),
                /// Interrupt Flag Status and Clear
                /// offset: 0x0a
                INTFLAG: mmio.Mmio(packed struct(u8) {
                    /// OVF Interrupt Flag
                    OVF: u1,
                    /// ERR Interrupt Flag
                    ERR: u1,
                    reserved4: u2 = 0,
                    /// MC Interrupt Flag 0
                    MC0: u1,
                    /// MC Interrupt Flag 1
                    MC1: u1,
                    padding: u2 = 0,
                }),
                /// Status
                /// offset: 0x0b
                STATUS: mmio.Mmio(packed struct(u8) {
                    /// Stop Status Flag
                    STOP: u1,
                    /// Slave Status Flag
                    SLAVE: u1,
                    reserved3: u1 = 0,
                    /// Synchronization Busy Status
                    PERBUFV: u1,
                    /// Compare channel buffer 0 valid
                    CCBUFV0: u1,
                    /// Compare channel buffer 1 valid
                    CCBUFV1: u1,
                    padding: u2 = 0,
                }),
                /// Waveform Generation Control
                /// offset: 0x0c
                WAVE: mmio.Mmio(packed struct(u8) {
                    /// Waveform Generation Mode
                    WAVEGEN: TC_WAVE__WAVEGEN,
                    padding: u6 = 0,
                }),
                /// Control C
                /// offset: 0x0d
                DRVCTRL: mmio.Mmio(packed struct(u8) {
                    /// Output Waveform Invert Enable 0
                    INVEN0: u1,
                    /// Output Waveform Invert Enable 1
                    INVEN1: u1,
                    padding: u6 = 0,
                }),
                /// offset: 0x0e
                reserved15: [1]u8,
                /// Debug Control
                /// offset: 0x0f
                DBGCTRL: mmio.Mmio(packed struct(u8) {
                    /// Run During Debug
                    DBGRUN: u1,
                    padding: u7 = 0,
                }),
                /// Synchronization Status
                /// offset: 0x10
                SYNCBUSY: mmio.Mmio(packed struct(u32) {
                    /// swrst
                    SWRST: u1,
                    /// enable
                    ENABLE: u1,
                    /// CTRLB
                    CTRLB: u1,
                    /// STATUS
                    STATUS: u1,
                    /// Counter
                    COUNT: u1,
                    /// Period
                    PER: u1,
                    /// Compare Channel 0
                    CC0: u1,
                    /// Compare Channel 1
                    CC1: u1,
                    padding: u24 = 0,
                }),
                /// COUNT16 Count
                /// offset: 0x14
                COUNT: mmio.Mmio(packed struct(u16) {
                    /// Counter Value
                    COUNT: u16,
                }),
                /// offset: 0x16
                reserved28: [6]u8,
                /// COUNT16 Compare and Capture
                /// offset: 0x1c
                CC: [2]mmio.Mmio(packed struct(u16) {
                    /// Counter/Compare Value
                    CC: u16,
                }),
                /// offset: 0x20
                reserved48: [16]u8,
                /// COUNT16 Compare and Capture Buffer
                /// offset: 0x30
                CCBUF: [2]mmio.Mmio(packed struct(u16) {
                    /// Counter/Compare Buffer Value
                    CCBUF: u16,
                }),
            },
            COUNT32: extern struct {
                /// Control A
                /// offset: 0x00
                CTRLA: mmio.Mmio(packed struct(u32) {
                    /// Software Reset
                    SWRST: u1,
                    /// Enable
                    ENABLE: u1,
                    /// Timer Counter Mode
                    MODE: TC_CTRLA__MODE,
                    /// Prescaler and Counter Synchronization
                    PRESCSYNC: TC_CTRLA__PRESCSYNC,
                    /// Run during Standby
                    RUNSTDBY: u1,
                    /// Clock On Demand
                    ONDEMAND: u1,
                    /// Prescaler
                    PRESCALER: TC_CTRLA__PRESCALER,
                    /// Auto Lock
                    ALOCK: u1,
                    reserved16: u4 = 0,
                    /// Capture Channel 0 Enable
                    CAPTEN0: u1,
                    /// Capture Channel 1 Enable
                    CAPTEN1: u1,
                    reserved20: u2 = 0,
                    /// Capture On Pin 0 Enable
                    COPEN0: u1,
                    /// Capture On Pin 1 Enable
                    COPEN1: u1,
                    reserved24: u2 = 0,
                    /// Capture Mode Channel 0
                    CAPTMODE0: TC_CTRLA__CAPTMODE0,
                    reserved27: u1 = 0,
                    /// Capture mode Channel 1
                    CAPTMODE1: TC_CTRLA__CAPTMODE1,
                    padding: u3 = 0,
                }),
                /// Control B Clear
                /// offset: 0x04
                CTRLBCLR: mmio.Mmio(packed struct(u8) {
                    /// Counter Direction
                    DIR: u1,
                    /// Lock Update
                    LUPD: u1,
                    /// One-Shot on Counter
                    ONESHOT: u1,
                    reserved5: u2 = 0,
                    /// Command
                    CMD: TC_CTRLBCLR__CMD,
                }),
                /// Control B Set
                /// offset: 0x05
                CTRLBSET: mmio.Mmio(packed struct(u8) {
                    /// Counter Direction
                    DIR: u1,
                    /// Lock Update
                    LUPD: u1,
                    /// One-Shot on Counter
                    ONESHOT: u1,
                    reserved5: u2 = 0,
                    /// Command
                    CMD: TC_CTRLBSET__CMD,
                }),
                /// Event Control
                /// offset: 0x06
                EVCTRL: mmio.Mmio(packed struct(u16) {
                    /// Event Action
                    EVACT: TC_EVCTRL__EVACT,
                    reserved4: u1 = 0,
                    /// TC Event Input Polarity
                    TCINV: u1,
                    /// TC Event Enable
                    TCEI: u1,
                    reserved8: u2 = 0,
                    /// Event Output Enable
                    OVFEO: u1,
                    reserved12: u3 = 0,
                    /// MC Event Output Enable 0
                    MCEO0: u1,
                    /// MC Event Output Enable 1
                    MCEO1: u1,
                    padding: u2 = 0,
                }),
                /// Interrupt Enable Clear
                /// offset: 0x08
                INTENCLR: mmio.Mmio(packed struct(u8) {
                    /// OVF Interrupt Disable
                    OVF: u1,
                    /// ERR Interrupt Disable
                    ERR: u1,
                    reserved4: u2 = 0,
                    /// MC Interrupt Disable 0
                    MC0: u1,
                    /// MC Interrupt Disable 1
                    MC1: u1,
                    padding: u2 = 0,
                }),
                /// Interrupt Enable Set
                /// offset: 0x09
                INTENSET: mmio.Mmio(packed struct(u8) {
                    /// OVF Interrupt Enable
                    OVF: u1,
                    /// ERR Interrupt Enable
                    ERR: u1,
                    reserved4: u2 = 0,
                    /// MC Interrupt Enable 0
                    MC0: u1,
                    /// MC Interrupt Enable 1
                    MC1: u1,
                    padding: u2 = 0,
                }),
                /// Interrupt Flag Status and Clear
                /// offset: 0x0a
                INTFLAG: mmio.Mmio(packed struct(u8) {
                    /// OVF Interrupt Flag
                    OVF: u1,
                    /// ERR Interrupt Flag
                    ERR: u1,
                    reserved4: u2 = 0,
                    /// MC Interrupt Flag 0
                    MC0: u1,
                    /// MC Interrupt Flag 1
                    MC1: u1,
                    padding: u2 = 0,
                }),
                /// Status
                /// offset: 0x0b
                STATUS: mmio.Mmio(packed struct(u8) {
                    /// Stop Status Flag
                    STOP: u1,
                    /// Slave Status Flag
                    SLAVE: u1,
                    reserved3: u1 = 0,
                    /// Synchronization Busy Status
                    PERBUFV: u1,
                    /// Compare channel buffer 0 valid
                    CCBUFV0: u1,
                    /// Compare channel buffer 1 valid
                    CCBUFV1: u1,
                    padding: u2 = 0,
                }),
                /// Waveform Generation Control
                /// offset: 0x0c
                WAVE: mmio.Mmio(packed struct(u8) {
                    /// Waveform Generation Mode
                    WAVEGEN: TC_WAVE__WAVEGEN,
                    padding: u6 = 0,
                }),
                /// Control C
                /// offset: 0x0d
                DRVCTRL: mmio.Mmio(packed struct(u8) {
                    /// Output Waveform Invert Enable 0
                    INVEN0: u1,
                    /// Output Waveform Invert Enable 1
                    INVEN1: u1,
                    padding: u6 = 0,
                }),
                /// offset: 0x0e
                reserved15: [1]u8,
                /// Debug Control
                /// offset: 0x0f
                DBGCTRL: mmio.Mmio(packed struct(u8) {
                    /// Run During Debug
                    DBGRUN: u1,
                    padding: u7 = 0,
                }),
                /// Synchronization Status
                /// offset: 0x10
                SYNCBUSY: mmio.Mmio(packed struct(u32) {
                    /// swrst
                    SWRST: u1,
                    /// enable
                    ENABLE: u1,
                    /// CTRLB
                    CTRLB: u1,
                    /// STATUS
                    STATUS: u1,
                    /// Counter
                    COUNT: u1,
                    /// Period
                    PER: u1,
                    /// Compare Channel 0
                    CC0: u1,
                    /// Compare Channel 1
                    CC1: u1,
                    padding: u24 = 0,
                }),
                /// COUNT32 Count
                /// offset: 0x14
                COUNT: mmio.Mmio(packed struct(u32) {
                    /// Counter Value
                    COUNT: u32,
                }),
                /// offset: 0x18
                reserved28: [4]u8,
                /// COUNT32 Compare and Capture
                /// offset: 0x1c
                CC: [2]mmio.Mmio(packed struct(u32) {
                    /// Counter/Compare Value
                    CC: u32,
                }),
                /// offset: 0x24
                reserved48: [12]u8,
                /// COUNT32 Compare and Capture Buffer
                /// offset: 0x30
                CCBUF: [2]mmio.Mmio(packed struct(u32) {
                    /// Counter/Compare Buffer Value
                    CCBUF: u32,
                }),
            },
        };

        pub const TCC = extern struct {
            pub const TCC_CTRLA__PRESCALER = enum(u3) {
                /// No division
                DIV1 = 0x0,
                /// Divide by 2
                DIV2 = 0x1,
                /// Divide by 4
                DIV4 = 0x2,
                /// Divide by 8
                DIV8 = 0x3,
                /// Divide by 16
                DIV16 = 0x4,
                /// Divide by 64
                DIV64 = 0x5,
                /// Divide by 256
                DIV256 = 0x6,
                /// Divide by 1024
                DIV1024 = 0x7,
            };

            pub const TCC_CTRLA__PRESCSYNC = enum(u2) {
                /// Reload or reset counter on next GCLK
                GCLK = 0x0,
                /// Reload or reset counter on next prescaler clock
                PRESC = 0x1,
                /// Reload or reset counter on next GCLK and reset prescaler counter
                RESYNC = 0x2,
                _,
            };

            pub const TCC_CTRLA__RESOLUTION = enum(u2) {
                /// Dithering is disabled
                NONE = 0x0,
                /// Dithering is done every 16 PWM frames
                DITH4 = 0x1,
                /// Dithering is done every 32 PWM frames
                DITH5 = 0x2,
                /// Dithering is done every 64 PWM frames
                DITH6 = 0x3,
            };

            pub const TCC_CTRLBCLR__CMD = enum(u3) {
                /// No action
                NONE = 0x0,
                /// Clear start, restart or retrigger
                RETRIGGER = 0x1,
                /// Force stop
                STOP = 0x2,
                /// Force update or double buffered registers
                UPDATE = 0x3,
                /// Force COUNT read synchronization
                READSYNC = 0x4,
                /// One-shot DMA trigger
                DMAOS = 0x5,
                _,
            };

            pub const TCC_CTRLBCLR__IDXCMD = enum(u2) {
                /// Command disabled: Index toggles between cycles A and B
                DISABLE = 0x0,
                /// Set index: cycle B will be forced in the next cycle
                SET = 0x1,
                /// Clear index: cycle A will be forced in the next cycle
                CLEAR = 0x2,
                /// Hold index: the next cycle will be the same as the current cycle
                HOLD = 0x3,
            };

            pub const TCC_CTRLBSET__CMD = enum(u3) {
                /// No action
                NONE = 0x0,
                /// Clear start, restart or retrigger
                RETRIGGER = 0x1,
                /// Force stop
                STOP = 0x2,
                /// Force update or double buffered registers
                UPDATE = 0x3,
                /// Force COUNT read synchronization
                READSYNC = 0x4,
                /// One-shot DMA trigger
                DMAOS = 0x5,
                _,
            };

            pub const TCC_CTRLBSET__IDXCMD = enum(u2) {
                /// Command disabled: Index toggles between cycles A and B
                DISABLE = 0x0,
                /// Set index: cycle B will be forced in the next cycle
                SET = 0x1,
                /// Clear index: cycle A will be forced in the next cycle
                CLEAR = 0x2,
                /// Hold index: the next cycle will be the same as the current cycle
                HOLD = 0x3,
            };

            pub const TCC_EVCTRL__CNTSEL = enum(u2) {
                /// An interrupt/event is generated when a new counter cycle starts
                START = 0x0,
                /// An interrupt/event is generated when a counter cycle ends
                END = 0x1,
                /// An interrupt/event is generated when a counter cycle ends, except for the first and last cycles
                BETWEEN = 0x2,
                /// An interrupt/event is generated when a new counter cycle starts or a counter cycle ends
                BOUNDARY = 0x3,
            };

            pub const TCC_EVCTRL__EVACT0 = enum(u3) {
                /// Event action disabled
                OFF = 0x0,
                /// Start, restart or re-trigger counter on event
                RETRIGGER = 0x1,
                /// Count on event
                COUNTEV = 0x2,
                /// Start counter on event
                START = 0x3,
                /// Increment counter on event
                INC = 0x4,
                /// Count on active state of asynchronous event
                COUNT = 0x5,
                /// Stamp capture
                STAMP = 0x6,
                /// Non-recoverable fault
                FAULT = 0x7,
            };

            pub const TCC_EVCTRL__EVACT1 = enum(u3) {
                /// Event action disabled
                OFF = 0x0,
                /// Re-trigger counter on event
                RETRIGGER = 0x1,
                /// Direction control
                DIR = 0x2,
                /// Stop counter on event
                STOP = 0x3,
                /// Decrement counter on event
                DEC = 0x4,
                /// Period capture value in CC0 register, pulse width capture value in CC1 register
                PPW = 0x5,
                /// Period capture value in CC1 register, pulse width capture value in CC0 register
                PWP = 0x6,
                /// Non-recoverable fault
                FAULT = 0x7,
            };

            pub const TCC_FCTRLA__BLANK = enum(u2) {
                /// Blanking applied from start of the ramp
                START = 0x0,
                /// Blanking applied from rising edge of the output waveform
                RISE = 0x1,
                /// Blanking applied from falling edge of the output waveform
                FALL = 0x2,
                /// Blanking applied from each toggle of the output waveform
                BOTH = 0x3,
            };

            pub const TCC_FCTRLA__CAPTURE = enum(u3) {
                /// No capture
                DISABLE = 0x0,
                /// Capture on fault
                CAPT = 0x1,
                /// Minimum capture
                CAPTMIN = 0x2,
                /// Maximum capture
                CAPTMAX = 0x3,
                /// Minimum local detection
                LOCMIN = 0x4,
                /// Maximum local detection
                LOCMAX = 0x5,
                /// Minimum and maximum local detection
                DERIV0 = 0x6,
                /// Capture with ramp index as MSB value
                CAPTMARK = 0x7,
            };

            pub const TCC_FCTRLA__CHSEL = enum(u2) {
                /// Capture value stored in channel 0
                CC0 = 0x0,
                /// Capture value stored in channel 1
                CC1 = 0x1,
                /// Capture value stored in channel 2
                CC2 = 0x2,
                /// Capture value stored in channel 3
                CC3 = 0x3,
            };

            pub const TCC_FCTRLA__HALT = enum(u2) {
                /// Halt action disabled
                DISABLE = 0x0,
                /// Hardware halt action
                HW = 0x1,
                /// Software halt action
                SW = 0x2,
                /// Non-recoverable fault
                NR = 0x3,
            };

            pub const TCC_FCTRLA__SRC = enum(u2) {
                /// Fault input disabled
                DISABLE = 0x0,
                /// MCEx (x=0,1) event input
                ENABLE = 0x1,
                /// Inverted MCEx (x=0,1) event input
                INVERT = 0x2,
                /// Alternate fault (A or B) state at the end of the previous period
                ALTFAULT = 0x3,
            };

            pub const TCC_FCTRLB__BLANK = enum(u2) {
                /// Blanking applied from start of the ramp
                START = 0x0,
                /// Blanking applied from rising edge of the output waveform
                RISE = 0x1,
                /// Blanking applied from falling edge of the output waveform
                FALL = 0x2,
                /// Blanking applied from each toggle of the output waveform
                BOTH = 0x3,
            };

            pub const TCC_FCTRLB__CAPTURE = enum(u3) {
                /// No capture
                DISABLE = 0x0,
                /// Capture on fault
                CAPT = 0x1,
                /// Minimum capture
                CAPTMIN = 0x2,
                /// Maximum capture
                CAPTMAX = 0x3,
                /// Minimum local detection
                LOCMIN = 0x4,
                /// Maximum local detection
                LOCMAX = 0x5,
                /// Minimum and maximum local detection
                DERIV0 = 0x6,
                /// Capture with ramp index as MSB value
                CAPTMARK = 0x7,
            };

            pub const TCC_FCTRLB__CHSEL = enum(u2) {
                /// Capture value stored in channel 0
                CC0 = 0x0,
                /// Capture value stored in channel 1
                CC1 = 0x1,
                /// Capture value stored in channel 2
                CC2 = 0x2,
                /// Capture value stored in channel 3
                CC3 = 0x3,
            };

            pub const TCC_FCTRLB__HALT = enum(u2) {
                /// Halt action disabled
                DISABLE = 0x0,
                /// Hardware halt action
                HW = 0x1,
                /// Software halt action
                SW = 0x2,
                /// Non-recoverable fault
                NR = 0x3,
            };

            pub const TCC_FCTRLB__SRC = enum(u2) {
                /// Fault input disabled
                DISABLE = 0x0,
                /// MCEx (x=0,1) event input
                ENABLE = 0x1,
                /// Inverted MCEx (x=0,1) event input
                INVERT = 0x2,
                /// Alternate fault (A or B) state at the end of the previous period
                ALTFAULT = 0x3,
            };

            pub const TCC_WAVE__RAMP = enum(u2) {
                /// RAMP1 operation
                RAMP1 = 0x0,
                /// Alternative RAMP2 operation
                RAMP2A = 0x1,
                /// RAMP2 operation
                RAMP2 = 0x2,
                /// Critical RAMP2 operation
                RAMP2C = 0x3,
            };

            pub const TCC_WAVE__WAVEGEN = enum(u3) {
                /// Normal frequency
                NFRQ = 0x0,
                /// Match frequency
                MFRQ = 0x1,
                /// Normal PWM
                NPWM = 0x2,
                /// Dual-slope critical
                DSCRITICAL = 0x4,
                /// Dual-slope with interrupt/event condition when COUNT reaches ZERO
                DSBOTTOM = 0x5,
                /// Dual-slope with interrupt/event condition when COUNT reaches ZERO or TOP
                DSBOTH = 0x6,
                /// Dual-slope with interrupt/event condition when COUNT reaches TOP
                DSTOP = 0x7,
                _,
            };

            /// Control A
            /// offset: 0x00
            CTRLA: mmio.Mmio(packed struct(u32) {
                /// Software Reset
                SWRST: u1,
                /// Enable
                ENABLE: u1,
                reserved5: u3 = 0,
                /// Enhanced Resolution
                RESOLUTION: TCC_CTRLA__RESOLUTION,
                reserved8: u1 = 0,
                /// Prescaler
                PRESCALER: TCC_CTRLA__PRESCALER,
                /// Run in Standby
                RUNSTDBY: u1,
                /// Prescaler and Counter Synchronization Selection
                PRESCSYNC: TCC_CTRLA__PRESCSYNC,
                /// Auto Lock
                ALOCK: u1,
                /// Master Synchronization (only for TCC Slave Instance)
                MSYNC: u1,
                reserved23: u7 = 0,
                /// DMA One-shot Trigger Mode
                DMAOS: u1,
                /// Capture Channel 0 Enable
                CPTEN0: u1,
                /// Capture Channel 1 Enable
                CPTEN1: u1,
                /// Capture Channel 2 Enable
                CPTEN2: u1,
                /// Capture Channel 3 Enable
                CPTEN3: u1,
                /// Capture Channel 4 Enable
                CPTEN4: u1,
                /// Capture Channel 5 Enable
                CPTEN5: u1,
                padding: u2 = 0,
            }),
            /// Control B Clear
            /// offset: 0x04
            CTRLBCLR: mmio.Mmio(packed struct(u8) {
                /// Counter Direction
                DIR: u1,
                /// Lock Update
                LUPD: u1,
                /// One-Shot
                ONESHOT: u1,
                /// Ramp Index Command
                IDXCMD: TCC_CTRLBCLR__IDXCMD,
                /// TCC Command
                CMD: TCC_CTRLBCLR__CMD,
            }),
            /// Control B Set
            /// offset: 0x05
            CTRLBSET: mmio.Mmio(packed struct(u8) {
                /// Counter Direction
                DIR: u1,
                /// Lock Update
                LUPD: u1,
                /// One-Shot
                ONESHOT: u1,
                /// Ramp Index Command
                IDXCMD: TCC_CTRLBSET__IDXCMD,
                /// TCC Command
                CMD: TCC_CTRLBSET__CMD,
            }),
            /// offset: 0x06
            reserved8: [2]u8,
            /// Synchronization Busy
            /// offset: 0x08
            SYNCBUSY: mmio.Mmio(packed struct(u32) {
                /// Swrst Busy
                SWRST: u1,
                /// Enable Busy
                ENABLE: u1,
                /// Ctrlb Busy
                CTRLB: u1,
                /// Status Busy
                STATUS: u1,
                /// Count Busy
                COUNT: u1,
                /// Pattern Busy
                PATT: u1,
                /// Wave Busy
                WAVE: u1,
                /// Period Busy
                PER: u1,
                /// Compare Channel 0 Busy
                CC0: u1,
                /// Compare Channel 1 Busy
                CC1: u1,
                /// Compare Channel 2 Busy
                CC2: u1,
                /// Compare Channel 3 Busy
                CC3: u1,
                /// Compare Channel 4 Busy
                CC4: u1,
                /// Compare Channel 5 Busy
                CC5: u1,
                padding: u18 = 0,
            }),
            /// Recoverable Fault A Configuration
            /// offset: 0x0c
            FCTRLA: mmio.Mmio(packed struct(u32) {
                /// Fault A Source
                SRC: TCC_FCTRLA__SRC,
                reserved3: u1 = 0,
                /// Fault A Keeper
                KEEP: u1,
                /// Fault A Qualification
                QUAL: u1,
                /// Fault A Blanking Mode
                BLANK: TCC_FCTRLA__BLANK,
                /// Fault A Restart
                RESTART: u1,
                /// Fault A Halt Mode
                HALT: TCC_FCTRLA__HALT,
                /// Fault A Capture Channel
                CHSEL: TCC_FCTRLA__CHSEL,
                /// Fault A Capture Action
                CAPTURE: TCC_FCTRLA__CAPTURE,
                /// Fault A Blanking Prescaler
                BLANKPRESC: u1,
                /// Fault A Blanking Time
                BLANKVAL: u8,
                /// Fault A Filter Value
                FILTERVAL: u4,
                padding: u4 = 0,
            }),
            /// Recoverable Fault B Configuration
            /// offset: 0x10
            FCTRLB: mmio.Mmio(packed struct(u32) {
                /// Fault B Source
                SRC: TCC_FCTRLB__SRC,
                reserved3: u1 = 0,
                /// Fault B Keeper
                KEEP: u1,
                /// Fault B Qualification
                QUAL: u1,
                /// Fault B Blanking Mode
                BLANK: TCC_FCTRLB__BLANK,
                /// Fault B Restart
                RESTART: u1,
                /// Fault B Halt Mode
                HALT: TCC_FCTRLB__HALT,
                /// Fault B Capture Channel
                CHSEL: TCC_FCTRLB__CHSEL,
                /// Fault B Capture Action
                CAPTURE: TCC_FCTRLB__CAPTURE,
                /// Fault B Blanking Prescaler
                BLANKPRESC: u1,
                /// Fault B Blanking Time
                BLANKVAL: u8,
                /// Fault B Filter Value
                FILTERVAL: u4,
                padding: u4 = 0,
            }),
            /// Waveform Extension Configuration
            /// offset: 0x14
            WEXCTRL: mmio.Mmio(packed struct(u32) {
                /// Output Matrix
                OTMX: u2,
                reserved8: u6 = 0,
                /// Dead-time Insertion Generator 0 Enable
                DTIEN0: u1,
                /// Dead-time Insertion Generator 1 Enable
                DTIEN1: u1,
                /// Dead-time Insertion Generator 2 Enable
                DTIEN2: u1,
                /// Dead-time Insertion Generator 3 Enable
                DTIEN3: u1,
                reserved16: u4 = 0,
                /// Dead-time Low Side Outputs Value
                DTLS: u8,
                /// Dead-time High Side Outputs Value
                DTHS: u8,
            }),
            /// Driver Control
            /// offset: 0x18
            DRVCTRL: mmio.Mmio(packed struct(u32) {
                /// Non-Recoverable State 0 Output Enable
                NRE0: u1,
                /// Non-Recoverable State 1 Output Enable
                NRE1: u1,
                /// Non-Recoverable State 2 Output Enable
                NRE2: u1,
                /// Non-Recoverable State 3 Output Enable
                NRE3: u1,
                /// Non-Recoverable State 4 Output Enable
                NRE4: u1,
                /// Non-Recoverable State 5 Output Enable
                NRE5: u1,
                /// Non-Recoverable State 6 Output Enable
                NRE6: u1,
                /// Non-Recoverable State 7 Output Enable
                NRE7: u1,
                /// Non-Recoverable State 0 Output Value
                NRV0: u1,
                /// Non-Recoverable State 1 Output Value
                NRV1: u1,
                /// Non-Recoverable State 2 Output Value
                NRV2: u1,
                /// Non-Recoverable State 3 Output Value
                NRV3: u1,
                /// Non-Recoverable State 4 Output Value
                NRV4: u1,
                /// Non-Recoverable State 5 Output Value
                NRV5: u1,
                /// Non-Recoverable State 6 Output Value
                NRV6: u1,
                /// Non-Recoverable State 7 Output Value
                NRV7: u1,
                /// Output Waveform 0 Inversion
                INVEN0: u1,
                /// Output Waveform 1 Inversion
                INVEN1: u1,
                /// Output Waveform 2 Inversion
                INVEN2: u1,
                /// Output Waveform 3 Inversion
                INVEN3: u1,
                /// Output Waveform 4 Inversion
                INVEN4: u1,
                /// Output Waveform 5 Inversion
                INVEN5: u1,
                /// Output Waveform 6 Inversion
                INVEN6: u1,
                /// Output Waveform 7 Inversion
                INVEN7: u1,
                /// Non-Recoverable Fault Input 0 Filter Value
                FILTERVAL0: u4,
                /// Non-Recoverable Fault Input 1 Filter Value
                FILTERVAL1: u4,
            }),
            /// offset: 0x1c
            reserved30: [2]u8,
            /// Debug Control
            /// offset: 0x1e
            DBGCTRL: mmio.Mmio(packed struct(u8) {
                /// Debug Running Mode
                DBGRUN: u1,
                reserved2: u1 = 0,
                /// Fault Detection on Debug Break Detection
                FDDBD: u1,
                padding: u5 = 0,
            }),
            /// offset: 0x1f
            reserved32: [1]u8,
            /// Event Control
            /// offset: 0x20
            EVCTRL: mmio.Mmio(packed struct(u32) {
                /// Timer/counter Input Event0 Action
                EVACT0: TCC_EVCTRL__EVACT0,
                /// Timer/counter Input Event1 Action
                EVACT1: TCC_EVCTRL__EVACT1,
                /// Timer/counter Output Event Mode
                CNTSEL: TCC_EVCTRL__CNTSEL,
                /// Overflow/Underflow Output Event Enable
                OVFEO: u1,
                /// Retrigger Output Event Enable
                TRGEO: u1,
                /// Timer/counter Output Event Enable
                CNTEO: u1,
                reserved12: u1 = 0,
                /// Inverted Event 0 Input Enable
                TCINV0: u1,
                /// Inverted Event 1 Input Enable
                TCINV1: u1,
                /// Timer/counter Event 0 Input Enable
                TCEI0: u1,
                /// Timer/counter Event 1 Input Enable
                TCEI1: u1,
                /// Match or Capture Channel 0 Event Input Enable
                MCEI0: u1,
                /// Match or Capture Channel 1 Event Input Enable
                MCEI1: u1,
                /// Match or Capture Channel 2 Event Input Enable
                MCEI2: u1,
                /// Match or Capture Channel 3 Event Input Enable
                MCEI3: u1,
                /// Match or Capture Channel 4 Event Input Enable
                MCEI4: u1,
                /// Match or Capture Channel 5 Event Input Enable
                MCEI5: u1,
                reserved24: u2 = 0,
                /// Match or Capture Channel 0 Event Output Enable
                MCEO0: u1,
                /// Match or Capture Channel 1 Event Output Enable
                MCEO1: u1,
                /// Match or Capture Channel 2 Event Output Enable
                MCEO2: u1,
                /// Match or Capture Channel 3 Event Output Enable
                MCEO3: u1,
                /// Match or Capture Channel 4 Event Output Enable
                MCEO4: u1,
                /// Match or Capture Channel 5 Event Output Enable
                MCEO5: u1,
                padding: u2 = 0,
            }),
            /// Interrupt Enable Clear
            /// offset: 0x24
            INTENCLR: mmio.Mmio(packed struct(u32) {
                /// Overflow Interrupt Enable
                OVF: u1,
                /// Retrigger Interrupt Enable
                TRG: u1,
                /// Counter Interrupt Enable
                CNT: u1,
                /// Error Interrupt Enable
                ERR: u1,
                reserved10: u6 = 0,
                /// Non-Recoverable Update Fault Interrupt Enable
                UFS: u1,
                /// Non-Recoverable Debug Fault Interrupt Enable
                DFS: u1,
                /// Recoverable Fault A Interrupt Enable
                FAULTA: u1,
                /// Recoverable Fault B Interrupt Enable
                FAULTB: u1,
                /// Non-Recoverable Fault 0 Interrupt Enable
                FAULT0: u1,
                /// Non-Recoverable Fault 1 Interrupt Enable
                FAULT1: u1,
                /// Match or Capture Channel 0 Interrupt Enable
                MC0: u1,
                /// Match or Capture Channel 1 Interrupt Enable
                MC1: u1,
                /// Match or Capture Channel 2 Interrupt Enable
                MC2: u1,
                /// Match or Capture Channel 3 Interrupt Enable
                MC3: u1,
                /// Match or Capture Channel 4 Interrupt Enable
                MC4: u1,
                /// Match or Capture Channel 5 Interrupt Enable
                MC5: u1,
                padding: u10 = 0,
            }),
            /// Interrupt Enable Set
            /// offset: 0x28
            INTENSET: mmio.Mmio(packed struct(u32) {
                /// Overflow Interrupt Enable
                OVF: u1,
                /// Retrigger Interrupt Enable
                TRG: u1,
                /// Counter Interrupt Enable
                CNT: u1,
                /// Error Interrupt Enable
                ERR: u1,
                reserved10: u6 = 0,
                /// Non-Recoverable Update Fault Interrupt Enable
                UFS: u1,
                /// Non-Recoverable Debug Fault Interrupt Enable
                DFS: u1,
                /// Recoverable Fault A Interrupt Enable
                FAULTA: u1,
                /// Recoverable Fault B Interrupt Enable
                FAULTB: u1,
                /// Non-Recoverable Fault 0 Interrupt Enable
                FAULT0: u1,
                /// Non-Recoverable Fault 1 Interrupt Enable
                FAULT1: u1,
                /// Match or Capture Channel 0 Interrupt Enable
                MC0: u1,
                /// Match or Capture Channel 1 Interrupt Enable
                MC1: u1,
                /// Match or Capture Channel 2 Interrupt Enable
                MC2: u1,
                /// Match or Capture Channel 3 Interrupt Enable
                MC3: u1,
                /// Match or Capture Channel 4 Interrupt Enable
                MC4: u1,
                /// Match or Capture Channel 5 Interrupt Enable
                MC5: u1,
                padding: u10 = 0,
            }),
            /// Interrupt Flag Status and Clear
            /// offset: 0x2c
            INTFLAG: mmio.Mmio(packed struct(u32) {
                /// Overflow
                OVF: u1,
                /// Retrigger
                TRG: u1,
                /// Counter
                CNT: u1,
                /// Error
                ERR: u1,
                reserved10: u6 = 0,
                /// Non-Recoverable Update Fault
                UFS: u1,
                /// Non-Recoverable Debug Fault
                DFS: u1,
                /// Recoverable Fault A
                FAULTA: u1,
                /// Recoverable Fault B
                FAULTB: u1,
                /// Non-Recoverable Fault 0
                FAULT0: u1,
                /// Non-Recoverable Fault 1
                FAULT1: u1,
                /// Match or Capture 0
                MC0: u1,
                /// Match or Capture 1
                MC1: u1,
                /// Match or Capture 2
                MC2: u1,
                /// Match or Capture 3
                MC3: u1,
                /// Match or Capture 4
                MC4: u1,
                /// Match or Capture 5
                MC5: u1,
                padding: u10 = 0,
            }),
            /// Status
            /// offset: 0x30
            STATUS: mmio.Mmio(packed struct(u32) {
                /// Stop
                STOP: u1,
                /// Ramp
                IDX: u1,
                /// Non-recoverable Update Fault State
                UFS: u1,
                /// Non-Recoverable Debug Fault State
                DFS: u1,
                /// Slave
                SLAVE: u1,
                /// Pattern Buffer Valid
                PATTBUFV: u1,
                reserved7: u1 = 0,
                /// Period Buffer Valid
                PERBUFV: u1,
                /// Recoverable Fault A Input
                FAULTAIN: u1,
                /// Recoverable Fault B Input
                FAULTBIN: u1,
                /// Non-Recoverable Fault0 Input
                FAULT0IN: u1,
                /// Non-Recoverable Fault1 Input
                FAULT1IN: u1,
                /// Recoverable Fault A State
                FAULTA: u1,
                /// Recoverable Fault B State
                FAULTB: u1,
                /// Non-Recoverable Fault 0 State
                FAULT0: u1,
                /// Non-Recoverable Fault 1 State
                FAULT1: u1,
                /// Compare Channel 0 Buffer Valid
                CCBUFV0: u1,
                /// Compare Channel 1 Buffer Valid
                CCBUFV1: u1,
                /// Compare Channel 2 Buffer Valid
                CCBUFV2: u1,
                /// Compare Channel 3 Buffer Valid
                CCBUFV3: u1,
                /// Compare Channel 4 Buffer Valid
                CCBUFV4: u1,
                /// Compare Channel 5 Buffer Valid
                CCBUFV5: u1,
                reserved24: u2 = 0,
                /// Compare Channel 0 Value
                CMP0: u1,
                /// Compare Channel 1 Value
                CMP1: u1,
                /// Compare Channel 2 Value
                CMP2: u1,
                /// Compare Channel 3 Value
                CMP3: u1,
                /// Compare Channel 4 Value
                CMP4: u1,
                /// Compare Channel 5 Value
                CMP5: u1,
                padding: u2 = 0,
            }),
            /// Count
            /// offset: 0x34
            COUNT: mmio.Mmio(packed struct(u32) {
                /// Counter Value
                COUNT: u24,
                padding: u8 = 0,
            }),
            /// Pattern
            /// offset: 0x38
            PATT: mmio.Mmio(packed struct(u16) {
                /// Pattern Generator 0 Output Enable
                PGE0: u1,
                /// Pattern Generator 1 Output Enable
                PGE1: u1,
                /// Pattern Generator 2 Output Enable
                PGE2: u1,
                /// Pattern Generator 3 Output Enable
                PGE3: u1,
                /// Pattern Generator 4 Output Enable
                PGE4: u1,
                /// Pattern Generator 5 Output Enable
                PGE5: u1,
                /// Pattern Generator 6 Output Enable
                PGE6: u1,
                /// Pattern Generator 7 Output Enable
                PGE7: u1,
                /// Pattern Generator 0 Output Value
                PGV0: u1,
                /// Pattern Generator 1 Output Value
                PGV1: u1,
                /// Pattern Generator 2 Output Value
                PGV2: u1,
                /// Pattern Generator 3 Output Value
                PGV3: u1,
                /// Pattern Generator 4 Output Value
                PGV4: u1,
                /// Pattern Generator 5 Output Value
                PGV5: u1,
                /// Pattern Generator 6 Output Value
                PGV6: u1,
                /// Pattern Generator 7 Output Value
                PGV7: u1,
            }),
            /// offset: 0x3a
            reserved60: [2]u8,
            /// Waveform Control
            /// offset: 0x3c
            WAVE: mmio.Mmio(packed struct(u32) {
                /// Waveform Generation
                WAVEGEN: TCC_WAVE__WAVEGEN,
                reserved4: u1 = 0,
                /// Ramp Mode
                RAMP: TCC_WAVE__RAMP,
                reserved7: u1 = 0,
                /// Circular period Enable
                CIPEREN: u1,
                /// Circular Channel 0 Enable
                CICCEN0: u1,
                /// Circular Channel 1 Enable
                CICCEN1: u1,
                /// Circular Channel 2 Enable
                CICCEN2: u1,
                /// Circular Channel 3 Enable
                CICCEN3: u1,
                reserved16: u4 = 0,
                /// Channel 0 Polarity
                POL0: u1,
                /// Channel 1 Polarity
                POL1: u1,
                /// Channel 2 Polarity
                POL2: u1,
                /// Channel 3 Polarity
                POL3: u1,
                /// Channel 4 Polarity
                POL4: u1,
                /// Channel 5 Polarity
                POL5: u1,
                reserved24: u2 = 0,
                /// Swap DTI Output Pair 0
                SWAP0: u1,
                /// Swap DTI Output Pair 1
                SWAP1: u1,
                /// Swap DTI Output Pair 2
                SWAP2: u1,
                /// Swap DTI Output Pair 3
                SWAP3: u1,
                padding: u4 = 0,
            }),
            /// Period
            /// offset: 0x40
            PER: mmio.Mmio(packed struct(u32) {
                /// Dithering Cycle Number
                DITHER: u4,
                /// Period Value
                PER: u20,
                padding: u8 = 0,
            }),
            /// Compare and Capture
            /// offset: 0x44
            CC: [6]mmio.Mmio(packed struct(u32) {
                /// Dithering Cycle Number
                DITHER: u4,
                /// Channel Compare/Capture Value
                CC: u20,
                padding: u8 = 0,
            }),
            /// offset: 0x5c
            reserved100: [8]u8,
            /// Pattern Buffer
            /// offset: 0x64
            PATTBUF: mmio.Mmio(packed struct(u16) {
                /// Pattern Generator 0 Output Enable Buffer
                PGEB0: u1,
                /// Pattern Generator 1 Output Enable Buffer
                PGEB1: u1,
                /// Pattern Generator 2 Output Enable Buffer
                PGEB2: u1,
                /// Pattern Generator 3 Output Enable Buffer
                PGEB3: u1,
                /// Pattern Generator 4 Output Enable Buffer
                PGEB4: u1,
                /// Pattern Generator 5 Output Enable Buffer
                PGEB5: u1,
                /// Pattern Generator 6 Output Enable Buffer
                PGEB6: u1,
                /// Pattern Generator 7 Output Enable Buffer
                PGEB7: u1,
                /// Pattern Generator 0 Output Enable
                PGVB0: u1,
                /// Pattern Generator 1 Output Enable
                PGVB1: u1,
                /// Pattern Generator 2 Output Enable
                PGVB2: u1,
                /// Pattern Generator 3 Output Enable
                PGVB3: u1,
                /// Pattern Generator 4 Output Enable
                PGVB4: u1,
                /// Pattern Generator 5 Output Enable
                PGVB5: u1,
                /// Pattern Generator 6 Output Enable
                PGVB6: u1,
                /// Pattern Generator 7 Output Enable
                PGVB7: u1,
            }),
            /// offset: 0x66
            reserved108: [6]u8,
            /// Period Buffer
            /// offset: 0x6c
            PERBUF: mmio.Mmio(packed struct(u32) {
                /// Dithering Buffer Cycle Number
                DITHERBUF: u4,
                /// Period Buffer Value
                PERBUF: u20,
                padding: u8 = 0,
            }),
            /// Compare and Capture Buffer
            /// offset: 0x70
            CCBUF: [6]mmio.Mmio(packed struct(u32) {
                /// Channel Compare/Capture Buffer Value
                CCBUF: u4,
                /// Dithering Buffer Cycle Number
                DITHERBUF: u20,
                padding: u8 = 0,
            }),
        };

        pub const TPIU = extern struct {
            /// Supported Parallel Port Size Register
            /// offset: 0x00
            SSPSR: u32,
            /// Current Parallel Port Size Register
            /// offset: 0x04
            CSPSR: u32,
            /// offset: 0x08
            reserved16: [8]u8,
            /// Asynchronous Clock Prescaler Register
            /// offset: 0x10
            ACPR: mmio.Mmio(packed struct(u32) {
                PRESCALER: u13,
                padding: u19 = 0,
            }),
            /// offset: 0x14
            reserved240: [220]u8,
            /// Selected Pin Protocol Register
            /// offset: 0xf0
            SPPR: mmio.Mmio(packed struct(u32) {
                TXMODE: u2,
                padding: u30 = 0,
            }),
            /// offset: 0xf4
            reserved768: [524]u8,
            /// Formatter and Flush Status Register
            /// offset: 0x300
            FFSR: mmio.Mmio(packed struct(u32) {
                FlInProg: u1,
                FtStopped: u1,
                TCPresent: u1,
                FtNonStop: u1,
                padding: u28 = 0,
            }),
            /// Formatter and Flush Control Register
            /// offset: 0x304
            FFCR: mmio.Mmio(packed struct(u32) {
                reserved1: u1 = 0,
                EnFCont: u1,
                reserved8: u6 = 0,
                TrigIn: u1,
                padding: u23 = 0,
            }),
            /// Formatter Synchronization Counter Register
            /// offset: 0x308
            FSCR: u32,
            /// offset: 0x30c
            reserved3816: [3036]u8,
            /// TRIGGER
            /// offset: 0xee8
            TRIGGER: mmio.Mmio(packed struct(u32) {
                TRIGGER: u1,
                padding: u31 = 0,
            }),
            /// Integration ETM Data
            /// offset: 0xeec
            FIFO0: mmio.Mmio(packed struct(u32) {
                ETM0: u8,
                ETM1: u8,
                ETM2: u8,
                ETM_bytecount: u2,
                ETM_ATVALID: u1,
                ITM_bytecount: u2,
                ITM_ATVALID: u1,
                padding: u2 = 0,
            }),
            /// ITATBCTR2
            /// offset: 0xef0
            ITATBCTR2: mmio.Mmio(packed struct(u32) {
                ATREADY: u1,
                padding: u31 = 0,
            }),
            /// offset: 0xef4
            reserved3832: [4]u8,
            /// ITATBCTR0
            /// offset: 0xef8
            ITATBCTR0: mmio.Mmio(packed struct(u32) {
                ATREADY: u1,
                padding: u31 = 0,
            }),
            /// Integration ITM Data
            /// offset: 0xefc
            FIFO1: mmio.Mmio(packed struct(u32) {
                ITM0: u8,
                ITM1: u8,
                ITM2: u8,
                ETM_bytecount: u2,
                ETM_ATVALID: u1,
                ITM_bytecount: u2,
                ITM_ATVALID: u1,
                padding: u2 = 0,
            }),
            /// Integration Mode Control
            /// offset: 0xf00
            ITCTRL: mmio.Mmio(packed struct(u32) {
                Mode: u1,
                padding: u31 = 0,
            }),
            /// offset: 0xf04
            reserved4000: [156]u8,
            /// Claim tag set
            /// offset: 0xfa0
            CLAIMSET: u32,
            /// Claim tag clear
            /// offset: 0xfa4
            CLAIMCLR: u32,
            /// offset: 0xfa8
            reserved4040: [32]u8,
            /// TPIU_DEVID
            /// offset: 0xfc8
            DEVID: mmio.Mmio(packed struct(u32) {
                NrTraceInput: u1,
                reserved5: u4 = 0,
                AsynClkIn: u1,
                MinBufSz: u3,
                PTINVALID: u1,
                MANCVALID: u1,
                NRZVALID: u1,
                padding: u20 = 0,
            }),
            /// TPIU_DEVTYPE
            /// offset: 0xfcc
            DEVTYPE: mmio.Mmio(packed struct(u32) {
                SubType: u4,
                MajorType: u4,
                padding: u24 = 0,
            }),
        };

        pub const TRNG = extern struct {
            /// Control A
            /// offset: 0x00
            CTRLA: mmio.Mmio(packed struct(u8) {
                reserved1: u1 = 0,
                /// Enable
                ENABLE: u1,
                reserved6: u4 = 0,
                /// Run in Standby
                RUNSTDBY: u1,
                padding: u1 = 0,
            }),
            /// offset: 0x01
            reserved4: [3]u8,
            /// Event Control
            /// offset: 0x04
            EVCTRL: mmio.Mmio(packed struct(u8) {
                /// Data Ready Event Output
                DATARDYEO: u1,
                padding: u7 = 0,
            }),
            /// offset: 0x05
            reserved8: [3]u8,
            /// Interrupt Enable Clear
            /// offset: 0x08
            INTENCLR: mmio.Mmio(packed struct(u8) {
                /// Data Ready Interrupt Enable
                DATARDY: u1,
                padding: u7 = 0,
            }),
            /// Interrupt Enable Set
            /// offset: 0x09
            INTENSET: mmio.Mmio(packed struct(u8) {
                /// Data Ready Interrupt Enable
                DATARDY: u1,
                padding: u7 = 0,
            }),
            /// Interrupt Flag Status and Clear
            /// offset: 0x0a
            INTFLAG: mmio.Mmio(packed struct(u8) {
                /// Data Ready Interrupt Flag
                DATARDY: u1,
                padding: u7 = 0,
            }),
            /// offset: 0x0b
            reserved32: [21]u8,
            /// Output Data
            /// offset: 0x20
            DATA: mmio.Mmio(packed struct(u32) {
                /// Output Data
                DATA: u32,
            }),
        };

        pub const USB = struct {
            pub const USB_CTRLA__MODE = enum(u1) {
                /// Device Mode
                DEVICE = 0x0,
                /// Host Mode
                HOST = 0x1,
            };

            pub const USB_DEVICE_CTRLB__LPMHDSK = enum(u2) {
                /// No handshake. LPM is not supported
                NO = 0x0,
                /// ACK
                ACK = 0x1,
                /// NYET
                NYET = 0x2,
                _,
            };

            pub const USB_DEVICE_CTRLB__SPDCONF = enum(u1) {
                /// FS : Full Speed
                FS = 0x0,
                /// LS : Low Speed
                LS = 0x1,
            };

            pub const USB_DEVICE_STATUS__LINESTATE = enum(u2) {
                /// SE0/RESET
                SE0RESET = 0x0,
                /// FS-J or LS-K State
                FSJLSK = 0x1,
                /// FS-K or LS-J State
                FSKLSJ = 0x2,
                _,
            };

            pub const USB_DEVICE_STATUS__SPEED = enum(u1) {
                /// Full-speed mode
                FS = 0x0,
                /// Low-speed mode
                LS = 0x1,
            };

            pub const USB_FSMSTATUS__FSMSTATE = enum(u7) {
                /// OFF (L3). It corresponds to the powered-off, disconnected, and disabled state
                OFF = 0x1,
                /// ON (L0). It corresponds to the Idle and Active states
                ON = 0x2,
                /// SUSPEND (L2)
                SUSPEND = 0x4,
                /// SLEEP (L1)
                SLEEP = 0x8,
                /// DNRESUME. Down Stream Resume.
                DNRESUME = 0x10,
                /// UPRESUME. Up Stream Resume.
                UPRESUME = 0x20,
                /// RESET. USB lines Reset.
                RESET = 0x40,
                _,
            };

            pub const USB_HOST_CTRLB__SPDCONF = enum(u1) {
                /// Low and Full Speed capable
                NORMAL = 0x0,
                _,
            };

            pub const DEVICE_DESC_BANK = extern union {
                pub const Mode = enum {
                    DEVICE,
                };

                pub fn get_mode(self: *volatile @This()) Mode {
                    {
                        const value = self.CTRLA.read().MODE;
                        switch (value) {
                            0,
                            => return .DEVICE,
                            else => {},
                        }
                    }

                    unreachable;
                }

                DEVICE: extern struct {
                    /// DEVICE_DESC_BANK Endpoint Bank, Adress of Data Buffer
                    /// offset: 0x00
                    ADDR: mmio.Mmio(packed struct(u32) {
                        /// Adress of data buffer
                        ADDR: u32,
                    }),
                    /// DEVICE_DESC_BANK Endpoint Bank, Packet Size
                    /// offset: 0x04
                    PCKSIZE: mmio.Mmio(packed struct(u32) {
                        /// Byte Count
                        BYTE_COUNT: u14,
                        /// Multi Packet In or Out size
                        MULTI_PACKET_SIZE: u14,
                        /// Enpoint size
                        SIZE: u3,
                        /// Automatic Zero Length Packet
                        AUTO_ZLP: u1,
                    }),
                    /// DEVICE_DESC_BANK Endpoint Bank, Extended
                    /// offset: 0x08
                    EXTREG: mmio.Mmio(packed struct(u16) {
                        /// SUBPID field send with extended token
                        SUBPID: u4,
                        /// Variable field send with extended token
                        VARIABLE: u11,
                        padding: u1 = 0,
                    }),
                    /// DEVICE_DESC_BANK Enpoint Bank, Status of Bank
                    /// offset: 0x0a
                    STATUS_BK: mmio.Mmio(packed struct(u8) {
                        /// CRC Error Status
                        CRCERR: u1,
                        /// Error Flow Status
                        ERRORFLOW: u1,
                        padding: u6 = 0,
                    }),
                    padding: [5]u8,
                },
            };

            pub const DEVICE_ENDPOINT = extern union {
                pub const Mode = enum {
                    DEVICE,
                };

                pub fn get_mode(self: *volatile @This()) Mode {
                    {
                        const value = self.CTRLA.read().MODE;
                        switch (value) {
                            0,
                            => return .DEVICE,
                            else => {},
                        }
                    }

                    unreachable;
                }

                DEVICE: extern struct {
                    /// DEVICE_ENDPOINT End Point Configuration
                    /// offset: 0x00
                    EPCFG: mmio.Mmio(packed struct(u8) {
                        /// End Point Type0
                        EPTYPE0: u3,
                        reserved4: u1 = 0,
                        /// End Point Type1
                        EPTYPE1: u3,
                        padding: u1 = 0,
                    }),
                    /// offset: 0x01
                    reserved4: [3]u8,
                    /// DEVICE_ENDPOINT End Point Pipe Status Clear
                    /// offset: 0x04
                    EPSTATUSCLR: mmio.Mmio(packed struct(u8) {
                        /// Data Toggle OUT Clear
                        DTGLOUT: u1,
                        /// Data Toggle IN Clear
                        DTGLIN: u1,
                        /// Current Bank Clear
                        CURBK: u1,
                        reserved4: u1 = 0,
                        /// Stall 0 Request Clear
                        STALLRQ0: u1,
                        /// Stall 1 Request Clear
                        STALLRQ1: u1,
                        /// Bank 0 Ready Clear
                        BK0RDY: u1,
                        /// Bank 1 Ready Clear
                        BK1RDY: u1,
                    }),
                    /// DEVICE_ENDPOINT End Point Pipe Status Set
                    /// offset: 0x05
                    EPSTATUSSET: mmio.Mmio(packed struct(u8) {
                        /// Data Toggle OUT Set
                        DTGLOUT: u1,
                        /// Data Toggle IN Set
                        DTGLIN: u1,
                        /// Current Bank Set
                        CURBK: u1,
                        reserved4: u1 = 0,
                        /// Stall 0 Request Set
                        STALLRQ0: u1,
                        /// Stall 1 Request Set
                        STALLRQ1: u1,
                        /// Bank 0 Ready Set
                        BK0RDY: u1,
                        /// Bank 1 Ready Set
                        BK1RDY: u1,
                    }),
                    /// DEVICE_ENDPOINT End Point Pipe Status
                    /// offset: 0x06
                    EPSTATUS: mmio.Mmio(packed struct(u8) {
                        /// Data Toggle Out
                        DTGLOUT: u1,
                        /// Data Toggle In
                        DTGLIN: u1,
                        /// Current Bank
                        CURBK: u1,
                        reserved4: u1 = 0,
                        /// Stall 0 Request
                        STALLRQ0: u1,
                        /// Stall 1 Request
                        STALLRQ1: u1,
                        /// Bank 0 ready
                        BK0RDY: u1,
                        /// Bank 1 ready
                        BK1RDY: u1,
                    }),
                    /// DEVICE_ENDPOINT End Point Interrupt Flag
                    /// offset: 0x07
                    EPINTFLAG: mmio.Mmio(packed struct(u8) {
                        /// Transfer Complete 0
                        TRCPT0: u1,
                        /// Transfer Complete 1
                        TRCPT1: u1,
                        /// Error Flow 0
                        TRFAIL0: u1,
                        /// Error Flow 1
                        TRFAIL1: u1,
                        /// Received Setup
                        RXSTP: u1,
                        /// Stall 0 In/out
                        STALL0: u1,
                        /// Stall 1 In/out
                        STALL1: u1,
                        padding: u1 = 0,
                    }),
                    /// DEVICE_ENDPOINT End Point Interrupt Clear Flag
                    /// offset: 0x08
                    EPINTENCLR: mmio.Mmio(packed struct(u8) {
                        /// Transfer Complete 0 Interrupt Disable
                        TRCPT0: u1,
                        /// Transfer Complete 1 Interrupt Disable
                        TRCPT1: u1,
                        /// Error Flow 0 Interrupt Disable
                        TRFAIL0: u1,
                        /// Error Flow 1 Interrupt Disable
                        TRFAIL1: u1,
                        /// Received Setup Interrupt Disable
                        RXSTP: u1,
                        /// Stall 0 In/Out Interrupt Disable
                        STALL0: u1,
                        /// Stall 1 In/Out Interrupt Disable
                        STALL1: u1,
                        padding: u1 = 0,
                    }),
                    /// DEVICE_ENDPOINT End Point Interrupt Set Flag
                    /// offset: 0x09
                    EPINTENSET: mmio.Mmio(packed struct(u8) {
                        /// Transfer Complete 0 Interrupt Enable
                        TRCPT0: u1,
                        /// Transfer Complete 1 Interrupt Enable
                        TRCPT1: u1,
                        /// Error Flow 0 Interrupt Enable
                        TRFAIL0: u1,
                        /// Error Flow 1 Interrupt Enable
                        TRFAIL1: u1,
                        /// Received Setup Interrupt Enable
                        RXSTP: u1,
                        /// Stall 0 In/out Interrupt enable
                        STALL0: u1,
                        /// Stall 1 In/out Interrupt enable
                        STALL1: u1,
                        padding: u1 = 0,
                    }),
                    padding: [22]u8,
                },
            };

            pub const HOST_DESC_BANK = extern union {
                pub const Mode = enum {
                    HOST,
                };

                pub fn get_mode(self: *volatile @This()) Mode {
                    {
                        const value = self.CTRLA.read().MODE;
                        switch (value) {
                            1,
                            => return .HOST,
                            else => {},
                        }
                    }

                    unreachable;
                }

                HOST: extern struct {
                    /// HOST_DESC_BANK Host Bank, Adress of Data Buffer
                    /// offset: 0x00
                    ADDR: mmio.Mmio(packed struct(u32) {
                        /// Adress of data buffer
                        ADDR: u32,
                    }),
                    /// HOST_DESC_BANK Host Bank, Packet Size
                    /// offset: 0x04
                    PCKSIZE: mmio.Mmio(packed struct(u32) {
                        /// Byte Count
                        BYTE_COUNT: u14,
                        /// Multi Packet In or Out size
                        MULTI_PACKET_SIZE: u14,
                        /// Pipe size
                        SIZE: u3,
                        /// Automatic Zero Length Packet
                        AUTO_ZLP: u1,
                    }),
                    /// HOST_DESC_BANK Host Bank, Extended
                    /// offset: 0x08
                    EXTREG: mmio.Mmio(packed struct(u16) {
                        /// SUBPID field send with extended token
                        SUBPID: u4,
                        /// Variable field send with extended token
                        VARIABLE: u11,
                        padding: u1 = 0,
                    }),
                    /// HOST_DESC_BANK Host Bank, Status of Bank
                    /// offset: 0x0a
                    STATUS_BK: mmio.Mmio(packed struct(u8) {
                        /// CRC Error Status
                        CRCERR: u1,
                        /// Error Flow Status
                        ERRORFLOW: u1,
                        padding: u6 = 0,
                    }),
                    /// offset: 0x0b
                    reserved12: [1]u8,
                    /// HOST_DESC_BANK Host Bank, Host Control Pipe
                    /// offset: 0x0c
                    CTRL_PIPE: mmio.Mmio(packed struct(u16) {
                        /// Pipe Device Adress
                        PDADDR: u7,
                        reserved8: u1 = 0,
                        /// Pipe Endpoint Number
                        PEPNUM: u4,
                        /// Pipe Error Max Number
                        PERMAX: u4,
                    }),
                    /// HOST_DESC_BANK Host Bank, Host Status Pipe
                    /// offset: 0x0e
                    STATUS_PIPE: mmio.Mmio(packed struct(u16) {
                        /// Data Toggle Error
                        DTGLER: u1,
                        /// Data PID Error
                        DAPIDER: u1,
                        /// PID Error
                        PIDER: u1,
                        /// Time Out Error
                        TOUTER: u1,
                        /// CRC16 Error
                        CRC16ER: u1,
                        /// Pipe Error Count
                        ERCNT: u3,
                        padding: u8 = 0,
                    }),
                },
            };

            pub const HOST_PIPE = extern union {
                pub const Mode = enum {
                    HOST,
                };

                pub fn get_mode(self: *volatile @This()) Mode {
                    {
                        const value = self.CTRLA.read().MODE;
                        switch (value) {
                            1,
                            => return .HOST,
                            else => {},
                        }
                    }

                    unreachable;
                }

                HOST: extern struct {
                    /// HOST_PIPE End Point Configuration
                    /// offset: 0x00
                    PCFG: mmio.Mmio(packed struct(u8) {
                        /// Pipe Token
                        PTOKEN: u2,
                        /// Pipe Bank
                        BK: u1,
                        /// Pipe Type
                        PTYPE: u3,
                        padding: u2 = 0,
                    }),
                    /// offset: 0x01
                    reserved3: [2]u8,
                    /// HOST_PIPE Bus Access Period of Pipe
                    /// offset: 0x03
                    BINTERVAL: mmio.Mmio(packed struct(u8) {
                        /// Bit Interval
                        BITINTERVAL: u8,
                    }),
                    /// HOST_PIPE End Point Pipe Status Clear
                    /// offset: 0x04
                    PSTATUSCLR: mmio.Mmio(packed struct(u8) {
                        /// Data Toggle clear
                        DTGL: u1,
                        reserved2: u1 = 0,
                        /// Curren Bank clear
                        CURBK: u1,
                        reserved4: u1 = 0,
                        /// Pipe Freeze Clear
                        PFREEZE: u1,
                        reserved6: u1 = 0,
                        /// Bank 0 Ready Clear
                        BK0RDY: u1,
                        /// Bank 1 Ready Clear
                        BK1RDY: u1,
                    }),
                    /// HOST_PIPE End Point Pipe Status Set
                    /// offset: 0x05
                    PSTATUSSET: mmio.Mmio(packed struct(u8) {
                        /// Data Toggle Set
                        DTGL: u1,
                        reserved2: u1 = 0,
                        /// Current Bank Set
                        CURBK: u1,
                        reserved4: u1 = 0,
                        /// Pipe Freeze Set
                        PFREEZE: u1,
                        reserved6: u1 = 0,
                        /// Bank 0 Ready Set
                        BK0RDY: u1,
                        /// Bank 1 Ready Set
                        BK1RDY: u1,
                    }),
                    /// HOST_PIPE End Point Pipe Status
                    /// offset: 0x06
                    PSTATUS: mmio.Mmio(packed struct(u8) {
                        /// Data Toggle
                        DTGL: u1,
                        reserved2: u1 = 0,
                        /// Current Bank
                        CURBK: u1,
                        reserved4: u1 = 0,
                        /// Pipe Freeze
                        PFREEZE: u1,
                        reserved6: u1 = 0,
                        /// Bank 0 ready
                        BK0RDY: u1,
                        /// Bank 1 ready
                        BK1RDY: u1,
                    }),
                    /// HOST_PIPE Pipe Interrupt Flag
                    /// offset: 0x07
                    PINTFLAG: mmio.Mmio(packed struct(u8) {
                        /// Transfer Complete 0 Interrupt Flag
                        TRCPT0: u1,
                        /// Transfer Complete 1 Interrupt Flag
                        TRCPT1: u1,
                        /// Error Flow Interrupt Flag
                        TRFAIL: u1,
                        /// Pipe Error Interrupt Flag
                        PERR: u1,
                        /// Transmit Setup Interrupt Flag
                        TXSTP: u1,
                        /// Stall Interrupt Flag
                        STALL: u1,
                        padding: u2 = 0,
                    }),
                    /// HOST_PIPE Pipe Interrupt Flag Clear
                    /// offset: 0x08
                    PINTENCLR: mmio.Mmio(packed struct(u8) {
                        /// Transfer Complete 0 Disable
                        TRCPT0: u1,
                        /// Transfer Complete 1 Disable
                        TRCPT1: u1,
                        /// Error Flow Interrupt Disable
                        TRFAIL: u1,
                        /// Pipe Error Interrupt Disable
                        PERR: u1,
                        /// Transmit Setup Interrupt Disable
                        TXSTP: u1,
                        /// Stall Inetrrupt Disable
                        STALL: u1,
                        padding: u2 = 0,
                    }),
                    /// HOST_PIPE Pipe Interrupt Flag Set
                    /// offset: 0x09
                    PINTENSET: mmio.Mmio(packed struct(u8) {
                        /// Transfer Complete 0 Interrupt Enable
                        TRCPT0: u1,
                        /// Transfer Complete 1 Interrupt Enable
                        TRCPT1: u1,
                        /// Error Flow Interrupt Enable
                        TRFAIL: u1,
                        /// Pipe Error Interrupt Enable
                        PERR: u1,
                        /// Transmit Setup Interrupt Enable
                        TXSTP: u1,
                        /// Stall Interrupt Enable
                        STALL: u1,
                        padding: u2 = 0,
                    }),
                    padding: [22]u8,
                },
            };

            /// Universal Serial Bus
            pub const USB = extern union {
                pub const Mode = enum {
                    DEVICE,
                    HOST,
                };

                pub fn get_mode(self: *volatile @This()) Mode {
                    {
                        const value = self.CTRLA.read().MODE;
                        switch (value) {
                            0,
                            => return .DEVICE,
                            else => {},
                        }
                    }
                    {
                        const value = self.CTRLA.read().MODE;
                        switch (value) {
                            1,
                            => return .HOST,
                            else => {},
                        }
                    }

                    unreachable;
                }

                DEVICE: extern struct {
                    /// Control A
                    /// offset: 0x00
                    CTRLA: mmio.Mmio(packed struct(u8) {
                        /// Software Reset
                        SWRST: u1,
                        /// Enable
                        ENABLE: u1,
                        /// Run in Standby Mode
                        RUNSTDBY: u1,
                        reserved7: u4 = 0,
                        /// Operating Mode
                        MODE: USB_CTRLA__MODE,
                    }),
                    /// offset: 0x01
                    reserved2: [1]u8,
                    /// Synchronization Busy
                    /// offset: 0x02
                    SYNCBUSY: mmio.Mmio(packed struct(u8) {
                        /// Software Reset Synchronization Busy
                        SWRST: u1,
                        /// Enable Synchronization Busy
                        ENABLE: u1,
                        padding: u6 = 0,
                    }),
                    /// USB Quality Of Service
                    /// offset: 0x03
                    QOSCTRL: mmio.Mmio(packed struct(u8) {
                        /// Configuration Quality of Service
                        CQOS: u2,
                        /// Data Quality of Service
                        DQOS: u2,
                        padding: u4 = 0,
                    }),
                    /// offset: 0x04
                    reserved8: [4]u8,
                    /// DEVICE Control B
                    /// offset: 0x08
                    CTRLB: mmio.Mmio(packed struct(u16) {
                        /// Detach
                        DETACH: u1,
                        /// Upstream Resume
                        UPRSM: u1,
                        /// Speed Configuration
                        SPDCONF: USB_DEVICE_CTRLB__SPDCONF,
                        /// No Reply
                        NREPLY: u1,
                        reserved9: u4 = 0,
                        /// Global NAK
                        GNAK: u1,
                        /// Link Power Management Handshake
                        LPMHDSK: USB_DEVICE_CTRLB__LPMHDSK,
                        padding: u4 = 0,
                    }),
                    /// DEVICE Device Address
                    /// offset: 0x0a
                    DADD: mmio.Mmio(packed struct(u8) {
                        /// Device Address
                        DADD: u7,
                        /// Device Address Enable
                        ADDEN: u1,
                    }),
                    /// offset: 0x0b
                    reserved12: [1]u8,
                    /// DEVICE Status
                    /// offset: 0x0c
                    STATUS: mmio.Mmio(packed struct(u8) {
                        reserved2: u2 = 0,
                        /// Speed Status
                        SPEED: USB_DEVICE_STATUS__SPEED,
                        reserved6: u2 = 0,
                        /// USB Line State Status
                        LINESTATE: USB_DEVICE_STATUS__LINESTATE,
                    }),
                    /// Finite State Machine Status
                    /// offset: 0x0d
                    FSMSTATUS: mmio.Mmio(packed struct(u8) {
                        /// Fine State Machine Status
                        FSMSTATE: USB_FSMSTATUS__FSMSTATE,
                        padding: u1 = 0,
                    }),
                    /// offset: 0x0e
                    reserved16: [2]u8,
                    /// DEVICE Device Frame Number
                    /// offset: 0x10
                    FNUM: mmio.Mmio(packed struct(u16) {
                        reserved3: u3 = 0,
                        /// Frame Number
                        FNUM: u11,
                        reserved15: u1 = 0,
                        /// Frame Number CRC Error
                        FNCERR: u1,
                    }),
                    /// offset: 0x12
                    reserved20: [2]u8,
                    /// DEVICE Device Interrupt Enable Clear
                    /// offset: 0x14
                    INTENCLR: mmio.Mmio(packed struct(u16) {
                        /// Suspend Interrupt Enable
                        SUSPEND: u1,
                        reserved2: u1 = 0,
                        /// Start Of Frame Interrupt Enable
                        SOF: u1,
                        /// End of Reset Interrupt Enable
                        EORST: u1,
                        /// Wake Up Interrupt Enable
                        WAKEUP: u1,
                        /// End Of Resume Interrupt Enable
                        EORSM: u1,
                        /// Upstream Resume Interrupt Enable
                        UPRSM: u1,
                        /// Ram Access Interrupt Enable
                        RAMACER: u1,
                        /// Link Power Management Not Yet Interrupt Enable
                        LPMNYET: u1,
                        /// Link Power Management Suspend Interrupt Enable
                        LPMSUSP: u1,
                        padding: u6 = 0,
                    }),
                    /// offset: 0x16
                    reserved24: [2]u8,
                    /// DEVICE Device Interrupt Enable Set
                    /// offset: 0x18
                    INTENSET: mmio.Mmio(packed struct(u16) {
                        /// Suspend Interrupt Enable
                        SUSPEND: u1,
                        reserved2: u1 = 0,
                        /// Start Of Frame Interrupt Enable
                        SOF: u1,
                        /// End of Reset Interrupt Enable
                        EORST: u1,
                        /// Wake Up Interrupt Enable
                        WAKEUP: u1,
                        /// End Of Resume Interrupt Enable
                        EORSM: u1,
                        /// Upstream Resume Interrupt Enable
                        UPRSM: u1,
                        /// Ram Access Interrupt Enable
                        RAMACER: u1,
                        /// Link Power Management Not Yet Interrupt Enable
                        LPMNYET: u1,
                        /// Link Power Management Suspend Interrupt Enable
                        LPMSUSP: u1,
                        padding: u6 = 0,
                    }),
                    /// offset: 0x1a
                    reserved28: [2]u8,
                    /// DEVICE Device Interrupt Flag
                    /// offset: 0x1c
                    INTFLAG: mmio.Mmio(packed struct(u16) {
                        /// Suspend
                        SUSPEND: u1,
                        reserved2: u1 = 0,
                        /// Start Of Frame
                        SOF: u1,
                        /// End of Reset
                        EORST: u1,
                        /// Wake Up
                        WAKEUP: u1,
                        /// End Of Resume
                        EORSM: u1,
                        /// Upstream Resume
                        UPRSM: u1,
                        /// Ram Access
                        RAMACER: u1,
                        /// Link Power Management Not Yet
                        LPMNYET: u1,
                        /// Link Power Management Suspend
                        LPMSUSP: u1,
                        padding: u6 = 0,
                    }),
                    /// offset: 0x1e
                    reserved32: [2]u8,
                    /// DEVICE End Point Interrupt Summary
                    /// offset: 0x20
                    EPINTSMRY: mmio.Mmio(packed struct(u16) {
                        /// End Point 0 Interrupt
                        EPINT0: u1,
                        /// End Point 1 Interrupt
                        EPINT1: u1,
                        /// End Point 2 Interrupt
                        EPINT2: u1,
                        /// End Point 3 Interrupt
                        EPINT3: u1,
                        /// End Point 4 Interrupt
                        EPINT4: u1,
                        /// End Point 5 Interrupt
                        EPINT5: u1,
                        /// End Point 6 Interrupt
                        EPINT6: u1,
                        /// End Point 7 Interrupt
                        EPINT7: u1,
                        padding: u8 = 0,
                    }),
                    /// offset: 0x22
                    reserved36: [2]u8,
                    /// Descriptor Address
                    /// offset: 0x24
                    DESCADD: mmio.Mmio(packed struct(u32) {
                        /// Descriptor Address Value
                        DESCADD: u32,
                    }),
                    /// USB PAD Calibration
                    /// offset: 0x28
                    PADCAL: mmio.Mmio(packed struct(u16) {
                        /// USB Pad Transp calibration
                        TRANSP: u5,
                        reserved6: u1 = 0,
                        /// USB Pad Transn calibration
                        TRANSN: u5,
                        reserved12: u1 = 0,
                        /// USB Pad Trim calibration
                        TRIM: u3,
                        padding: u1 = 0,
                    }),
                    /// offset: 0x2a
                    reserved256: [214]u8,
                    /// offset: 0x100
                    DEVICE_ENDPOINT: [8]u256,
                },
                HOST: extern struct {
                    /// Control A
                    /// offset: 0x00
                    CTRLA: mmio.Mmio(packed struct(u8) {
                        /// Software Reset
                        SWRST: u1,
                        /// Enable
                        ENABLE: u1,
                        /// Run in Standby Mode
                        RUNSTDBY: u1,
                        reserved7: u4 = 0,
                        /// Operating Mode
                        MODE: USB_CTRLA__MODE,
                    }),
                    /// offset: 0x01
                    reserved2: [1]u8,
                    /// Synchronization Busy
                    /// offset: 0x02
                    SYNCBUSY: mmio.Mmio(packed struct(u8) {
                        /// Software Reset Synchronization Busy
                        SWRST: u1,
                        /// Enable Synchronization Busy
                        ENABLE: u1,
                        padding: u6 = 0,
                    }),
                    /// USB Quality Of Service
                    /// offset: 0x03
                    QOSCTRL: mmio.Mmio(packed struct(u8) {
                        /// Configuration Quality of Service
                        CQOS: u2,
                        /// Data Quality of Service
                        DQOS: u2,
                        padding: u4 = 0,
                    }),
                    /// offset: 0x04
                    reserved8: [4]u8,
                    /// HOST Control B
                    /// offset: 0x08
                    CTRLB: mmio.Mmio(packed struct(u16) {
                        reserved1: u1 = 0,
                        /// Send USB Resume
                        RESUME: u1,
                        /// Speed Configuration for Host
                        SPDCONF: USB_HOST_CTRLB__SPDCONF,
                        /// Auto Resume Enable
                        AUTORESUME: u1,
                        reserved8: u3 = 0,
                        /// Start of Frame Generation Enable
                        SOFE: u1,
                        /// Send USB Reset
                        BUSRESET: u1,
                        /// VBUS is OK
                        VBUSOK: u1,
                        /// Send L1 Resume
                        L1RESUME: u1,
                        padding: u4 = 0,
                    }),
                    /// HOST Host Start Of Frame Control
                    /// offset: 0x0a
                    HSOFC: mmio.Mmio(packed struct(u8) {
                        /// Frame Length Control
                        FLENC: u4,
                        reserved7: u3 = 0,
                        /// Frame Length Control Enable
                        FLENCE: u1,
                    }),
                    /// offset: 0x0b
                    reserved12: [1]u8,
                    /// HOST Status
                    /// offset: 0x0c
                    STATUS: mmio.Mmio(packed struct(u8) {
                        reserved2: u2 = 0,
                        /// Speed Status
                        SPEED: u2,
                        reserved6: u2 = 0,
                        /// USB Line State Status
                        LINESTATE: u2,
                    }),
                    /// Finite State Machine Status
                    /// offset: 0x0d
                    FSMSTATUS: mmio.Mmio(packed struct(u8) {
                        /// Fine State Machine Status
                        FSMSTATE: USB_FSMSTATUS__FSMSTATE,
                        padding: u1 = 0,
                    }),
                    /// offset: 0x0e
                    reserved16: [2]u8,
                    /// HOST Host Frame Number
                    /// offset: 0x10
                    FNUM: mmio.Mmio(packed struct(u16) {
                        reserved3: u3 = 0,
                        /// Frame Number
                        FNUM: u11,
                        padding: u2 = 0,
                    }),
                    /// HOST Host Frame Length
                    /// offset: 0x12
                    FLENHIGH: mmio.Mmio(packed struct(u8) {
                        /// Frame Length
                        FLENHIGH: u8,
                    }),
                    /// offset: 0x13
                    reserved20: [1]u8,
                    /// HOST Host Interrupt Enable Clear
                    /// offset: 0x14
                    INTENCLR: mmio.Mmio(packed struct(u16) {
                        reserved2: u2 = 0,
                        /// Host Start Of Frame Interrupt Disable
                        HSOF: u1,
                        /// BUS Reset Interrupt Disable
                        RST: u1,
                        /// Wake Up Interrupt Disable
                        WAKEUP: u1,
                        /// DownStream to Device Interrupt Disable
                        DNRSM: u1,
                        /// Upstream Resume from Device Interrupt Disable
                        UPRSM: u1,
                        /// Ram Access Interrupt Disable
                        RAMACER: u1,
                        /// Device Connection Interrupt Disable
                        DCONN: u1,
                        /// Device Disconnection Interrupt Disable
                        DDISC: u1,
                        padding: u6 = 0,
                    }),
                    /// offset: 0x16
                    reserved24: [2]u8,
                    /// HOST Host Interrupt Enable Set
                    /// offset: 0x18
                    INTENSET: mmio.Mmio(packed struct(u16) {
                        reserved2: u2 = 0,
                        /// Host Start Of Frame Interrupt Enable
                        HSOF: u1,
                        /// Bus Reset Interrupt Enable
                        RST: u1,
                        /// Wake Up Interrupt Enable
                        WAKEUP: u1,
                        /// DownStream to the Device Interrupt Enable
                        DNRSM: u1,
                        /// Upstream Resume fromthe device Interrupt Enable
                        UPRSM: u1,
                        /// Ram Access Interrupt Enable
                        RAMACER: u1,
                        /// Link Power Management Interrupt Enable
                        DCONN: u1,
                        /// Device Disconnection Interrupt Enable
                        DDISC: u1,
                        padding: u6 = 0,
                    }),
                    /// offset: 0x1a
                    reserved28: [2]u8,
                    /// HOST Host Interrupt Flag
                    /// offset: 0x1c
                    INTFLAG: mmio.Mmio(packed struct(u16) {
                        reserved2: u2 = 0,
                        /// Host Start Of Frame
                        HSOF: u1,
                        /// Bus Reset
                        RST: u1,
                        /// Wake Up
                        WAKEUP: u1,
                        /// Downstream
                        DNRSM: u1,
                        /// Upstream Resume from the Device
                        UPRSM: u1,
                        /// Ram Access
                        RAMACER: u1,
                        /// Device Connection
                        DCONN: u1,
                        /// Device Disconnection
                        DDISC: u1,
                        padding: u6 = 0,
                    }),
                    /// offset: 0x1e
                    reserved32: [2]u8,
                    /// HOST Pipe Interrupt Summary
                    /// offset: 0x20
                    PINTSMRY: mmio.Mmio(packed struct(u16) {
                        /// Pipe 0 Interrupt
                        EPINT0: u1,
                        /// Pipe 1 Interrupt
                        EPINT1: u1,
                        /// Pipe 2 Interrupt
                        EPINT2: u1,
                        /// Pipe 3 Interrupt
                        EPINT3: u1,
                        /// Pipe 4 Interrupt
                        EPINT4: u1,
                        /// Pipe 5 Interrupt
                        EPINT5: u1,
                        /// Pipe 6 Interrupt
                        EPINT6: u1,
                        /// Pipe 7 Interrupt
                        EPINT7: u1,
                        padding: u8 = 0,
                    }),
                    /// offset: 0x22
                    reserved36: [2]u8,
                    /// Descriptor Address
                    /// offset: 0x24
                    DESCADD: mmio.Mmio(packed struct(u32) {
                        /// Descriptor Address Value
                        DESCADD: u32,
                    }),
                    /// USB PAD Calibration
                    /// offset: 0x28
                    PADCAL: mmio.Mmio(packed struct(u16) {
                        /// USB Pad Transp calibration
                        TRANSP: u5,
                        reserved6: u1 = 0,
                        /// USB Pad Transn calibration
                        TRANSN: u5,
                        reserved12: u1 = 0,
                        /// USB Pad Trim calibration
                        TRIM: u3,
                        padding: u1 = 0,
                    }),
                    /// offset: 0x2a
                    reserved256: [214]u8,
                    /// offset: 0x100
                    HOST_PIPE: [8]u256,
                },
            };

            /// Universal Serial Bus
            pub const USB_DESCRIPTOR = extern union {
                pub const Mode = enum {
                    DEVICE,
                    HOST,
                };

                pub fn get_mode(self: *volatile @This()) Mode {
                    {
                        const value = self.CTRLA.read().MODE;
                        switch (value) {
                            0,
                            => return .DEVICE,
                            else => {},
                        }
                    }
                    {
                        const value = self.CTRLA.read().MODE;
                        switch (value) {
                            1,
                            => return .HOST,
                            else => {},
                        }
                    }

                    unreachable;
                }

                DEVICE: extern struct {
                    /// offset: 0x00
                    DEVICE_DESC_BANK: [2]u128,
                },
                HOST: extern struct {
                    /// offset: 0x00
                    HOST_DESC_BANK: [2]u128,
                },
            };
        };

        pub const WDT = extern struct {
            pub const WDT_CLEAR__CLEAR = enum(u8) {
                /// Clear Key
                KEY = 0xa5,
                _,
            };

            pub const WDT_CONFIG__PER = enum(u4) {
                /// 8 clock cycles
                CYC8 = 0x0,
                /// 16 clock cycles
                CYC16 = 0x1,
                /// 32 clock cycles
                CYC32 = 0x2,
                /// 64 clock cycles
                CYC64 = 0x3,
                /// 128 clock cycles
                CYC128 = 0x4,
                /// 256 clock cycles
                CYC256 = 0x5,
                /// 512 clock cycles
                CYC512 = 0x6,
                /// 1024 clock cycles
                CYC1024 = 0x7,
                /// 2048 clock cycles
                CYC2048 = 0x8,
                /// 4096 clock cycles
                CYC4096 = 0x9,
                /// 8192 clock cycles
                CYC8192 = 0xa,
                /// 16384 clock cycles
                CYC16384 = 0xb,
                _,
            };

            pub const WDT_CONFIG__WINDOW = enum(u4) {
                /// 8 clock cycles
                CYC8 = 0x0,
                /// 16 clock cycles
                CYC16 = 0x1,
                /// 32 clock cycles
                CYC32 = 0x2,
                /// 64 clock cycles
                CYC64 = 0x3,
                /// 128 clock cycles
                CYC128 = 0x4,
                /// 256 clock cycles
                CYC256 = 0x5,
                /// 512 clock cycles
                CYC512 = 0x6,
                /// 1024 clock cycles
                CYC1024 = 0x7,
                /// 2048 clock cycles
                CYC2048 = 0x8,
                /// 4096 clock cycles
                CYC4096 = 0x9,
                /// 8192 clock cycles
                CYC8192 = 0xa,
                /// 16384 clock cycles
                CYC16384 = 0xb,
                _,
            };

            pub const WDT_EWCTRL__EWOFFSET = enum(u4) {
                /// 8 clock cycles
                CYC8 = 0x0,
                /// 16 clock cycles
                CYC16 = 0x1,
                /// 32 clock cycles
                CYC32 = 0x2,
                /// 64 clock cycles
                CYC64 = 0x3,
                /// 128 clock cycles
                CYC128 = 0x4,
                /// 256 clock cycles
                CYC256 = 0x5,
                /// 512 clock cycles
                CYC512 = 0x6,
                /// 1024 clock cycles
                CYC1024 = 0x7,
                /// 2048 clock cycles
                CYC2048 = 0x8,
                /// 4096 clock cycles
                CYC4096 = 0x9,
                /// 8192 clock cycles
                CYC8192 = 0xa,
                _,
            };

            /// Control
            /// offset: 0x00
            CTRLA: mmio.Mmio(packed struct(u8) {
                reserved1: u1 = 0,
                /// Enable
                ENABLE: u1,
                /// Watchdog Timer Window Mode Enable
                WEN: u1,
                reserved7: u4 = 0,
                /// Always-On
                ALWAYSON: u1,
            }),
            /// Configuration
            /// offset: 0x01
            CONFIG: mmio.Mmio(packed struct(u8) {
                /// Time-Out Period
                PER: WDT_CONFIG__PER,
                /// Window Mode Time-Out Period
                WINDOW: WDT_CONFIG__WINDOW,
            }),
            /// Early Warning Interrupt Control
            /// offset: 0x02
            EWCTRL: mmio.Mmio(packed struct(u8) {
                /// Early Warning Interrupt Time Offset
                EWOFFSET: WDT_EWCTRL__EWOFFSET,
                padding: u4 = 0,
            }),
            /// offset: 0x03
            reserved4: [1]u8,
            /// Interrupt Enable Clear
            /// offset: 0x04
            INTENCLR: mmio.Mmio(packed struct(u8) {
                /// Early Warning Interrupt Enable
                EW: u1,
                padding: u7 = 0,
            }),
            /// Interrupt Enable Set
            /// offset: 0x05
            INTENSET: mmio.Mmio(packed struct(u8) {
                /// Early Warning Interrupt Enable
                EW: u1,
                padding: u7 = 0,
            }),
            /// Interrupt Flag Status and Clear
            /// offset: 0x06
            INTFLAG: mmio.Mmio(packed struct(u8) {
                /// Early Warning
                EW: u1,
                padding: u7 = 0,
            }),
            /// offset: 0x07
            reserved8: [1]u8,
            /// Synchronization Busy
            /// offset: 0x08
            SYNCBUSY: mmio.Mmio(packed struct(u32) {
                reserved1: u1 = 0,
                /// Enable Synchronization Busy
                ENABLE: u1,
                /// Window Enable Synchronization Busy
                WEN: u1,
                /// Always-On Synchronization Busy
                ALWAYSON: u1,
                /// Clear Synchronization Busy
                CLEAR: u1,
                padding: u27 = 0,
            }),
            /// Clear
            /// offset: 0x0c
            CLEAR: mmio.Mmio(packed struct(u8) {
                /// Watchdog Clear
                CLEAR: WDT_CLEAR__CLEAR,
            }),
        };
    };
};
