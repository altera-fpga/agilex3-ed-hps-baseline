# Define the Quartus project name
PROJECT_NAME := top

#Define the Quartus revision names
REVISION_NAMES := \
	baseline \

# Define the base revision
BASE_REVISION := $(firstword $(REVISION_NAMES))

# Enable functional simulation
SIM_ENABLED := 1

include $(THIS_MK_DIR)/niosv_build.mk
$(foreach revision,$(REVISION_NAMES),$(eval output_files/prep-$(revision).done: nios_mem.hex | $(NIOSV_FW_TARGET)-install))

###############################################################################
# SW build-sw / install-sw FPGA deps.
define create_sw_build_install_targets
.PHONY: software-$(1)-build-sw
software-$(1)-build-sw: $(if $(filter $(1),ryo_linux_sd baremetal_qspi),,output_files/$(strip $(2)).sof output_files/$(strip $(2)).core.rbf)
	$$(MAKE) --no-print-directory -f software/$(1).mk \
		REVISION=$(strip $(2)) \
		INSTALL_ROOT_BINARIES=$$(INSTALL_ROOT_BINARIES) \
		INSTALL_ROOT_ARTIFACTS=$$(INSTALL_ROOT_ARTIFACTS) \
		RESTORE_INSTALL=$$(RESTORE_INSTALL) \
		build-sw

.PHONY: software-$(1)-install-sw
software-$(1)-install-sw: $(if $(filter $(1),ryo_linux_sd baremetal_qspi),,output_files/$(strip $(2)).sof output_files/$(strip $(2)).core.rbf) | $$(INSTALL_ROOT_BINARIES) $$(INSTALL_ROOT_ARTIFACTS)
	$$(MAKE) --no-print-directory -f software/$(1).mk \
		REVISION=$(strip $(2)) \
		INSTALL_ROOT_BINARIES=$$(INSTALL_ROOT_BINARIES) \
		INSTALL_ROOT_ARTIFACTS=$$(INSTALL_ROOT_ARTIFACTS) \
		RESTORE_INSTALL=$$(RESTORE_INSTALL) \
		install-sw
endef
