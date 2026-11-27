/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20251212 (32-bit version)
 * Copyright (c) 2000 - 2025 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of ./SSDT8.aml
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x00000732 (1842)
 *     Revision         0x02
 *     Checksum         0xAD
 *     OEM ID           "LENOVO"
 *     OEM Table ID     "SgPch"
 *     OEM Revision     0x00001000 (4096)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20141107 (538185991)
 */
DefinitionBlock ("", "SSDT", 2, "LENOVO", "SgPch", 0x00001000)
{
    /*
     * iASL Warning: There were 4 external control methods found during
     * disassembly, but only 0 were resolved (4 unresolved). Additional
     * ACPI tables may be required to properly disassemble the code. This
     * resulting disassembler output file may not compile because the
     * disassembler did not know how many arguments to assign to the
     * unresolved methods. Note: SSDTs can be dynamically loaded at
     * runtime and may or may not be available via the host OS.
     *
     * To specify the tables needed to resolve external control method
     * references, the -e option can be used to specify the filenames.
     * Example iASL invocations:
     *     iasl -e ssdt1.aml ssdt2.aml ssdt3.aml -d dsdt.aml
     *     iasl -e dsdt.aml ssdt2.aml -d ssdt1.aml
     *     iasl -e ssdt*.aml -d dsdt.aml
     *
     * In addition, the -fe option can be used to specify a file containing
     * control method external declarations with the associated method
     * argument counts. Each line of the file must be of the form:
     *     External (<method pathname>, MethodObj, <argument count>)
     * Invocation:
     *     iasl -fe refs.txt -d dsdt.aml
     *
     * The following methods were unresolved and many not compile properly
     * because the disassembler had to guess at the number of arguments
     * required for each:
     */
    External (_SB_.GGOV, IntObj)
    External (_SB_.PCI0.PEG2, DeviceObj)
    External (_SB_.PCI0.PEG2.PEGP, DeviceObj)
    External (_SB_.PCI0.PEG2.PEGP._ADR, UnknownObj)
    External (_SB_.PCI0.PEG2.PEGP.GC6I, MethodObj)    // Warning: Unknown method, guessing 0 arguments
    External (_SB_.PCI0.PEG2.PEGP.GC6O, MethodObj)    // Warning: Unknown method, guessing 0 arguments
    External (_SB_.PCI0.PEG2.PEGP.TGPC, BuffObj)
    External (_SB_.SGOV, MethodObj)    // Warning: Unknown method, guessing 2 arguments
    External (EECP, MethodObj)    // Warning: Unknown method, guessing 1 arguments
    External (SGGP, UnknownObj)
    External (XBAS, UnknownObj)

    Scope (\_SB.PCI0.PEG2)
    {
        OperationRegion (RPCX, SystemMemory, (\XBAS + 0xA000), 0x1000)
        Field (RPCX, DWordAcc, NoLock, Preserve)
        {
            PVID,   16, 
            PDID,   16, 
            PCMR,   8, 
            Offset (0x19), 
            PRBN,   8, 
            Offset (0x84), 
            PMST,   2, 
            Offset (0xAA), 
            CEDR,   1, 
            Offset (0xAC), 
                ,   4, 
            CMLW,   6, 
            Offset (0xB0), 
            ASPM,   2, 
                ,   2, 
            LNKD,   1, 
            RTLK,   1, 
            Offset (0xC9), 
                ,   2, 
            LREN,   1, 
            Offset (0x11A), 
                ,   1, 
            VCNP,   1, 
            Offset (0x214), 
            Offset (0x216), 
            LNKS,   4, 
            Offset (0x504), 
            Offset (0x506), 
            PCFG,   2, 
            Offset (0x508), 
            TREN,   1, 
            Offset (0xC20), 
                ,   4, 
            AFES,   2, 
            Offset (0xC38), 
                ,   3, 
            PBSQ,   1, 
            Offset (0xD0C), 
            Offset (0xD0E), 
                ,   4, 
            LREV,   1
        }

        Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
        {
            PG02
        })
        Name (_PR2, Package (0x01)  // _PR2: Power Resources for D2
        {
            PG02
        })
        Name (_PR3, Package (0x01)  // _PR3: Power Resources for D3hot
        {
            PG02
        })
        Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
        {
            Return (0x04)
        }

        Method (_PS0, 0, NotSerialized)  // _PS0: Power State 0
        {
            Debug = "PEG2 -_PS0 "
        }

        Method (_PS3, 0, NotSerialized)  // _PS3: Power State 3
        {
            Debug = "PEG2 -_PS3 "
        }

        Name (WKEN, Zero)
        Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
        {
            If (Arg1)
            {
                WKEN = Zero
            }
            ElseIf ((Arg0 && Arg2))
            {
                WKEN = One
            }
            Else
            {
                WKEN = Zero
            }
        }

        Name (MSD3, Zero)
        Name (TDGC, Zero)
        Name (DGCX, Zero)
        Name (LTRE, Zero)
        PowerResource (PG02, 0x00, 0x0000)
        {
            Name (_STA, One)  // _STA: Status
            Method (_ON, 0, Serialized)  // _ON_: Power On
            {
                If ((TDGC == One))
                {
                    If ((DGCX == 0x03))
                    {
                        _STA = One
                        \_SB.PCI0.PEG2.PEGP.GC6O ()
                    }
                    ElseIf ((DGCX == 0x04))
                    {
                        _STA = One
                        \_SB.PCI0.PEG2.PEGP.GC6O ()
                    }

                    TDGC = Zero
                    DGCX = Zero
                }
                ElseIf ((MSD3 == 0x03))
                {
                    _STA = One
                    \_SB.PCI0.PEG2.PEGP.HGON ()
                    PCMR = 0x07
                    PMST = Zero
                    While ((\_SB.PCI0.PEG2.PEGP.SVID == 0xFFFFFFFF))
                    {
                        Sleep (One)
                    }

                    \_SB.PCI0.PEG2.PEGP.SSSV = 0x505017AA
                    \_SB.PCI0.PEG2.PEGP.MLTR = Zero
                    MSD3 = Zero
                }
            }

            Method (_OFF, 0, Serialized)  // _OFF: Power Off
            {
                If ((TDGC == One))
                {
                    CreateField (\_SB.PCI0.PEG2.PEGP.TGPC, Zero, 0x03, GUPC)
                    If ((ToInteger (GUPC) == One))
                    {
                        \_SB.PCI0.PEG2.PEGP.GC6I ()
                        _STA = Zero
                    }
                    ElseIf ((ToInteger (GUPC) == 0x02))
                    {
                        \_SB.PCI0.PEG2.PEGP.GC6I ()
                        _STA = Zero
                    }
                }
                ElseIf ((MSD3 == Zero))
                {
                    \_SB.PCI0.PEG2.PEGP.HGOF ()
                    Sleep (0x32)
                    _STA = Zero
                    MSD3 = 0x03
                }
            }
        }

        Device (PEGA)
        {
            Name (_ADR, One)  // _ADR: Address
            OperationRegion (ACAP, PCI_Config, \EECP (0x14), Field (ACAP, DWordAcc, NoLock, Preserve)
                {
                    Offset (0x10), 
                    LCT1,   16
                })
        }
    }

    Scope (\_SB.PCI0.PEG2.PEGP)
    {
        Name (IVID, 0xFFFF)
        Name (ELCT, Zero)
        Name (HVID, Zero)
        Name (HDID, Zero)
        Name (TCNT, Zero)
        Name (LDLY, 0x64)
        Name (CMDS, Zero)
        Name (ONOF, One)
        OperationRegion (PCIS, SystemMemory, (\XBAS + (PRBN << 0x14)), 0x0500)
        Field (PCIS, DWordAcc, Lock, Preserve)
        {
            SVID,   32, 
            CMDR,   8, 
            Offset (0x40), 
            SSSV,   32, 
            Offset (0x488), 
            Offset (0x48B), 
                ,   1, 
            MLTR,   1
        }

        OperationRegion (NVPC, SystemMemory, (\XBAS + (PRBN << 0x14)), 0x0100)
        Field (NVPC, DWordAcc, NoLock, Preserve)
        {
            VREG,   2048
        }

        OperationRegion (PDW0, SystemMemory, 0xFDAE0520, 0x04)
        Field (PDW0, AnyAcc, NoLock, Preserve)
        {
            DVON,   1, 
            Offset (0x04)
        }

        OperationRegion (PDW1, SystemMemory, 0xFDAE0538, 0x10)
        Field (PDW1, AnyAcc, NoLock, Preserve)
        {
            DRST,   1, 
            Offset (0x04), 
            Offset (0x08), 
                ,   1, 
            DGC6,   1, 
            Offset (0x0C)
        }

        OperationRegion (PDW2, SystemMemory, 0xFDAE0510, 0x04)
        Field (PDW2, AnyAcc, NoLock, Preserve)
        {
                ,   1, 
            PGOD,   1, 
            Offset (0x04)
        }

        Method (_INI, 0, NotSerialized)  // _INI: Initialize
        {
            \_SB.PCI0.PEG2.PEGP._ADR = Zero
        }

        Method (_STA, 0, NotSerialized)  // _STA: Status
        {
            Return (0x0F)
        }

        Name (VGAB, Buffer (0x0100)
        {
             0x00                                             // .
        })
        Method (HGON, 0, Serialized)
        {
            ONOF = One
            DRST = Zero
            DVON = One
            While ((PGOD != One))
            {
                Sleep (One)
            }

            Stall (0x64)
            DRST = One
            Sleep (0x10)
            AFES = Zero
            PBSQ = Zero
            \_SB.PCI0.PEG2.LNKD = Zero
            TREN = One
            While ((\_SB.PCI0.PEG2.LNKS < 0x07))
            {
                Local0 = 0x20
                While (Local0)
                {
                    If ((\_SB.PCI0.PEG2.LNKS < 0x07))
                    {
                        Stall (0x64)
                        Local0--
                    }
                    Else
                    {
                        Break
                    }
                }

                If ((Local0 == Zero))
                {
                    \_SB.PCI0.PEG2.RTLK = One
                    Stall (0x64)
                }
            }

            \_SB.PCI0.PEG2.LREN = \_SB.PCI0.PEG2.LTRE
            \_SB.PCI0.PEG2.CEDR = One
            Return (Zero)
        }

        Method (_ON, 0, Serialized)  // _ON_: Power On
        {
            HGON ()
            VREG = VGAB /* \_SB_.PCI0.PEG2.PEGP.VGAB */
            Return (Zero)
        }

        Method (HGOF, 0, Serialized)
        {
            ONOF = Zero
            \_SB.PCI0.PEG2.LTRE = \_SB.PCI0.PEG2.LREN
            \_SB.PCI0.PEG2.LNKD = One
            TCNT = Zero
            While ((TCNT < LDLY))
            {
                If ((\_SB.PCI0.PEG2.LNKS == Zero))
                {
                    Break
                }

                Sleep (0x10)
                TCNT += 0x10
            }

            PBSQ = One
            AFES = 0x03
            DRST = Zero
            DVON = Zero
            While ((PGOD != Zero))
            {
                Sleep (One)
            }

            Return (Zero)
        }

        Method (_OFF, 0, Serialized)  // _OFF: Power Off
        {
            VGAB = VREG /* \_SB_.PCI0.PEG2.PEGP.VREG */
            HGOF ()
            Sleep (0x32)
            Return (Zero)
        }

        Method (SGPO, 4, Serialized)
        {
            If ((Arg2 == Zero))
            {
                Arg3 = ~Arg3
                Arg3 &= One
            }

            If ((SGGP == One))
            {
                If (CondRefOf (\_SB.SGOV))
                {
                    \_SB.SGOV (Arg1, Arg3)
                }
            }
        }

        Method (SGPI, 4, Serialized)
        {
            If ((Arg0 == One))
            {
                If (CondRefOf (\_SB.GGOV))
                {
                    Arg2 = \_SB.GGOV /* External reference */
                    Local0
                }
            }

            If ((Arg3 == Zero))
            {
                Local0 = ~Local0
                Local0 &= One
            }

            Return (Local0)
        }

        Method (CCHK, 1, NotSerialized)
        {
            If ((PVID == IVID))
            {
                Return (Zero)
            }

            If ((Arg0 == Zero))
            {
                If ((ONOF == Zero))
                {
                    Return (Zero)
                }
            }
            ElseIf ((Arg0 == One))
            {
                If ((ONOF == One))
                {
                    Return (Zero)
                }
            }

            Return (One)
        }
    }
}

