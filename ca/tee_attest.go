package tee_attest

import (
     "android/soong/android"
     "android/soong/cc"
     "github.com/google/blueprint/proptools"
)

func init() {
     android.RegisterModuleType("attest_go_defaults", attest_go_DefaultsFactory)
}

func attest_go_DefaultsFactory() (android.Module) {
    module := cc.DefaultsFactory()
    android.AddLoadHook(module, func(ctx android.LoadHookContext) {
         type props struct {
             Enabled *bool
             Proprietary *bool
             Shared_libs []string
             Init_rc []string
             Arch struct {
                 Arm struct {
                     Srcs []string
                 }
                 Arm64 struct {
                     Srcs []string
                 }
             }
         }
         p := &props{}
         vconfig := ctx.Config().VendorConfig("amlogic_vendorconfig")
         tdk_ver := vconfig.String("tdk_version")
         attest_plat := vconfig.String("board_platform")

         p.Enabled = proptools.BoolPtr(true)
         p.Proprietary = proptools.BoolPtr(true)
         p.Shared_libs = []string{"libteec"}

         if (tdk_ver == "TDK24") || (tdk_ver == "TDK38") {
             p.Arch.Arm.Srcs = []string{"v3.8.0/bin/tee_attest"}
             p.Arch.Arm64.Srcs = []string{"v3.8.0/bin64/tee_attest"}
         } else if (tdk_ver == "TDK318") {
             p.Arch.Arm.Srcs = []string{"v3.18.0/bin/tee_attest"}
             p.Arch.Arm64.Srcs = []string{"v3.18.0/bin64/tee_attest"}
         } else if (tdk_ver == "TDK44") {
             p.Arch.Arm.Srcs = []string{"v4.4.0/bin/tee_attest"}
             p.Arch.Arm64.Srcs = []string{"v4.4.0/bin64/tee_attest"}
         } else {
             p.Enabled = proptools.BoolPtr(false)
         }

         if (attest_plat != "sm1") {
             p.Init_rc = []string{"tee_attest.rc"}
         }

         ctx.AppendProperties(p)
    })
    return module
}
